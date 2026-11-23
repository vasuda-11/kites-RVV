# vsetvli: vl = min(requested, VLMAX) where VLMAX = 128 / SEW
# x11 receives vl
# SELF-CHECKING: at the end x30 = number of checks, x31 = number of failures (PASS when x31 = 0), x29 = number of the last failing check
.text
li x30, 0
li x31, 0
li x5, 100
vsetvli x11, x5, e8, m1
# check x11 == 16 e8, request 100
li x22, 16
mv x21, x11
addi x30, x30, 1
beq x21, x22, ok_1
addi x31, x31, 1
mv x29, x30
ok_1:
li x5, 3
vsetvli x11, x5, e8, m1
# check x11 == 3 e8, request 3
li x22, 3
mv x21, x11
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
li x5, 0
vsetvli x11, x5, e8, m1
# check x11 == 0 e8, request 0
li x22, 0
mv x21, x11
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
mv x29, x30
ok_3:
li x5, 16
vsetvli x11, x5, e8, m1
# check x11 == 16 e8, request 16
li x22, 16
mv x21, x11
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
li x5, 100
vsetvli x11, x5, e16, m1
# check x11 == 8 e16, request 100
li x22, 8
mv x21, x11
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
li x5, 3
vsetvli x11, x5, e16, m1
# check x11 == 3 e16, request 3
li x22, 3
mv x21, x11
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
mv x29, x30
ok_6:
li x5, 0
vsetvli x11, x5, e16, m1
# check x11 == 0 e16, request 0
li x22, 0
mv x21, x11
addi x30, x30, 1
beq x21, x22, ok_7
addi x31, x31, 1
mv x29, x30
ok_7:
li x5, 8
vsetvli x11, x5, e16, m1
# check x11 == 8 e16, request 8
li x22, 8
mv x21, x11
addi x30, x30, 1
beq x21, x22, ok_8
addi x31, x31, 1
mv x29, x30
ok_8:
li x5, 100
vsetvli x11, x5, e32, m1
# check x11 == 4 e32, request 100
li x22, 4
mv x21, x11
addi x30, x30, 1
beq x21, x22, ok_9
addi x31, x31, 1
mv x29, x30
ok_9:
li x5, 3
vsetvli x11, x5, e32, m1
# check x11 == 3 e32, request 3
li x22, 3
mv x21, x11
addi x30, x30, 1
beq x21, x22, ok_10
addi x31, x31, 1
mv x29, x30
ok_10:
li x5, 0
vsetvli x11, x5, e32, m1
# check x11 == 0 e32, request 0
li x22, 0
mv x21, x11
addi x30, x30, 1
beq x21, x22, ok_11
addi x31, x31, 1
mv x29, x30
ok_11:
li x5, 4
vsetvli x11, x5, e32, m1
# check x11 == 4 e32, request 4
li x22, 4
mv x21, x11
addi x30, x30, 1
beq x21, x22, ok_12
addi x31, x31, 1
mv x29, x30
ok_12:
