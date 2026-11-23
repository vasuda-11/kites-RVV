# vadd.vv / vsub.vv (vsub computes vs2 - vs1; results wrap at SEW bits)
# v1 = vs2, v2 = vs1
# SELF-CHECKING: at the end x30 = number of checks, x31 = number of failures (PASS when x31 = 0), x29 = number of the last failing check
.text
li x30, 0
li x31, 0
li x6, 0x1000
li x20, 5
sw x20, 0(x6)
li x20, -3
sw x20, 4(x6)
li x20, 100
sw x20, 8(x6)
li x20, 7
sw x20, 12(x6)
li x7, 0x1100
li x20, 2
sw x20, 0(x7)
li x20, 9
sw x20, 4(x7)
li x20, -50
sw x20, 8(x7)
li x20, 7
sw x20, 12(x7)
li x5, 4
vsetvli x11, x5, e32, m1
vle32.v v1, (x6)
vle32.v v2, (x7)
vadd.vv v3, v1, v2
vsub.vv v4, v1, v2
vadd.v v5, v1, v2
# check v3 = { 7, 6, 50, 14 }}  (vadd e32)
li x28, 0x2000
vse32.v v3, (x28)
lw x21, 0(x28)
li x22, 7
addi x30, x30, 1
beq x21, x22, ok_1
addi x31, x31, 1
mv x29, x30
ok_1:
lw x21, 4(x28)
li x22, 6
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
lw x21, 8(x28)
li x22, 50
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
mv x29, x30
ok_3:
lw x21, 12(x28)
li x22, 14
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
# check v4 = { 3, -12, 150, 0 }}  (vsub e32)
li x28, 0x2000
vse32.v v4, (x28)
lw x21, 0(x28)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
lw x21, 4(x28)
li x22, -12
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
mv x29, x30
ok_6:
lw x21, 8(x28)
li x22, 150
addi x30, x30, 1
beq x21, x22, ok_7
addi x31, x31, 1
mv x29, x30
ok_7:
lw x21, 12(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_8
addi x31, x31, 1
mv x29, x30
ok_8:
# check v5 = { 7, 6, 50, 14 }}  (old spelling vadd.v)
li x28, 0x2000
vse32.v v5, (x28)
lw x21, 0(x28)
li x22, 7
addi x30, x30, 1
beq x21, x22, ok_9
addi x31, x31, 1
mv x29, x30
ok_9:
lw x21, 4(x28)
li x22, 6
addi x30, x30, 1
beq x21, x22, ok_10
addi x31, x31, 1
mv x29, x30
ok_10:
lw x21, 8(x28)
li x22, 50
addi x30, x30, 1
beq x21, x22, ok_11
addi x31, x31, 1
mv x29, x30
ok_11:
lw x21, 12(x28)
li x22, 14
addi x30, x30, 1
beq x21, x22, ok_12
addi x31, x31, 1
mv x29, x30
ok_12:
li x6, 0x1000
li x20, 200
sb x20, 0(x6)
li x20, 100
sb x20, 1(x6)
li x20, 255
sb x20, 2(x6)
li x20, 0
sb x20, 3(x6)
li x20, 127
sb x20, 4(x6)
li x20, 128
sb x20, 5(x6)
li x20, 1
sb x20, 6(x6)
li x20, 2
sb x20, 7(x6)
li x7, 0x1100
li x20, 100
sb x20, 0(x7)
li x20, 100
sb x20, 1(x7)
li x20, 1
sb x20, 2(x7)
li x20, 0
sb x20, 3(x7)
li x20, 1
sb x20, 4(x7)
li x20, 128
sb x20, 5(x7)
li x20, 255
sb x20, 6(x7)
li x20, 2
sb x20, 7(x7)
li x5, 8
vsetvli x11, x5, e8, m1
vle8.v v1, (x6)
vle8.v v2, (x7)
vadd.vv v3, v1, v2
vsub.vv v4, v1, v2
# check v3 = { 44, 200, 0, 0, 128, 0, 0, 4 }}  (vadd e8 wraps)
li x28, 0x2000
vse8.v v3, (x28)
lbu x21, 0(x28)
li x22, 44
addi x30, x30, 1
beq x21, x22, ok_13
addi x31, x31, 1
mv x29, x30
ok_13:
lbu x21, 1(x28)
li x22, 200
addi x30, x30, 1
beq x21, x22, ok_14
addi x31, x31, 1
mv x29, x30
ok_14:
lbu x21, 2(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_15
addi x31, x31, 1
mv x29, x30
ok_15:
lbu x21, 3(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_16
addi x31, x31, 1
mv x29, x30
ok_16:
lbu x21, 4(x28)
li x22, 128
addi x30, x30, 1
beq x21, x22, ok_17
addi x31, x31, 1
mv x29, x30
ok_17:
lbu x21, 5(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_18
addi x31, x31, 1
mv x29, x30
ok_18:
lbu x21, 6(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_19
addi x31, x31, 1
mv x29, x30
ok_19:
lbu x21, 7(x28)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok_20
addi x31, x31, 1
mv x29, x30
ok_20:
# check v4 = { 100, 0, 254, 0, 126, 0, 2, 0 }}  (vsub e8 wraps)
li x28, 0x2000
vse8.v v4, (x28)
lbu x21, 0(x28)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok_21
addi x31, x31, 1
mv x29, x30
ok_21:
lbu x21, 1(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_22
addi x31, x31, 1
mv x29, x30
ok_22:
lbu x21, 2(x28)
li x22, 254
addi x30, x30, 1
beq x21, x22, ok_23
addi x31, x31, 1
mv x29, x30
ok_23:
lbu x21, 3(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_24
addi x31, x31, 1
mv x29, x30
ok_24:
lbu x21, 4(x28)
li x22, 126
addi x30, x30, 1
beq x21, x22, ok_25
addi x31, x31, 1
mv x29, x30
ok_25:
lbu x21, 5(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_26
addi x31, x31, 1
mv x29, x30
ok_26:
lbu x21, 6(x28)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok_27
addi x31, x31, 1
mv x29, x30
ok_27:
lbu x21, 7(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_28
addi x31, x31, 1
mv x29, x30
ok_28:
