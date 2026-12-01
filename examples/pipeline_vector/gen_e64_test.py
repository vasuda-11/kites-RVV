import sys
M=(1<<64)-1
def sx(v): return v-(1<<64) if v>>63 else v
L=[]
def emit(s): L.append(s)
def const(reg,val):
    val&=M
    emit(f"addi {reg}, x0, {(val>>56)&0xFF}")
    for sh in range(48,-1,-8):
        emit(f"slli {reg}, {reg}, 8"); emit(f"ori {reg}, {reg}, {(val>>sh)&0xFF}")
checks=[0]
def check(label_no, got_reg, expected):
    const("x22",expected)
    emit(f"addi x30, x30, 1")
    emit(f"beq {got_reg}, x22, ok_{label_no}")
    emit("addi x31, x31, 1")
    emit("addi x29, x30, 0")
    emit(f"ok_{label_no}:")
emit("# e64 (SEW=64) self-checking test for every supported vector instruction (VLEN=128: 2 lanes)")
emit("# At the end x30 = number of checks, x31 = number of failures (PASS when x31 = 0), x29 = last failing check")
emit(".text")
emit("addi x30, x0, 0"); emit("addi x31, x0, 0"); emit("addi x29, x0, 0")
emit("lui x5, 0x10")                    # A  @ 0x10000
emit("lui x6, 0x10"); emit("addi x6, x6, 0x100")   # B @ 0x10100
emit("lui x7, 0x10"); emit("addi x7, x7, 0x200")   # result @ 0x10200
A=[0x8000000000000000,0x00000000FFFFFFFF]
B=[0x7FFFFFFFFFFFFFFF,0xFFFFFFFFFFFFFFFF]
for i,v in enumerate(A): const("x20",v); emit(f"sd x20, {8*i}(x5)")
for i,v in enumerate(B): const("x20",v); emit(f"sd x20, {8*i}(x6)")
emit("addi x9, x0, 2"); emit("vsetvli x8, x9, e64, m1")
emit("vle64.v v1, (x5)"); emit("vle64.v v2, (x6)")
n=[0]
def lanes_check(vreg, exp):
    emit(f"vse64.v {vreg}, (x7)")
    for i,e in enumerate(exp):
        n[0]+=1
        emit(f"ld x21, {8*i}(x7)")
        check(n[0],"x21",e)
# vl / vtype checks
n[0]+=1; const("x21",2); emit("addi x21, x8, 0"); check(n[0],"x21",2)
emit("vadd.vv v3, v1, v2");  lanes_check("v3",[(A[i]+B[i])&M for i in range(2)])
emit("vsub.vv v3, v1, v2");  lanes_check("v3",[(A[i]-B[i])&M for i in range(2)])
emit("vmin.vv v3, v1, v2");  lanes_check("v3",[A[i] if sx(A[i])<sx(B[i]) else B[i] for i in range(2)])
emit("vmax.vv v3, v1, v2");  lanes_check("v3",[A[i] if sx(A[i])>sx(B[i]) else B[i] for i in range(2)])
emit("vmaxu.vv v3, v1, v2"); lanes_check("v3",[max(A[i],B[i]) for i in range(2)])
X=0x1000000000001
const("x10",X)
emit("vrsub.vx v3, v1, x10"); lanes_check("v3",[(X-A[i])&M for i in range(2)])
emit("vmul.vx v3, v1, x10");  lanes_check("v3",[(X*A[i])&M for i in range(2)])
emit("vmv.v.i v4, 3")
emit("vmacc.vx v4, x10, v1"); lanes_check("v4",[(X*A[i]+3)&M for i in range(2)])
emit("vsrl.vi v3, v1, 7");    lanes_check("v3",[A[i]>>7 for i in range(2)])
emit("vmv.v.i v3, -5");       lanes_check("v3",[(-5)&M]*2)
emit("vmv.x.s x21, v1");      n[0]+=1; check(n[0],"x21",A[0])
# custom
emit("vabd v3, v1, v2");      lanes_check("v3",[abs(A[i]-B[i]) for i in range(2)])
emit("vsad x21, v1, v2");     n[0]+=1; check(n[0],"x21",sum(abs(A[i]-B[i]) for i in range(2))&M)
G1=[0x8000000000000000,0xFFFFFFFFFFFFFFE2]; G2=[0x7FFFFFFFFFFFFFFF,5]   # -2^63 + (2^63-1) ; |-30| + 5
for i,v in enumerate(G1): const("x20",v); emit(f"sd x20, {8*i}(x5)")
for i,v in enumerate(G2): const("x20",v); emit(f"sd x20, {8*i}(x6)")
emit("vle64.v v1, (x5)"); emit("vle64.v v2, (x6)")
emit("vgradmag v3, v1, v2"); lanes_check("v3",[min(abs(sx(G1[i]))+abs(sx(G2[i])),M) for i in range(2)])
# rgb2y: planes in v1,v2,v3
R=[255,0xFFFFFFFFFFFFFFFF]; Gc=[10,0xFFFFFFFFFFFFFFFF]; Bc=[200,0xFFFFFFFFFFFFFFFF]
for i in range(2):
    const("x20",R[i]);  emit(f"sd x20, {8*i}(x5)")
    const("x20",Gc[i]); emit(f"sd x20, {8*i}(x6)")
    const("x20",Bc[i]); emit(f"sd x20, {8*i}(x7)")
emit("vle64.v v1, (x5)"); emit("vle64.v v2, (x6)"); emit("vle64.v v3, (x7)")
emit("vrgb2y v4, v1")
lanes_check("v4",[((77*R[i]+150*Gc[i]+29*Bc[i])>>8)&M for i in range(2)])
# conv3 smoothing (1,2,1)>>2
P=[100,200]
for i,v in enumerate(P): const("x20",v); emit(f"sd x20, {8*i}(x5)")
emit("vle64.v v1, (x5)")
const("x11",0x02010201)
emit("vconv3 v5, v1, x11")
lanes_check("v5",[100,125])
emit("# done: x30 = checks, x31 = failures")
if len(sys.argv)>1 and sys.argv[1]=='nh':
    out=[]
    for l in L:
        out.append(l)
        if l.startswith('#') or l.startswith('.') or l.endswith(':'): continue
        out+=["nop"]*3
    L=out
print("\n".join(L))
