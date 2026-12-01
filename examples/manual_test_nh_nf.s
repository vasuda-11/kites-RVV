# manual_test.s padded with 3 nops after every instruction (for rv5-nh-nf; also fine for rv5-nh-f)
# Manual test: standard RVV + all 5 custom instructions (e32, 4 lanes). Results stored at 0x10200..
lui  x5, 0x10                # x5 = 0x10000  (data A)
nop
nop
nop
lui  x6, 0x10
nop
nop
nop
addi x6, x6, 0x100           # x6 = 0x10100  (data B)
nop
nop
nop
lui  x7, 0x10
nop
nop
nop
addi x7, x7, 0x200           # x7 = 0x10200  (results)
nop
nop
nop
# A = [10,200,30,255]   B = [20,100,50,5]
addi x10, x0, 10
nop
nop
nop
sw x10, 0(x5)
nop
nop
nop
addi x10, x0, 200
nop
nop
nop
sw x10, 4(x5)
nop
nop
nop
addi x10, x0, 30
nop
nop
nop
sw x10, 8(x5)
nop
nop
nop
addi x10, x0, 255
nop
nop
nop
sw x10, 12(x5)
nop
nop
nop
addi x10, x0, 20
nop
nop
nop
sw x10, 0(x6)
nop
nop
nop
addi x10, x0, 100
nop
nop
nop
sw x10, 4(x6)
nop
nop
nop
addi x10, x0, 50
nop
nop
nop
sw x10, 8(x6)
nop
nop
nop
addi x10, x0, 5
nop
nop
nop
sw x10, 12(x6)
nop
nop
nop
vsetvli x8, x0, e32, m1      # x8 = vl = 4
nop
nop
nop
vle32.v v1, (x5)             # v1 = A
nop
nop
nop
vle32.v v2, (x6)             # v2 = B
nop
nop
nop
# ---- standard instructions ----
vadd.vv v3, v1, v2           # [30,300,80,260]
nop
nop
nop
vsub.vv v4, v1, v2           # [-10,100,-20,250]
nop
nop
nop
vmaxu.vv v5, v1, v2          # [20,200,50,255]
nop
nop
nop
addi x11, x0, 3
nop
nop
nop
vmul.vx v6, v1, x11          # [30,600,90,765]
nop
nop
nop
vsrl.vi v7, v1, 1            # [5,100,15,127]
nop
nop
nop
vmv.x.s x12, v3              # x12 = 30
nop
nop
nop
# ---- custom instructions ----
vabd v8, v1, v2              # [10,100,20,250]
nop
nop
nop
vsad x13, v1, v2             # x13 = 380
nop
nop
nop
addi x14, x0, -7
nop
nop
nop
vmv.v.i v9, -7               # v9 = all -7
nop
nop
nop
vgradmag v10, v1, v9         # abs sum = [17,207,37,262]
nop
nop
nop
lui x15, 0x2010              # x15 = 0x02010000
nop
nop
nop
addi x15, x15, 0x201         # x15 = 0x02010201  kernel (1,2,1) >> 2
nop
nop
nop
vconv3 v11, v1, x15          # [55,110,128,135]
nop
nop
nop
# RGB planes in v12,v13,v14 gray in v15
vmv.v.i v12, 10
nop
nop
nop
vmv.v.i v13, 10
nop
nop
nop
vmv.v.i v14, 10
nop
nop
nop
vrgb2y v15, v12              # (77+150+29)*10>>8 = 10 in every lane
nop
nop
nop
# ---- store results ----
vse32.v v3, (x7)             # 0x10200 : 30 300 80 260
nop
nop
nop
addi x7, x7, 16
nop
nop
nop
vse32.v v8, (x7)             # 0x10210 : 10 100 20 250
nop
nop
nop
addi x7, x7, 16
nop
nop
nop
vse32.v v10, (x7)            # 0x10220 : 17 207 37 262
nop
nop
nop
addi x7, x7, 16
nop
nop
nop
vse32.v v11, (x7)            # 0x10230 : 55 110 128 135
nop
nop
nop
addi x7, x7, 16
nop
nop
nop
vse32.v v15, (x7)            # 0x10240 : 10 10 10 10
nop
nop
nop