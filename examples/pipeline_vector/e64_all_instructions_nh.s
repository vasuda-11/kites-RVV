# e64 (SEW=64) self-checking test for every supported vector instruction (VLEN=128: 2 lanes)
# At the end x30 = number of checks, x31 = number of failures (PASS when x31 = 0), x29 = last failing check
.text
addi x30, x0, 0
nop
nop
nop
addi x31, x0, 0
nop
nop
nop
addi x29, x0, 0
nop
nop
nop
lui x5, 0x10
nop
nop
nop
lui x6, 0x10
nop
nop
nop
addi x6, x6, 0x100
nop
nop
nop
lui x7, 0x10
nop
nop
nop
addi x7, x7, 0x200
nop
nop
nop
addi x20, x0, 128
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
sd x20, 0(x5)
nop
nop
nop
addi x20, x0, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
sd x20, 8(x5)
nop
nop
nop
addi x20, x0, 127
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
sd x20, 0(x6)
nop
nop
nop
addi x20, x0, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
sd x20, 8(x6)
nop
nop
nop
addi x9, x0, 2
nop
nop
nop
vsetvli x8, x9, e64, m1
nop
nop
nop
vle64.v v1, (x5)
nop
nop
nop
vle64.v v2, (x6)
nop
nop
nop
addi x21, x0, 0
nop
nop
nop
slli x21, x21, 8
nop
nop
nop
ori x21, x21, 0
nop
nop
nop
slli x21, x21, 8
nop
nop
nop
ori x21, x21, 0
nop
nop
nop
slli x21, x21, 8
nop
nop
nop
ori x21, x21, 0
nop
nop
nop
slli x21, x21, 8
nop
nop
nop
ori x21, x21, 0
nop
nop
nop
slli x21, x21, 8
nop
nop
nop
ori x21, x21, 0
nop
nop
nop
slli x21, x21, 8
nop
nop
nop
ori x21, x21, 0
nop
nop
nop
slli x21, x21, 8
nop
nop
nop
ori x21, x21, 2
nop
nop
nop
addi x21, x8, 0
nop
nop
nop
addi x22, x0, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 2
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_1
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_1:
vadd.vv v3, v1, v2
nop
nop
nop
vse64.v v3, (x7)
nop
nop
nop
ld x21, 0(x7)
nop
nop
nop
addi x22, x0, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_2
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_2:
ld x21, 8(x7)
nop
nop
nop
addi x22, x0, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 254
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_3
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_3:
vsub.vv v3, v1, v2
nop
nop
nop
vse64.v v3, (x7)
nop
nop
nop
ld x21, 0(x7)
nop
nop
nop
addi x22, x0, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 1
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_4
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_4:
ld x21, 8(x7)
nop
nop
nop
addi x22, x0, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 1
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_5
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_5:
vmin.vv v3, v1, v2
nop
nop
nop
vse64.v v3, (x7)
nop
nop
nop
ld x21, 0(x7)
nop
nop
nop
addi x22, x0, 128
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_6
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_6:
ld x21, 8(x7)
nop
nop
nop
addi x22, x0, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_7
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_7:
vmax.vv v3, v1, v2
nop
nop
nop
vse64.v v3, (x7)
nop
nop
nop
ld x21, 0(x7)
nop
nop
nop
addi x22, x0, 127
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_8
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_8:
ld x21, 8(x7)
nop
nop
nop
addi x22, x0, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_9
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_9:
vmaxu.vv v3, v1, v2
nop
nop
nop
vse64.v v3, (x7)
nop
nop
nop
ld x21, 0(x7)
nop
nop
nop
addi x22, x0, 128
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_10
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_10:
ld x21, 8(x7)
nop
nop
nop
addi x22, x0, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_11
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_11:
addi x10, x0, 0
nop
nop
nop
slli x10, x10, 8
nop
nop
nop
ori x10, x10, 1
nop
nop
nop
slli x10, x10, 8
nop
nop
nop
ori x10, x10, 0
nop
nop
nop
slli x10, x10, 8
nop
nop
nop
ori x10, x10, 0
nop
nop
nop
slli x10, x10, 8
nop
nop
nop
ori x10, x10, 0
nop
nop
nop
slli x10, x10, 8
nop
nop
nop
ori x10, x10, 0
nop
nop
nop
slli x10, x10, 8
nop
nop
nop
ori x10, x10, 0
nop
nop
nop
slli x10, x10, 8
nop
nop
nop
ori x10, x10, 1
nop
nop
nop
vrsub.vx v3, v1, x10
nop
nop
nop
vse64.v v3, (x7)
nop
nop
nop
ld x21, 0(x7)
nop
nop
nop
addi x22, x0, 128
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 1
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 1
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_12
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_12:
ld x21, 8(x7)
nop
nop
nop
addi x22, x0, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 2
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_13
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_13:
vmul.vx v3, v1, x10
nop
nop
nop
vse64.v v3, (x7)
nop
nop
nop
ld x21, 0(x7)
nop
nop
nop
addi x22, x0, 128
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_14
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_14:
ld x21, 8(x7)
nop
nop
nop
addi x22, x0, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_15
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_15:
vmv.v.i v4, 3
nop
nop
nop
vmacc.vx v4, x10, v1
nop
nop
nop
vse64.v v4, (x7)
nop
nop
nop
ld x21, 0(x7)
nop
nop
nop
addi x22, x0, 128
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 3
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_16
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_16:
ld x21, 8(x7)
nop
nop
nop
addi x22, x0, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 1
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 2
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_17
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_17:
vsrl.vi v3, v1, 7
nop
nop
nop
vse64.v v3, (x7)
nop
nop
nop
ld x21, 0(x7)
nop
nop
nop
addi x22, x0, 1
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_18
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_18:
ld x21, 8(x7)
nop
nop
nop
addi x22, x0, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 1
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_19
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_19:
vmv.v.i v3, -5
nop
nop
nop
vse64.v v3, (x7)
nop
nop
nop
ld x21, 0(x7)
nop
nop
nop
addi x22, x0, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 251
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_20
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_20:
ld x21, 8(x7)
nop
nop
nop
addi x22, x0, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 251
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_21
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_21:
vmv.x.s x21, v1
nop
nop
nop
addi x22, x0, 128
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_22
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_22:
vabd v3, v1, v2
nop
nop
nop
vse64.v v3, (x7)
nop
nop
nop
ld x21, 0(x7)
nop
nop
nop
addi x22, x0, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 1
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_23
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_23:
ld x21, 8(x7)
nop
nop
nop
addi x22, x0, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_24
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_24:
vsad x21, v1, v2
nop
nop
nop
addi x22, x0, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 1
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_25
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_25:
addi x20, x0, 128
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
sd x20, 0(x5)
nop
nop
nop
addi x20, x0, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 226
nop
nop
nop
sd x20, 8(x5)
nop
nop
nop
addi x20, x0, 127
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
sd x20, 0(x6)
nop
nop
nop
addi x20, x0, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 5
nop
nop
nop
sd x20, 8(x6)
nop
nop
nop
vle64.v v1, (x5)
nop
nop
nop
vle64.v v2, (x6)
nop
nop
nop
vgradmag v3, v1, v2
nop
nop
nop
vse64.v v3, (x7)
nop
nop
nop
ld x21, 0(x7)
nop
nop
nop
addi x22, x0, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_26
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_26:
ld x21, 8(x7)
nop
nop
nop
addi x22, x0, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 35
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_27
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_27:
addi x20, x0, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
sd x20, 0(x5)
nop
nop
nop
addi x20, x0, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 10
nop
nop
nop
sd x20, 0(x6)
nop
nop
nop
addi x20, x0, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 200
nop
nop
nop
sd x20, 0(x7)
nop
nop
nop
addi x20, x0, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
sd x20, 8(x5)
nop
nop
nop
addi x20, x0, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
sd x20, 8(x6)
nop
nop
nop
addi x20, x0, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 255
nop
nop
nop
sd x20, 8(x7)
nop
nop
nop
vle64.v v1, (x5)
nop
nop
nop
vle64.v v2, (x6)
nop
nop
nop
vle64.v v3, (x7)
nop
nop
nop
vrgb2y v4, v1
nop
nop
nop
vse64.v v4, (x7)
nop
nop
nop
ld x21, 0(x7)
nop
nop
nop
addi x22, x0, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 105
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_28
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_28:
ld x21, 8(x7)
nop
nop
nop
addi x22, x0, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 255
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_29
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_29:
addi x20, x0, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 100
nop
nop
nop
sd x20, 0(x5)
nop
nop
nop
addi x20, x0, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 0
nop
nop
nop
slli x20, x20, 8
nop
nop
nop
ori x20, x20, 200
nop
nop
nop
sd x20, 8(x5)
nop
nop
nop
vle64.v v1, (x5)
nop
nop
nop
addi x11, x0, 0
nop
nop
nop
slli x11, x11, 8
nop
nop
nop
ori x11, x11, 0
nop
nop
nop
slli x11, x11, 8
nop
nop
nop
ori x11, x11, 0
nop
nop
nop
slli x11, x11, 8
nop
nop
nop
ori x11, x11, 0
nop
nop
nop
slli x11, x11, 8
nop
nop
nop
ori x11, x11, 2
nop
nop
nop
slli x11, x11, 8
nop
nop
nop
ori x11, x11, 1
nop
nop
nop
slli x11, x11, 8
nop
nop
nop
ori x11, x11, 2
nop
nop
nop
slli x11, x11, 8
nop
nop
nop
ori x11, x11, 1
nop
nop
nop
vconv3 v5, v1, x11
nop
nop
nop
vse64.v v5, (x7)
nop
nop
nop
ld x21, 0(x7)
nop
nop
nop
addi x22, x0, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 100
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_30
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_30:
ld x21, 8(x7)
nop
nop
nop
addi x22, x0, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 0
nop
nop
nop
slli x22, x22, 8
nop
nop
nop
ori x22, x22, 125
nop
nop
nop
addi x30, x30, 1
nop
nop
nop
beq x21, x22, ok_31
nop
nop
nop
addi x31, x31, 1
nop
nop
nop
addi x29, x30, 0
nop
nop
nop
ok_31:
# done: x30 = checks, x31 = failures
