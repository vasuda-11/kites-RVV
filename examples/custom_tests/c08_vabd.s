# vabd: |vs2 - vs1| on unsigned elements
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
li x5, 8
vsetvli x11, x5, e8, m1
vle8.v v1, (x6)
vle8.v v2, (x7)
vabd v3, v1, v2
# check v3 = { 255, 255, 0, 150, 100, 0, 1, 1 }}  (e8)
li x28, 0x2000
vse8.v v3, (x28)
lbu x21, 0(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_1
addi x31, x31, 1
mv x29, x30
ok_1:
lbu x21, 1(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
lbu x21, 2(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
mv x29, x30
ok_3:
lbu x21, 3(x28)
li x22, 150
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
lbu x21, 4(x28)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
lbu x21, 5(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
mv x29, x30
ok_6:
lbu x21, 6(x28)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok_7
addi x31, x31, 1
mv x29, x30
ok_7:
lbu x21, 7(x28)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok_8
addi x31, x31, 1
mv x29, x30
ok_8:
li x6, 0x1000
li x20, -1
sw x20, 0(x6)
li x20, 0
sw x20, 4(x6)
li x20, 5
sw x20, 8(x6)
li x20, 100
sw x20, 12(x6)
li x7, 0x1100
li x20, 0
sw x20, 0(x7)
li x20, -1
sw x20, 4(x7)
li x20, 9
sw x20, 8(x7)
li x20, 100
sw x20, 12(x7)
li x5, 4
vsetvli x11, x5, e32, m1
vle32.v v1, (x6)
vle32.v v2, (x7)
vabd v3, v1, v2
# check v3 = { -1, -1, 4, 0 }}  (e32 full unsigned range)
li x28, 0x2000
vse32.v v3, (x28)
lw x21, 0(x28)
li x22, -1
addi x30, x30, 1
beq x21, x22, ok_9
addi x31, x31, 1
mv x29, x30
ok_9:
lw x21, 4(x28)
li x22, -1
addi x30, x30, 1
beq x21, x22, ok_10
addi x31, x31, 1
mv x29, x30
ok_10:
lw x21, 8(x28)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok_11
addi x31, x31, 1
mv x29, x30
ok_11:
lw x21, 12(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_12
addi x31, x31, 1
mv x29, x30
ok_12:
