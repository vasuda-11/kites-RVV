# vrgb2y -- RGB -> grayscale (77R+150G+29B)>>8 for 8 pixels  [sca]
# Inputs: R 0x1000, G 0x1100, B 0x1200
# Expected: out at 0x1400 = [221, 131, 170, 94, 134, 56, 160, 81]
.text
li x19, 4096
li x20, 198
sh x20, 0(x19)
li x20, 108
sh x20, 2(x19)
li x20, 77
sh x20, 4(x19)
li x20, 236
sh x20, 6(x19)
li x20, 91
sh x20, 8(x19)
li x20, 173
sh x20, 10(x19)
li x20, 42
sh x20, 12(x19)
li x20, 44
sh x20, 14(x19)
li x19, 4352
li x20, 240
sh x20, 0(x19)
li x20, 161
sh x20, 2(x19)
li x20, 206
sh x20, 4(x19)
li x20, 21
sh x20, 6(x19)
li x20, 137
sh x20, 8(x19)
li x20, 3
sh x20, 10(x19)
li x20, 217
sh x20, 12(x19)
li x20, 104
sh x20, 14(x19)
li x19, 4608
li x20, 185
sh x20, 0(x19)
li x20, 41
sh x20, 2(x19)
li x20, 236
sh x20, 4(x19)
li x20, 101
sh x20, 6(x19)
li x20, 236
sh x20, 8(x19)
li x20, 26
sh x20, 10(x19)
li x20, 183
sh x20, 12(x19)
li x20, 66
sh x20, 14(x19)
li x23, 4096
li x24, 4352
li x26, 4608
li x25, 5120
li x11, 0
li x12, 8
l_1:
slli x13, x11, 1
add x14, x23, x13
lhu x15, 0(x14)
add x14, x24, x13
lhu x16, 0(x14)
add x14, x26, x13
lhu x17, 0(x14)
li x18, 77
mul x15, x15, x18
li x18, 150
mul x16, x16, x18
li x18, 29
mul x17, x17, x18
add x15, x15, x16
add x15, x15, x17
srli x15, x15, 8
add x14, x25, x13
sh x15, 0(x14)
addi x11, x11, 1
blt x11, x12, l_1
