# vrsub.vx, vsrl.vi, vmul.vx, vmacc.vx
# vrsub: x - vs2   vsrl.vi: logical shift, amount mod SEW   vmul: vs2 * x   vmacc.vx vd, rs1, vs2: vd = rs1*vs2 + vd
# SELF-CHECKING: at the end x30 = number of checks, x31 = number of failures (PASS when x31 = 0), x29 = number of the last failing check
.text
li x30, 0
li x31, 0
li x6, 0x1000
li x20, 5
sw x20, 0(x6)
li x20, -10000
sw x20, 4(x6)
li x20, 100
sw x20, 8(x6)
li x20, 7
sw x20, 12(x6)
li x5, 4
vsetvli x11, x5, e32, m1
vle32.v v1, (x6)
li x12, 10
li x13, 3
vrsub.vx v3, v1, x12
vsrl.vi v4, v1, 1
vmul.vx v5, v1, x13
vmv.v.i v6, 1
vmacc.vx v6, x13, v1
vsrl.vi v7, v1, 31
# check v3 = { 5, 10010, -90, 3 }}  (vrsub e32)
li x28, 0x2000
vse32.v v3, (x28)
lw x21, 0(x28)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok_1
addi x31, x31, 1
mv x29, x30
ok_1:
lw x21, 4(x28)
li x22, 10010
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
lw x21, 8(x28)
li x22, -90
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
mv x29, x30
ok_3:
lw x21, 12(x28)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
# check v4 = { 2, 2147478648, 50, 3 }}  (vsrl 1 (logical: a negative number becomes a large positive one))
li x28, 0x2000
vse32.v v4, (x28)
lw x21, 0(x28)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
lw x21, 4(x28)
li x22, 2147478648
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
mv x29, x30
ok_6:
lw x21, 8(x28)
li x22, 50
addi x30, x30, 1
beq x21, x22, ok_7
addi x31, x31, 1
mv x29, x30
ok_7:
lw x21, 12(x28)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok_8
addi x31, x31, 1
mv x29, x30
ok_8:
# check v5 = { 15, -30000, 300, 21 }}  (vmul e32)
li x28, 0x2000
vse32.v v5, (x28)
lw x21, 0(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_9
addi x31, x31, 1
mv x29, x30
ok_9:
lw x21, 4(x28)
li x22, -30000
addi x30, x30, 1
beq x21, x22, ok_10
addi x31, x31, 1
mv x29, x30
ok_10:
lw x21, 8(x28)
li x22, 300
addi x30, x30, 1
beq x21, x22, ok_11
addi x31, x31, 1
mv x29, x30
ok_11:
lw x21, 12(x28)
li x22, 21
addi x30, x30, 1
beq x21, x22, ok_12
addi x31, x31, 1
mv x29, x30
ok_12:
# check v6 = { 16, -29999, 301, 22 }}  (vmacc e32)
li x28, 0x2000
vse32.v v6, (x28)
lw x21, 0(x28)
li x22, 16
addi x30, x30, 1
beq x21, x22, ok_13
addi x31, x31, 1
mv x29, x30
ok_13:
lw x21, 4(x28)
li x22, -29999
addi x30, x30, 1
beq x21, x22, ok_14
addi x31, x31, 1
mv x29, x30
ok_14:
lw x21, 8(x28)
li x22, 301
addi x30, x30, 1
beq x21, x22, ok_15
addi x31, x31, 1
mv x29, x30
ok_15:
lw x21, 12(x28)
li x22, 22
addi x30, x30, 1
beq x21, x22, ok_16
addi x31, x31, 1
mv x29, x30
ok_16:
# check v7 = { 0, 1, 0, 0 }}  (vsrl 31)
li x28, 0x2000
vse32.v v7, (x28)
lw x21, 0(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_17
addi x31, x31, 1
mv x29, x30
ok_17:
lw x21, 4(x28)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok_18
addi x31, x31, 1
mv x29, x30
ok_18:
lw x21, 8(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_19
addi x31, x31, 1
mv x29, x30
ok_19:
lw x21, 12(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_20
addi x31, x31, 1
mv x29, x30
ok_20:
li x6, 0x1000
li x20, 200
sb x20, 0(x6)
li x20, 3
sb x20, 1(x6)
li x20, 128
sb x20, 2(x6)
li x20, 255
sb x20, 3(x6)
li x5, 4
vsetvli x11, x5, e8, m1
vle8.v v1, (x6)
li x14, 100
vrsub.vx v3, v1, x12
vsrl.vi v4, v1, 4
vsrl.vi v5, v1, 9
vmul.vx v6, v1, x14
# check v3 = { 66, 7, 138, 11 }}  (vrsub e8 wraps)
li x28, 0x2000
vse8.v v3, (x28)
lbu x21, 0(x28)
li x22, 66
addi x30, x30, 1
beq x21, x22, ok_21
addi x31, x31, 1
mv x29, x30
ok_21:
lbu x21, 1(x28)
li x22, 7
addi x30, x30, 1
beq x21, x22, ok_22
addi x31, x31, 1
mv x29, x30
ok_22:
lbu x21, 2(x28)
li x22, 138
addi x30, x30, 1
beq x21, x22, ok_23
addi x31, x31, 1
mv x29, x30
ok_23:
lbu x21, 3(x28)
li x22, 11
addi x30, x30, 1
beq x21, x22, ok_24
addi x31, x31, 1
mv x29, x30
ok_24:
# check v4 = { 12, 0, 8, 15 }}  (vsrl 4 e8)
li x28, 0x2000
vse8.v v4, (x28)
lbu x21, 0(x28)
li x22, 12
addi x30, x30, 1
beq x21, x22, ok_25
addi x31, x31, 1
mv x29, x30
ok_25:
lbu x21, 1(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_26
addi x31, x31, 1
mv x29, x30
ok_26:
lbu x21, 2(x28)
li x22, 8
addi x30, x30, 1
beq x21, x22, ok_27
addi x31, x31, 1
mv x29, x30
ok_27:
lbu x21, 3(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_28
addi x31, x31, 1
mv x29, x30
ok_28:
# check v5 = { 100, 1, 64, 127 }}  (vsrl 9 at e8 shifts by 9 mod 8 = 1)
li x28, 0x2000
vse8.v v5, (x28)
lbu x21, 0(x28)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok_29
addi x31, x31, 1
mv x29, x30
ok_29:
lbu x21, 1(x28)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok_30
addi x31, x31, 1
mv x29, x30
ok_30:
lbu x21, 2(x28)
li x22, 64
addi x30, x30, 1
beq x21, x22, ok_31
addi x31, x31, 1
mv x29, x30
ok_31:
lbu x21, 3(x28)
li x22, 127
addi x30, x30, 1
beq x21, x22, ok_32
addi x31, x31, 1
mv x29, x30
ok_32:
# check v6 = { 32, 44, 0, 156 }}  (vmul e8 wraps)
li x28, 0x2000
vse8.v v6, (x28)
lbu x21, 0(x28)
li x22, 32
addi x30, x30, 1
beq x21, x22, ok_33
addi x31, x31, 1
mv x29, x30
ok_33:
lbu x21, 1(x28)
li x22, 44
addi x30, x30, 1
beq x21, x22, ok_34
addi x31, x31, 1
mv x29, x30
ok_34:
lbu x21, 2(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_35
addi x31, x31, 1
mv x29, x30
ok_35:
lbu x21, 3(x28)
li x22, 156
addi x30, x30, 1
beq x21, x22, ok_36
addi x31, x31, 1
mv x29, x30
ok_36:
