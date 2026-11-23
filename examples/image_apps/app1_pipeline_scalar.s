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
li x30, 0
li x31, 0
li x29, 0
li x19, 4865
# check gray[0] = 17
lbu x21, 0(x19)
li x22, 17
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
# check gray[1] = 33
lbu x21, 1(x19)
li x22, 33
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
# check gray[2] = 49
lbu x21, 2(x19)
li x22, 49
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
mv x29, x30
ok_6:
# check gray[3] = 56
lbu x21, 3(x19)
li x22, 56
addi x30, x30, 1
beq x21, x22, ok_7
addi x31, x31, 1
mv x29, x30
ok_7:
# check gray[4] = 61
lbu x21, 4(x19)
li x22, 61
addi x30, x30, 1
beq x21, x22, ok_8
addi x31, x31, 1
mv x29, x30
ok_8:
# check gray[5] = 72
lbu x21, 5(x19)
li x22, 72
addi x30, x30, 1
beq x21, x22, ok_9
addi x31, x31, 1
mv x29, x30
ok_9:
# check gray[6] = 109
lbu x21, 6(x19)
li x22, 109
addi x30, x30, 1
beq x21, x22, ok_10
addi x31, x31, 1
mv x29, x30
ok_10:
# check gray[7] = 111
lbu x21, 7(x19)
li x22, 111
addi x30, x30, 1
beq x21, x22, ok_11
addi x31, x31, 1
mv x29, x30
ok_11:
# check gray[8] = 150
lbu x21, 8(x19)
li x22, 150
addi x30, x30, 1
beq x21, x22, ok_12
addi x31, x31, 1
mv x29, x30
ok_12:
# check gray[9] = 151
lbu x21, 9(x19)
li x22, 151
addi x30, x30, 1
beq x21, x22, ok_13
addi x31, x31, 1
mv x29, x30
ok_13:
# check gray[10] = 155
lbu x21, 10(x19)
li x22, 155
addi x30, x30, 1
beq x21, x22, ok_14
addi x31, x31, 1
mv x29, x30
ok_14:
# check gray[11] = 163
lbu x21, 11(x19)
li x22, 163
addi x30, x30, 1
beq x21, x22, ok_15
addi x31, x31, 1
mv x29, x30
ok_15:
# check gray[12] = 192
lbu x21, 12(x19)
li x22, 192
addi x30, x30, 1
beq x21, x22, ok_16
addi x31, x31, 1
mv x29, x30
ok_16:
# check gray[13] = 214
lbu x21, 13(x19)
li x22, 214
addi x30, x30, 1
beq x21, x22, ok_17
addi x31, x31, 1
mv x29, x30
ok_17:
# check gray[14] = 212
lbu x21, 14(x19)
li x22, 212
addi x30, x30, 1
beq x21, x22, ok_18
addi x31, x31, 1
mv x29, x30
ok_18:
# check gray[15] = 217
lbu x21, 15(x19)
li x22, 217
addi x30, x30, 1
beq x21, x22, ok_19
addi x31, x31, 1
mv x29, x30
ok_19:
li x19, 5121
# check blur[0] = 16
lbu x21, 0(x19)
li x22, 16
addi x30, x30, 1
beq x21, x22, ok_20
addi x31, x31, 1
mv x29, x30
ok_20:
# check blur[1] = 33
lbu x21, 1(x19)
li x22, 33
addi x30, x30, 1
beq x21, x22, ok_21
addi x31, x31, 1
mv x29, x30
ok_21:
# check blur[2] = 46
lbu x21, 2(x19)
li x22, 46
addi x30, x30, 1
beq x21, x22, ok_22
addi x31, x31, 1
mv x29, x30
ok_22:
# check blur[3] = 55
lbu x21, 3(x19)
li x22, 55
addi x30, x30, 1
beq x21, x22, ok_23
addi x31, x31, 1
mv x29, x30
ok_23:
# check blur[4] = 62
lbu x21, 4(x19)
li x22, 62
addi x30, x30, 1
beq x21, x22, ok_24
addi x31, x31, 1
mv x29, x30
ok_24:
# check blur[5] = 78
lbu x21, 5(x19)
li x22, 78
addi x30, x30, 1
beq x21, x22, ok_25
addi x31, x31, 1
mv x29, x30
ok_25:
# check blur[6] = 100
lbu x21, 6(x19)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok_26
addi x31, x31, 1
mv x29, x30
ok_26:
# check blur[7] = 120
lbu x21, 7(x19)
li x22, 120
addi x30, x30, 1
beq x21, x22, ok_27
addi x31, x31, 1
mv x29, x30
ok_27:
# check blur[8] = 140
lbu x21, 8(x19)
li x22, 140
addi x30, x30, 1
beq x21, x22, ok_28
addi x31, x31, 1
mv x29, x30
ok_28:
# check blur[9] = 151
lbu x21, 9(x19)
li x22, 151
addi x30, x30, 1
beq x21, x22, ok_29
addi x31, x31, 1
mv x29, x30
ok_29:
# check blur[10] = 156
lbu x21, 10(x19)
li x22, 156
addi x30, x30, 1
beq x21, x22, ok_30
addi x31, x31, 1
mv x29, x30
ok_30:
# check blur[11] = 168
lbu x21, 11(x19)
li x22, 168
addi x30, x30, 1
beq x21, x22, ok_31
addi x31, x31, 1
mv x29, x30
ok_31:
# check blur[12] = 190
lbu x21, 12(x19)
li x22, 190
addi x30, x30, 1
beq x21, x22, ok_32
addi x31, x31, 1
mv x29, x30
ok_32:
# check blur[13] = 208
lbu x21, 13(x19)
li x22, 208
addi x30, x30, 1
beq x21, x22, ok_33
addi x31, x31, 1
mv x29, x30
ok_33:
# check blur[14] = 213
lbu x21, 14(x19)
li x22, 213
addi x30, x30, 1
beq x21, x22, ok_34
addi x31, x31, 1
mv x29, x30
ok_34:
# check blur[15] = 161
lbu x21, 15(x19)
li x22, 161
addi x30, x30, 1
beq x21, x22, ok_35
addi x31, x31, 1
mv x29, x30
ok_35:
li x19, 5377
# check binary[0] = 0
lbu x21, 0(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_36
addi x31, x31, 1
mv x29, x30
ok_36:
# check binary[1] = 0
lbu x21, 1(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_37
addi x31, x31, 1
mv x29, x30
ok_37:
# check binary[2] = 0
lbu x21, 2(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_38
addi x31, x31, 1
mv x29, x30
ok_38:
# check binary[3] = 0
lbu x21, 3(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_39
addi x31, x31, 1
mv x29, x30
ok_39:
# check binary[4] = 0
lbu x21, 4(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_40
addi x31, x31, 1
mv x29, x30
ok_40:
# check binary[5] = 0
lbu x21, 5(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_41
addi x31, x31, 1
mv x29, x30
ok_41:
# check binary[6] = 0
lbu x21, 6(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_42
addi x31, x31, 1
mv x29, x30
ok_42:
# check binary[7] = 0
lbu x21, 7(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_43
addi x31, x31, 1
mv x29, x30
ok_43:
# check binary[8] = 1
lbu x21, 8(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok_44
addi x31, x31, 1
mv x29, x30
ok_44:
# check binary[9] = 1
lbu x21, 9(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok_45
addi x31, x31, 1
mv x29, x30
ok_45:
# check binary[10] = 1
lbu x21, 10(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok_46
addi x31, x31, 1
mv x29, x30
ok_46:
# check binary[11] = 1
lbu x21, 11(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok_47
addi x31, x31, 1
mv x29, x30
ok_47:
# check binary[12] = 1
lbu x21, 12(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok_48
addi x31, x31, 1
mv x29, x30
ok_48:
# check binary[13] = 1
lbu x21, 13(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok_49
addi x31, x31, 1
mv x29, x30
ok_49:
# check binary[14] = 1
lbu x21, 14(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok_50
addi x31, x31, 1
mv x29, x30
ok_50:
# check binary[15] = 1
lbu x21, 15(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok_51
addi x31, x31, 1
mv x29, x30
ok_51:
# check bright-pixel count = 8
li x22, 8
addi x30, x30, 1
beq x10, x22, ok_52
addi x31, x31, 1
mv x29, x30
ok_52:
