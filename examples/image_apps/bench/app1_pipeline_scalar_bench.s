# Application 1: RGB -> grayscale -> smoothing -> threshold -> bright-pixel count [scalar]
# Input: 16 pixels as planar R (0x1000), G (0x1100), B (0x1200).
# gray = (77R+150G+29B)>>8  -> 0x1301   blur = (l+2c+r)>>2 (zero padded) -> 0x1401
# binary = blur>>7 (1 if blur>=128) -> 0x1501   x10 = number of bright pixels
# Expected gray=[17, 33, 49, 56, 61, 72, 109, 111, 150, 151, 155, 163, 192, 214, 212, 217]
# Expected blur=[16, 33, 46, 55, 62, 78, 100, 120, 140, 151, 156, 168, 190, 208, 213, 161]
# Expected count=8
.text
li x19, 4096
li x20, 35
sb x20, 0(x19)
li x20, 30
sb x20, 1(x19)
li x20, 43
sb x20, 2(x19)
li x20, 67
sb x20, 3(x19)
li x20, 54
sb x20, 4(x19)
li x20, 74
sb x20, 5(x19)
li x20, 93
sb x20, 6(x19)
li x20, 126
sb x20, 7(x19)
li x20, 145
sb x20, 8(x19)
li x20, 157
sb x20, 9(x19)
li x20, 143
sb x20, 10(x19)
li x20, 162
sb x20, 11(x19)
li x20, 183
sb x20, 12(x19)
li x20, 220
sb x20, 13(x19)
li x20, 212
sb x20, 14(x19)
li x20, 222
sb x20, 15(x19)
li x19, 4352
li x20, 9
sb x20, 0(x19)
li x20, 31
sb x20, 1(x19)
li x20, 51
sb x20, 2(x19)
li x20, 54
sb x20, 3(x19)
li x20, 65
sb x20, 4(x19)
li x20, 69
sb x20, 5(x19)
li x20, 118
sb x20, 6(x19)
li x20, 103
sb x20, 7(x19)
li x20, 157
sb x20, 8(x19)
li x20, 151
sb x20, 9(x19)
li x20, 159
sb x20, 10(x19)
li x20, 166
sb x20, 11(x19)
li x20, 198
sb x20, 12(x19)
li x20, 215
sb x20, 13(x19)
li x20, 212
sb x20, 14(x19)
li x20, 214
sb x20, 15(x19)
li x19, 4608
li x20, 17
sb x20, 0(x19)
li x20, 55
sb x20, 1(x19)
li x20, 58
sb x20, 2(x19)
li x20, 44
sb x20, 3(x19)
li x20, 65
sb x20, 4(x19)
li x20, 84
sb x20, 5(x19)
li x20, 110
sb x20, 6(x19)
li x20, 116
sb x20, 7(x19)
li x20, 128
sb x20, 8(x19)
li x20, 140
sb x20, 9(x19)
li x20, 169
sb x20, 10(x19)
li x20, 157
sb x20, 11(x19)
li x20, 189
sb x20, 12(x19)
li x20, 199
sb x20, 13(x19)
li x20, 214
sb x20, 14(x19)
li x20, 228
sb x20, 15(x19)
li x23, 4096
li x24, 4352
li x25, 4608
li x26, 4865
li x27, 5121
li x28, 5377
li x11, 0
li x12, 16
gray_1:
add x13, x23, x11
lbu x14, 0(x13)
add x13, x24, x11
lbu x15, 0(x13)
add x13, x25, x11
lbu x16, 0(x13)
li x17, 77
mul x14, x14, x17
li x17, 150
mul x15, x15, x17
li x17, 29
mul x16, x16, x17
add x14, x14, x15
add x14, x14, x16
srli x14, x14, 8
add x13, x26, x11
sb x14, 0(x13)
addi x11, x11, 1
blt x11, x12, gray_1
li x11, 0
blur_2:
add x13, x26, x11
lbu x14, -1(x13)
lbu x15, 0(x13)
lbu x16, 1(x13)
slli x15, x15, 1
add x14, x14, x15
add x14, x14, x16
srli x14, x14, 2
add x13, x27, x11
sb x14, 0(x13)
addi x11, x11, 1
blt x11, x12, blur_2
li x11, 0
li x10, 0
bin_3:
add x13, x27, x11
lbu x14, 0(x13)
srli x14, x14, 7
add x13, x28, x11
sb x14, 0(x13)
add x10, x10, x14
addi x11, x11, 1
blt x11, x12, bin_3
