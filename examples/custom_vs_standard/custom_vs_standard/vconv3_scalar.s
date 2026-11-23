# vconv3 -- 3-tap smoothing (3,5,2)>>3, zero padded, 8 pixels  [sca]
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
li x23, 4354
li x25, 5120
li x11, 0
li x12, 8
li x26, 3
li x27, 5
li x28, 2
l_1:
slli x13, x11, 1
add x14, x23, x13
lhu x15, -2(x14)
lhu x16, 0(x14)
lhu x17, 2(x14)
mul x15, x15, x26
mul x16, x16, x27
mul x17, x17, x28
add x15, x15, x16
add x15, x15, x17
srli x15, x15, 3
add x14, x25, x13
sh x15, 0(x14)
addi x11, x11, 1
blt x11, x12, l_1
li x30, 0
li x31, 0
li x29, 0
li x19, 5120
# check conv3[0] = 647
lhu x21, 0(x19)
li x22, 647
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
# check conv3[1] = 894
lhu x21, 2(x19)
li x22, 894
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
mv x29, x30
ok_3:
# check conv3[2] = 603
lhu x21, 4(x19)
li x22, 603
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
# check conv3[3] = 452
lhu x21, 6(x19)
li x22, 452
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
# check conv3[4] = 739
lhu x21, 8(x19)
li x22, 739
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
mv x29, x30
ok_6:
# check conv3[5] = 793
lhu x21, 10(x19)
li x22, 793
addi x30, x30, 1
beq x21, x22, ok_7
addi x31, x31, 1
mv x29, x30
ok_7:
# check conv3[6] = 589
lhu x21, 12(x19)
li x22, 589
addi x30, x30, 1
beq x21, x22, ok_8
addi x31, x31, 1
mv x29, x30
ok_8:
# check conv3[7] = 297
lhu x21, 14(x19)
li x22, 297
addi x30, x30, 1
beq x21, x22, ok_9
addi x31, x31, 1
mv x29, x30
ok_9:
