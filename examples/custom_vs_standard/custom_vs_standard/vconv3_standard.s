# vconv3 -- 3-tap smoothing (3,5,2)>>3, zero padded, 8 pixels  [std]
# Inputs: X at 0x1102..0x1111 (zero pad halfwords at 0x1100 and 0x1112)
# Expected: out at 0x1400 = [647, 894, 603, 452, 739, 793, 589, 297]
.text
li x19, 4354
li x20, 700
sh x20, 0(x19)
li x20, 839
sh x20, 2(x19)
li x20, 429
sh x20, 4(x19)
li x20, 83
sh x20, 6(x19)
li x20, 959
sh x20, 8(x19)
li x20, 435
sh x20, 10(x19)
li x20, 647
sh x20, 12(x19)
li x20, 88
sh x20, 14(x19)
li x5, 8
vsetvli x6, x5, e16, m1
li x19, 4352
vle16.v v1, (x19)
li x19, 4354
vle16.v v2, (x19)
li x19, 4356
vle16.v v3, (x19)
#compute
li x7, 3
vmul.vx v4, v1, x7
li x7, 5
vmul.vx v5, v2, x7
li x7, 2
vmul.vx v6, v3, x7
vadd.vv v4, v4, v5
vadd.vv v4, v4, v6
vsrl.vi v4, v4, 3
li x19, 5120
vse16.v v4, (x19)
li x30, 0
li x31, 0
li x29, 0
li x19, 5120
# check conv3[0] = 647
lhu x21, 0(x19)
li x22, 647
addi x30, x30, 1
beq x21, x22, ok_1
addi x31, x31, 1
mv x29, x30
ok_1:
# check conv3[1] = 894
lhu x21, 2(x19)
li x22, 894
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
# check conv3[2] = 603
lhu x21, 4(x19)
li x22, 603
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
mv x29, x30
ok_3:
# check conv3[3] = 452
lhu x21, 6(x19)
li x22, 452
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
# check conv3[4] = 739
lhu x21, 8(x19)
li x22, 739
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
# check conv3[5] = 793
lhu x21, 10(x19)
li x22, 793
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
mv x29, x30
ok_6:
# check conv3[6] = 589
lhu x21, 12(x19)
li x22, 589
addi x30, x30, 1
beq x21, x22, ok_7
addi x31, x31, 1
mv x29, x30
ok_7:
# check conv3[7] = 297
lhu x21, 14(x19)
li x22, 297
addi x30, x30, 1
beq x21, x22, ok_8
addi x31, x31, 1
mv x29, x30
ok_8:
