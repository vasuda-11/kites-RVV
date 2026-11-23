# vgradmag -- gradient magnitude |gx|+|gy| (signed 16-bit inputs)  [std]
# Inputs: gx at 0x1000, gy at 0x1100
# Expected: out at 0x1400 = [588, 1016, 1111, 1455, 1397, 857, 869, 607]
.text
li x19, 4096
li x20, -458
sh x20, 0(x19)
li x20, 564
sh x20, 2(x19)
li x20, -571
sh x20, 4(x19)
li x20, 630
sh x20, 6(x19)
li x20, 721
sh x20, 8(x19)
li x20, 4
sh x20, 10(x19)
li x20, 319
sh x20, 12(x19)
li x20, -537
sh x20, 14(x19)
li x19, 4352
li x20, 130
sh x20, 0(x19)
li x20, 452
sh x20, 2(x19)
li x20, -540
sh x20, 4(x19)
li x20, -825
sh x20, 6(x19)
li x20, -676
sh x20, 8(x19)
li x20, -853
sh x20, 10(x19)
li x20, -550
sh x20, 12(x19)
li x20, 70
sh x20, 14(x19)
li x5, 8
vsetvli x6, x5, e16, m1
li x19, 4096
vle16.v v1, (x19)
li x19, 4352
vle16.v v2, (x19)
#compute
vrsub.vx v4, v1, x0
vmax.vv v4, v1, v4
vrsub.vx v5, v2, x0
vmax.vv v5, v2, v5
vadd.vv v6, v4, v5
li x19, 5120
vse16.v v6, (x19)
li x30, 0
li x31, 0
li x29, 0
li x19, 5120
# check gradmag[0] = 588
lhu x21, 0(x19)
li x22, 588
addi x30, x30, 1
beq x21, x22, ok_1
addi x31, x31, 1
mv x29, x30
ok_1:
# check gradmag[1] = 1016
lhu x21, 2(x19)
li x22, 1016
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
# check gradmag[2] = 1111
lhu x21, 4(x19)
li x22, 1111
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
mv x29, x30
ok_3:
# check gradmag[3] = 1455
lhu x21, 6(x19)
li x22, 1455
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
# check gradmag[4] = 1397
lhu x21, 8(x19)
li x22, 1397
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
# check gradmag[5] = 857
lhu x21, 10(x19)
li x22, 857
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
mv x29, x30
ok_6:
# check gradmag[6] = 869
lhu x21, 12(x19)
li x22, 869
addi x30, x30, 1
beq x21, x22, ok_7
addi x31, x31, 1
mv x29, x30
ok_7:
# check gradmag[7] = 607
lhu x21, 14(x19)
li x22, 607
addi x30, x30, 1
beq x21, x22, ok_8
addi x31, x31, 1
mv x29, x30
ok_8:
