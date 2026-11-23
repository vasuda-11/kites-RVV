# vsad rd, vs2, vs1: x[rd] = sum of |a-b| over the first vl elements (unsigned, 64-bit)
# SELF-CHECKING: at the end x30 = number of checks, x31 = number of failures (PASS when x31 = 0), x29 = number of the last failing check
.text
li x30, 0
li x31, 0
li x6, 0x1000
li x20, 0
sb x20, 0(x6)
li x20, 255
sb x20, 1(x6)
li x20, 10
sb x20, 2(x6)
li x20, 200
sb x20, 3(x6)
li x20, 100
sb x20, 4(x6)
li x20, 50
sb x20, 5(x6)
li x20, 0
sb x20, 6(x6)
li x20, 128
sb x20, 7(x6)
li x20, 1
sb x20, 8(x6)
li x20, 2
sb x20, 9(x6)
li x20, 3
sb x20, 10(x6)
li x20, 4
sb x20, 11(x6)
li x20, 5
sb x20, 12(x6)
li x20, 6
sb x20, 13(x6)
li x20, 7
sb x20, 14(x6)
li x20, 8
sb x20, 15(x6)
li x7, 0x1100
li x20, 255
sb x20, 0(x7)
li x20, 0
sb x20, 1(x7)
li x20, 10
sb x20, 2(x7)
li x20, 50
sb x20, 3(x7)
li x20, 200
sb x20, 4(x7)
li x20, 50
sb x20, 5(x7)
li x20, 1
sb x20, 6(x7)
li x20, 127
sb x20, 7(x7)
li x20, 8
sb x20, 8(x7)
li x20, 7
sb x20, 9(x7)
li x20, 6
sb x20, 10(x7)
li x20, 5
sb x20, 11(x7)
li x20, 4
sb x20, 12(x7)
li x20, 3
sb x20, 13(x7)
li x20, 2
sb x20, 14(x7)
li x20, 1
sb x20, 15(x7)
li x5, 16
vsetvli x11, x5, e8, m1
vle8.v v1, (x6)
vle8.v v2, (x7)
vsad x12, v1, v2
# check x12 == 794 e8 vl=16
li x22, 794
mv x21, x12
addi x30, x30, 1
beq x21, x22, ok_1
addi x31, x31, 1
mv x29, x30
ok_1:
li x5, 5
vsetvli x11, x5, e8, m1
vsad x12, v1, v2
# check x12 == 760 vl=5
li x22, 760
mv x21, x12
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
li x5, 0
vsetvli x11, x5, e8, m1
vsad x12, v1, v2
# check x12 == 0 vl=0
li x22, 0
mv x21, x12
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
mv x29, x30
ok_3:
li x6, 0x1000
li x20, -1
sw x20, 0(x6)
li x20, -1
sw x20, 4(x6)
li x20, -1
sw x20, 8(x6)
li x20, -1
sw x20, 12(x6)
li x7, 0x1100
li x20, 0
sw x20, 0(x7)
li x20, 0
sw x20, 4(x7)
li x20, 0
sw x20, 8(x7)
li x20, 1
sw x20, 12(x7)
li x5, 4
vsetvli x11, x5, e32, m1
vle32.v v1, (x6)
vle32.v v2, (x7)
vsad x12, v1, v2
# check x12 == 17179869179 (64-bit) e32, sum needs more than 32 bits
slli x21, x12, 32
srai x21, x21, 32
li x22, -5
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
srai x21, x12, 32
li x22, 3
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
