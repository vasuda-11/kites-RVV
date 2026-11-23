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
