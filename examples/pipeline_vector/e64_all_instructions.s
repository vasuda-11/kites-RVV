# e64 (SEW=64) self-checking test for every supported vector instruction (VLEN=128: 2 lanes)
# At the end x30 = number of checks, x31 = number of failures (PASS when x31 = 0), x29 = last failing check
.text
addi x30, x0, 0
addi x31, x0, 0
addi x29, x0, 0
lui x5, 0x10
lui x6, 0x10
addi x6, x6, 0x100
lui x7, 0x10
addi x7, x7, 0x200
addi x20, x0, 128
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
sd x20, 0(x5)
addi x20, x0, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
sd x20, 8(x5)
addi x20, x0, 127
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
sd x20, 0(x6)
addi x20, x0, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
sd x20, 8(x6)
addi x9, x0, 2
vsetvli x8, x9, e64, m1
vle64.v v1, (x5)
vle64.v v2, (x6)
addi x21, x0, 0
slli x21, x21, 8
ori x21, x21, 0
slli x21, x21, 8
ori x21, x21, 0
slli x21, x21, 8
ori x21, x21, 0
slli x21, x21, 8
ori x21, x21, 0
slli x21, x21, 8
ori x21, x21, 0
slli x21, x21, 8
ori x21, x21, 0
slli x21, x21, 8
ori x21, x21, 2
addi x21, x8, 0
addi x22, x0, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 2
addi x30, x30, 1
beq x21, x22, ok_1
addi x31, x31, 1
addi x29, x30, 0
ok_1:
vadd.vv v3, v1, v2
vse64.v v3, (x7)
ld x21, 0(x7)
addi x22, x0, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
addi x29, x30, 0
ok_2:
ld x21, 8(x7)
addi x22, x0, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 254
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
addi x29, x30, 0
ok_3:
vsub.vv v3, v1, v2
vse64.v v3, (x7)
ld x21, 0(x7)
addi x22, x0, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 1
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
addi x29, x30, 0
ok_4:
ld x21, 8(x7)
addi x22, x0, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 1
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
addi x29, x30, 0
ok_5:
vmin.vv v3, v1, v2
vse64.v v3, (x7)
ld x21, 0(x7)
addi x22, x0, 128
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
addi x29, x30, 0
ok_6:
ld x21, 8(x7)
addi x22, x0, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
addi x30, x30, 1
beq x21, x22, ok_7
addi x31, x31, 1
addi x29, x30, 0
ok_7:
vmax.vv v3, v1, v2
vse64.v v3, (x7)
ld x21, 0(x7)
addi x22, x0, 127
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
addi x30, x30, 1
beq x21, x22, ok_8
addi x31, x31, 1
addi x29, x30, 0
ok_8:
ld x21, 8(x7)
addi x22, x0, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
addi x30, x30, 1
beq x21, x22, ok_9
addi x31, x31, 1
addi x29, x30, 0
ok_9:
vmaxu.vv v3, v1, v2
vse64.v v3, (x7)
ld x21, 0(x7)
addi x22, x0, 128
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
addi x30, x30, 1
beq x21, x22, ok_10
addi x31, x31, 1
addi x29, x30, 0
ok_10:
ld x21, 8(x7)
addi x22, x0, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
addi x30, x30, 1
beq x21, x22, ok_11
addi x31, x31, 1
addi x29, x30, 0
ok_11:
addi x10, x0, 0
slli x10, x10, 8
ori x10, x10, 1
slli x10, x10, 8
ori x10, x10, 0
slli x10, x10, 8
ori x10, x10, 0
slli x10, x10, 8
ori x10, x10, 0
slli x10, x10, 8
ori x10, x10, 0
slli x10, x10, 8
ori x10, x10, 0
slli x10, x10, 8
ori x10, x10, 1
vrsub.vx v3, v1, x10
vse64.v v3, (x7)
ld x21, 0(x7)
addi x22, x0, 128
slli x22, x22, 8
ori x22, x22, 1
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 1
addi x30, x30, 1
beq x21, x22, ok_12
addi x31, x31, 1
addi x29, x30, 0
ok_12:
ld x21, 8(x7)
addi x22, x0, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 2
addi x30, x30, 1
beq x21, x22, ok_13
addi x31, x31, 1
addi x29, x30, 0
ok_13:
vmul.vx v3, v1, x10
vse64.v v3, (x7)
ld x21, 0(x7)
addi x22, x0, 128
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
addi x30, x30, 1
beq x21, x22, ok_14
addi x31, x31, 1
addi x29, x30, 0
ok_14:
ld x21, 8(x7)
addi x22, x0, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
addi x30, x30, 1
beq x21, x22, ok_15
addi x31, x31, 1
addi x29, x30, 0
ok_15:
vmv.v.i v4, 3
vmacc.vx v4, x10, v1
vse64.v v4, (x7)
ld x21, 0(x7)
addi x22, x0, 128
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 3
addi x30, x30, 1
beq x21, x22, ok_16
addi x31, x31, 1
addi x29, x30, 0
ok_16:
ld x21, 8(x7)
addi x22, x0, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 1
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 2
addi x30, x30, 1
beq x21, x22, ok_17
addi x31, x31, 1
addi x29, x30, 0
ok_17:
vsrl.vi v3, v1, 7
vse64.v v3, (x7)
ld x21, 0(x7)
addi x22, x0, 1
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
addi x30, x30, 1
beq x21, x22, ok_18
addi x31, x31, 1
addi x29, x30, 0
ok_18:
ld x21, 8(x7)
addi x22, x0, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 1
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
addi x30, x30, 1
beq x21, x22, ok_19
addi x31, x31, 1
addi x29, x30, 0
ok_19:
vmv.v.i v3, -5
vse64.v v3, (x7)
ld x21, 0(x7)
addi x22, x0, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 251
addi x30, x30, 1
beq x21, x22, ok_20
addi x31, x31, 1
addi x29, x30, 0
ok_20:
ld x21, 8(x7)
addi x22, x0, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 251
addi x30, x30, 1
beq x21, x22, ok_21
addi x31, x31, 1
addi x29, x30, 0
ok_21:
vmv.x.s x21, v1
addi x22, x0, 128
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
addi x30, x30, 1
beq x21, x22, ok_22
addi x31, x31, 1
addi x29, x30, 0
ok_22:
vabd v3, v1, v2
vse64.v v3, (x7)
ld x21, 0(x7)
addi x22, x0, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 1
addi x30, x30, 1
beq x21, x22, ok_23
addi x31, x31, 1
addi x29, x30, 0
ok_23:
ld x21, 8(x7)
addi x22, x0, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
addi x30, x30, 1
beq x21, x22, ok_24
addi x31, x31, 1
addi x29, x30, 0
ok_24:
vsad x21, v1, v2
addi x22, x0, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 1
addi x30, x30, 1
beq x21, x22, ok_25
addi x31, x31, 1
addi x29, x30, 0
ok_25:
addi x20, x0, 128
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
sd x20, 0(x5)
addi x20, x0, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 226
sd x20, 8(x5)
addi x20, x0, 127
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
sd x20, 0(x6)
addi x20, x0, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 5
sd x20, 8(x6)
vle64.v v1, (x5)
vle64.v v2, (x6)
vgradmag v3, v1, v2
vse64.v v3, (x7)
ld x21, 0(x7)
addi x22, x0, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
addi x30, x30, 1
beq x21, x22, ok_26
addi x31, x31, 1
addi x29, x30, 0
ok_26:
ld x21, 8(x7)
addi x22, x0, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 35
addi x30, x30, 1
beq x21, x22, ok_27
addi x31, x31, 1
addi x29, x30, 0
ok_27:
addi x20, x0, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 255
sd x20, 0(x5)
addi x20, x0, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 10
sd x20, 0(x6)
addi x20, x0, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 200
sd x20, 0(x7)
addi x20, x0, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
sd x20, 8(x5)
addi x20, x0, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
sd x20, 8(x6)
addi x20, x0, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
slli x20, x20, 8
ori x20, x20, 255
sd x20, 8(x7)
vle64.v v1, (x5)
vle64.v v2, (x6)
vle64.v v3, (x7)
vrgb2y v4, v1
vse64.v v4, (x7)
ld x21, 0(x7)
addi x22, x0, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 105
addi x30, x30, 1
beq x21, x22, ok_28
addi x31, x31, 1
addi x29, x30, 0
ok_28:
ld x21, 8(x7)
addi x22, x0, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
slli x22, x22, 8
ori x22, x22, 255
addi x30, x30, 1
beq x21, x22, ok_29
addi x31, x31, 1
addi x29, x30, 0
ok_29:
addi x20, x0, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 100
sd x20, 0(x5)
addi x20, x0, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 0
slli x20, x20, 8
ori x20, x20, 200
sd x20, 8(x5)
vle64.v v1, (x5)
addi x11, x0, 0
slli x11, x11, 8
ori x11, x11, 0
slli x11, x11, 8
ori x11, x11, 0
slli x11, x11, 8
ori x11, x11, 0
slli x11, x11, 8
ori x11, x11, 2
slli x11, x11, 8
ori x11, x11, 1
slli x11, x11, 8
ori x11, x11, 2
slli x11, x11, 8
ori x11, x11, 1
vconv3 v5, v1, x11
vse64.v v5, (x7)
ld x21, 0(x7)
addi x22, x0, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 100
addi x30, x30, 1
beq x21, x22, ok_30
addi x31, x31, 1
addi x29, x30, 0
ok_30:
ld x21, 8(x7)
addi x22, x0, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 0
slli x22, x22, 8
ori x22, x22, 125
addi x30, x30, 1
beq x21, x22, ok_31
addi x31, x31, 1
addi x29, x30, 0
ok_31:
# done: x30 = checks, x31 = failures
