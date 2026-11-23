# vwredsumu.vs vd, vs2, vs1: vd[0] (2*SEW wide) = vs1[0] (2*SEW wide) + sum of the first vl unsigned elements of vs2
# result checked by re-reading the register at width 2*SEW
# SELF-CHECKING: at the end x30 = number of checks, x31 = number of failures (PASS when x31 = 0), x29 = number of the last failing check
.text
li x30, 0
li x31, 0
li x6, 0x1000
li x20, 1
sb x20, 0(x6)
li x20, 2
sb x20, 1(x6)
li x20, 3
sb x20, 2(x6)
li x20, 4
sb x20, 3(x6)
li x20, 5
sb x20, 4(x6)
li x20, 6
sb x20, 5(x6)
li x20, 7
sb x20, 6(x6)
li x20, 8
sb x20, 7(x6)
li x20, 9
sb x20, 8(x6)
li x20, 10
sb x20, 9(x6)
li x20, 11
sb x20, 10(x6)
li x20, 12
sb x20, 11(x6)
li x20, 13
sb x20, 12(x6)
li x20, 14
sb x20, 13(x6)
li x20, 250
sb x20, 14(x6)
li x20, 255
sb x20, 15(x6)
li x7, 0x1100
li x20, 250
sb x20, 0(x7)
li x20, 3
sb x20, 1(x7)
li x20, 0
sb x20, 2(x7)
li x20, 0
sb x20, 3(x7)
li x20, 0
sb x20, 4(x7)
li x20, 0
sb x20, 5(x7)
li x20, 0
sb x20, 6(x7)
li x20, 0
sb x20, 7(x7)
li x20, 0
sb x20, 8(x7)
li x20, 0
sb x20, 9(x7)
li x20, 0
sb x20, 10(x7)
li x20, 0
sb x20, 11(x7)
li x20, 0
sb x20, 12(x7)
li x20, 0
sb x20, 13(x7)
li x20, 0
sb x20, 14(x7)
li x20, 0
sb x20, 15(x7)
li x5, 16
vsetvli x11, x5, e8, m1
vle8.v v1, (x6)
vle8.v v2, (x7)
vwredsumu.vs v3, v1, v2
li x5, 5
vsetvli x11, x5, e8, m1
vwredsumu.vs v4, v1, v2
li x5, 0
vsetvli x11, x5, e8, m1
vwredsumu.vs v5, v1, v2
li x5, 1
vsetvli x11, x5, e16, m1
# check v3 = { 1628 }}  (e8, vl=16 (16-bit result))
li x28, 0x2000
vse16.v v3, (x28)
lhu x21, 0(x28)
li x22, 1628
addi x30, x30, 1
beq x21, x22, ok_1
addi x31, x31, 1
mv x29, x30
ok_1:
# check v4 = { 1033 }}  (e8, vl=5)
li x28, 0x2000
vse16.v v4, (x28)
lhu x21, 0(x28)
li x22, 1033
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
# check v5 = { 0 }}  (e8, vl=0: destination unchanged)
li x28, 0x2000
vse16.v v5, (x28)
lhu x21, 0(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
mv x29, x30
ok_3:
li x6, 0x1000
li x20, 65535
sh x20, 0(x6)
li x20, 1
sh x20, 2(x6)
li x20, 2
sh x20, 4(x6)
li x20, 3
sh x20, 6(x6)
li x20, 4
sh x20, 8(x6)
li x20, 5
sh x20, 10(x6)
li x20, 6
sh x20, 12(x6)
li x20, 7
sh x20, 14(x6)
li x7, 0x1100
li x20, 1
sh x20, 0(x7)
li x20, 2
sh x20, 2(x7)
li x20, 0
sh x20, 4(x7)
li x20, 0
sh x20, 6(x7)
li x20, 0
sh x20, 8(x7)
li x20, 0
sh x20, 10(x7)
li x20, 0
sh x20, 12(x7)
li x20, 0
sh x20, 14(x7)
li x5, 8
vsetvli x11, x5, e16, m1
vle16.v v1, (x6)
vle16.v v2, (x7)
vwredsumu.vs v6, v1, v2
li x5, 1
vsetvli x11, x5, e32, m1
# check v6 = { 196636 }}  (e16 (32-bit result))
li x28, 0x2000
vse32.v v6, (x28)
lw x21, 0(x28)
li x22, 196636
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
li x6, 0x1000
li x20, -1
sw x20, 0(x6)
li x20, 1
sw x20, 4(x6)
li x20, 2
sw x20, 8(x6)
li x20, 3
sw x20, 12(x6)
li x7, 0x1100
li x20, 7
sw x20, 0(x7)
li x20, 1
sw x20, 4(x7)
li x20, 0
sw x20, 8(x7)
li x20, 0
sw x20, 12(x7)
li x5, 4
vsetvli x11, x5, e32, m1
vle32.v v1, (x6)
vle32.v v2, (x7)
vwredsumu.vs v7, v1, v2
li x5, 2
vsetvli x11, x5, e32, m1
# check v7 = { 12, 2 }}  (e32 (64-bit result: low word, high word))
li x28, 0x2000
vse32.v v7, (x28)
lw x21, 0(x28)
li x22, 12
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
lw x21, 4(x28)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
mv x29, x30
ok_6:
