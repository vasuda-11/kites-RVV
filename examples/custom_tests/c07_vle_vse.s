# vle8/16/32.v and vse8/16/32.v: round trip through memory, only vl elements are stored
# SELF-CHECKING: at the end x30 = number of checks, x31 = number of failures (PASS when x31 = 0), x29 = number of the last failing check
.text
li x30, 0
li x31, 0
li x6, 0x1000
li x20, 0
sb x20, 0(x6)
li x20, 1
sb x20, 1(x6)
li x20, 127
sb x20, 2(x6)
li x20, 128
sb x20, 3(x6)
li x20, 200
sb x20, 4(x6)
li x20, 255
sb x20, 5(x6)
li x20, 9
sb x20, 6(x6)
li x20, 8
sb x20, 7(x6)
li x20, 7
sb x20, 8(x6)
li x20, 6
sb x20, 9(x6)
li x20, 5
sb x20, 10(x6)
li x20, 4
sb x20, 11(x6)
li x20, 3
sb x20, 12(x6)
li x20, 2
sb x20, 13(x6)
li x20, 1
sb x20, 14(x6)
li x20, 0
sb x20, 15(x6)
li x5, 16
vsetvli x11, x5, e8, m1
vle8.v v1, (x6)
li x7, 0x1100
vse8.v v1, (x7)
lbu x21, 0(x7)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_1
addi x31, x31, 1
mv x29, x30
ok_1:
lbu x21, 1(x7)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
lbu x21, 2(x7)
li x22, 127
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
mv x29, x30
ok_3:
lbu x21, 3(x7)
li x22, 128
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
lbu x21, 4(x7)
li x22, 200
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
lbu x21, 5(x7)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
mv x29, x30
ok_6:
lbu x21, 6(x7)
li x22, 9
addi x30, x30, 1
beq x21, x22, ok_7
addi x31, x31, 1
mv x29, x30
ok_7:
lbu x21, 7(x7)
li x22, 8
addi x30, x30, 1
beq x21, x22, ok_8
addi x31, x31, 1
mv x29, x30
ok_8:
lbu x21, 8(x7)
li x22, 7
addi x30, x30, 1
beq x21, x22, ok_9
addi x31, x31, 1
mv x29, x30
ok_9:
lbu x21, 9(x7)
li x22, 6
addi x30, x30, 1
beq x21, x22, ok_10
addi x31, x31, 1
mv x29, x30
ok_10:
lbu x21, 10(x7)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok_11
addi x31, x31, 1
mv x29, x30
ok_11:
lbu x21, 11(x7)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok_12
addi x31, x31, 1
mv x29, x30
ok_12:
lbu x21, 12(x7)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok_13
addi x31, x31, 1
mv x29, x30
ok_13:
lbu x21, 13(x7)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok_14
addi x31, x31, 1
mv x29, x30
ok_14:
lbu x21, 14(x7)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok_15
addi x31, x31, 1
mv x29, x30
ok_15:
lbu x21, 15(x7)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_16
addi x31, x31, 1
mv x29, x30
ok_16:
li x6, 0x1000
li x20, 0
sh x20, 0(x6)
li x20, 1
sh x20, 2(x6)
li x20, 32767
sh x20, 4(x6)
li x20, 32768
sh x20, 6(x6)
li x20, 65535
sh x20, 8(x6)
li x20, 300
sh x20, 10(x6)
li x20, 5
sh x20, 12(x6)
li x20, 6
sh x20, 14(x6)
li x5, 8
vsetvli x11, x5, e16, m1
vle16.v v1, (x6)
li x7, 0x1100
vse16.v v1, (x7)
lhu x21, 0(x7)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_17
addi x31, x31, 1
mv x29, x30
ok_17:
lhu x21, 2(x7)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok_18
addi x31, x31, 1
mv x29, x30
ok_18:
lhu x21, 4(x7)
li x22, 32767
addi x30, x30, 1
beq x21, x22, ok_19
addi x31, x31, 1
mv x29, x30
ok_19:
lhu x21, 6(x7)
li x22, 32768
addi x30, x30, 1
beq x21, x22, ok_20
addi x31, x31, 1
mv x29, x30
ok_20:
lhu x21, 8(x7)
li x22, 65535
addi x30, x30, 1
beq x21, x22, ok_21
addi x31, x31, 1
mv x29, x30
ok_21:
lhu x21, 10(x7)
li x22, 300
addi x30, x30, 1
beq x21, x22, ok_22
addi x31, x31, 1
mv x29, x30
ok_22:
lhu x21, 12(x7)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok_23
addi x31, x31, 1
mv x29, x30
ok_23:
lhu x21, 14(x7)
li x22, 6
addi x30, x30, 1
beq x21, x22, ok_24
addi x31, x31, 1
mv x29, x30
ok_24:
li x6, 0x1000
li x20, 0
sw x20, 0(x6)
li x20, 1
sw x20, 4(x6)
li x20, 2147479552
sw x20, 8(x6)
li x20, -2147483647
sw x20, 12(x6)
li x5, 4
vsetvli x11, x5, e32, m1
vle32.v v1, (x6)
li x7, 0x1100
vse32.v v1, (x7)
lw x21, 0(x7)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_25
addi x31, x31, 1
mv x29, x30
ok_25:
lw x21, 4(x7)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok_26
addi x31, x31, 1
mv x29, x30
ok_26:
lw x21, 8(x7)
li x22, 2147479552
addi x30, x30, 1
beq x21, x22, ok_27
addi x31, x31, 1
mv x29, x30
ok_27:
lw x21, 12(x7)
li x22, -2147483647
addi x30, x30, 1
beq x21, x22, ok_28
addi x31, x31, 1
mv x29, x30
ok_28:
li x7, 0x1200
li x20, 0x55555555
sw x20, 0(x7)
sw x20, 4(x7)
sw x20, 8(x7)
sw x20, 12(x7)
li x6, 0x1000
li x20, 10
sw x20, 0(x6)
li x20, 20
sw x20, 4(x6)
li x20, 30
sw x20, 8(x6)
li x20, 40
sw x20, 12(x6)
li x5, 3
vsetvli x11, x5, e32, m1
vle32.v v2, (x6)
vse32.v v2, (x7)
lw x21, 0(x7)
li x22, 10
addi x30, x30, 1
beq x21, x22, ok_29
addi x31, x31, 1
mv x29, x30
ok_29:
lw x21, 4(x7)
li x22, 20
addi x30, x30, 1
beq x21, x22, ok_30
addi x31, x31, 1
mv x29, x30
ok_30:
lw x21, 8(x7)
li x22, 30
addi x30, x30, 1
beq x21, x22, ok_31
addi x31, x31, 1
mv x29, x30
ok_31:
lw x21, 12(x7)
li x22, 1431655765
addi x30, x30, 1
beq x21, x22, ok_32
addi x31, x31, 1
mv x29, x30
ok_32:
