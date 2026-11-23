# vrgb2y vd, vs2: (77*R + 150*G + 29*B) >> 8, with R = vs2, G = vs2+1, B = vs2+2
# SELF-CHECKING: at the end x30 = number of checks, x31 = number of failures (PASS when x31 = 0), x29 = number of the last failing check
.text
li x30, 0
li x31, 0
li x6, 0x1000
li x20, 255
sb x20, 0(x6)
li x20, 0
sb x20, 1(x6)
li x20, 0
sb x20, 2(x6)
li x20, 255
sb x20, 3(x6)
li x20, 0
sb x20, 4(x6)
li x20, 128
sb x20, 5(x6)
li x20, 255
sb x20, 6(x6)
li x20, 0
sb x20, 7(x6)
li x7, 0x1100
li x20, 0
sb x20, 0(x7)
li x20, 255
sb x20, 1(x7)
li x20, 0
sb x20, 2(x7)
li x20, 255
sb x20, 3(x7)
li x20, 0
sb x20, 4(x7)
li x20, 128
sb x20, 5(x7)
li x20, 255
sb x20, 6(x7)
li x20, 255
sb x20, 7(x7)
li x8, 0x1200
li x20, 0
sb x20, 0(x8)
li x20, 0
sb x20, 1(x8)
li x20, 255
sb x20, 2(x8)
li x20, 255
sb x20, 3(x8)
li x20, 0
sb x20, 4(x8)
li x20, 128
sb x20, 5(x8)
li x20, 0
sb x20, 6(x8)
li x20, 255
sb x20, 7(x8)
li x5, 8
vsetvli x11, x5, e8, m1
vle8.v v1, (x6)
vle8.v v2, (x7)
vle8.v v3, (x8)
vrgb2y v4, v1
# check v4 = { 76, 149, 28, 255, 0, 128, 226, 178 }}  (red, green, blue, white, black, gray, yellow, cyan)
li x28, 0x2000
vse8.v v4, (x28)
lbu x21, 0(x28)
li x22, 76
addi x30, x30, 1
beq x21, x22, ok_1
addi x31, x31, 1
mv x29, x30
ok_1:
lbu x21, 1(x28)
li x22, 149
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
lbu x21, 2(x28)
li x22, 28
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
mv x29, x30
ok_3:
lbu x21, 3(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
lbu x21, 4(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
lbu x21, 5(x28)
li x22, 128
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
mv x29, x30
ok_6:
lbu x21, 6(x28)
li x22, 226
addi x30, x30, 1
beq x21, x22, ok_7
addi x31, x31, 1
mv x29, x30
ok_7:
lbu x21, 7(x28)
li x22, 178
addi x30, x30, 1
beq x21, x22, ok_8
addi x31, x31, 1
mv x29, x30
ok_8:
