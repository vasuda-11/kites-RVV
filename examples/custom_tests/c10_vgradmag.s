# vgradmag: |gx| + |gy| on signed elements, unsigned result saturated at 2^SEW - 1
# v1 = gx (vs2), v2 = gy (vs1)
# SELF-CHECKING: at the end x30 = number of checks, x31 = number of failures (PASS when x31 = 0), x29 = number of the last failing check
.text
li x30, 0
li x31, 0
li x6, 0x1000
li x20, 0
sb x20, 0(x6)
li x20, 100
sb x20, 1(x6)
li x20, 127
sb x20, 2(x6)
li x20, 128
sb x20, 3(x6)
li x20, 128
sb x20, 4(x6)
li x20, 50
sb x20, 5(x6)
li x20, 255
sb x20, 6(x6)
li x20, 10
sb x20, 7(x6)
li x7, 0x1100
li x20, 0
sb x20, 0(x7)
li x20, 100
sb x20, 1(x7)
li x20, 128
sb x20, 2(x7)
li x20, 128
sb x20, 3(x7)
li x20, 0
sb x20, 4(x7)
li x20, 196
sb x20, 5(x7)
li x20, 255
sb x20, 6(x7)
li x20, 236
sb x20, 7(x7)
li x5, 8
vsetvli x11, x5, e8, m1
vle8.v v1, (x6)
vle8.v v2, (x7)
vgradmag v3, v1, v2
# check v3 = { 0, 200, 255, 255, 128, 110, 2, 30 }}  (e8 saturates at 255)
li x28, 0x2000
vse8.v v3, (x28)
lbu x21, 0(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_1
addi x31, x31, 1
mv x29, x30
ok_1:
lbu x21, 1(x28)
li x22, 200
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
lbu x21, 2(x28)
li x22, 255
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
li x22, 128
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
lbu x21, 5(x28)
li x22, 110
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
mv x29, x30
ok_6:
lbu x21, 6(x28)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok_7
addi x31, x31, 1
mv x29, x30
ok_7:
lbu x21, 7(x28)
li x22, 30
addi x30, x30, 1
beq x21, x22, ok_8
addi x31, x31, 1
mv x29, x30
ok_8:
li x6, 0x1000
li x20, -100000
sw x20, 0(x6)
li x20, 70000
sw x20, 4(x6)
li x20, -2147483647
sw x20, 8(x6)
li x20, 5
sw x20, 12(x6)
li x7, 0x1100
li x20, 100000
sw x20, 0(x7)
li x20, -70000
sw x20, 4(x7)
li x20, -2147483647
sw x20, 8(x7)
li x20, -5
sw x20, 12(x7)
li x5, 4
vsetvli x11, x5, e32, m1
vle32.v v1, (x6)
vle32.v v2, (x7)
vgradmag v3, v1, v2
# check v3 = { 200000, 140000, -2, 10 }}  (e32 (second sum saturates to 0xFFFFFFFF = -1 when read signed))
li x28, 0x2000
vse32.v v3, (x28)
lw x21, 0(x28)
li x22, 200000
addi x30, x30, 1
beq x21, x22, ok_9
addi x31, x31, 1
mv x29, x30
ok_9:
lw x21, 4(x28)
li x22, 140000
addi x30, x30, 1
beq x21, x22, ok_10
addi x31, x31, 1
mv x29, x30
ok_10:
lw x21, 8(x28)
li x22, -2
addi x30, x30, 1
beq x21, x22, ok_11
addi x31, x31, 1
mv x29, x30
ok_11:
lw x21, 12(x28)
li x22, 10
addi x30, x30, 1
beq x21, x22, ok_12
addi x31, x31, 1
mv x29, x30
ok_12:
