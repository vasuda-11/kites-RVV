# Application 2: edge strength |gx|+|gy| of a pixel row (Sobel-style) [scalar]
# Row P at 0x1101..0x1110 (zero border bytes at 0x1100 and 0x1111), row above U at 0x1000, row below D at 0x1200.
# gx = P[i+1]-P[i-1], gy = D[i]-U[i], edge[i] = |gx|+|gy| -> 0x1301; x10 = sum of edge strengths
# Expected edge=[113, 22, 65, 122, 116, 159, 62, 96, 12, 26, 118, 75, 64, 80, 33, 63]
# Expected total=1226
.text
li x19, 4096
li x20, 91
sb x20, 0(x19)
li x20, 8
sb x20, 1(x19)
li x20, 72
sb x20, 2(x19)
li x20, 7
sb x20, 3(x19)
li x20, 79
sb x20, 4(x19)
li x20, 26
sb x20, 5(x19)
li x20, 63
sb x20, 6(x19)
li x20, 87
sb x20, 7(x19)
li x20, 68
sb x20, 8(x19)
li x20, 54
sb x20, 9(x19)
li x20, 99
sb x20, 10(x19)
li x20, 40
sb x20, 11(x19)
li x20, 59
sb x20, 12(x19)
li x20, 74
sb x20, 13(x19)
li x20, 58
sb x20, 14(x19)
li x20, 46
sb x20, 15(x19)
li x19, 4353
li x20, 38
sb x20, 0(x19)
li x20, 31
sb x20, 1(x19)
li x20, 23
sb x20, 2(x19)
li x20, 89
sb x20, 3(x19)
li x20, 99
sb x20, 4(x19)
li x20, 31
sb x20, 5(x19)
li x20, 10
sb x20, 6(x19)
li x20, 73
sb x20, 7(x19)
li x20, 38
sb x20, 8(x19)
li x20, 67
sb x20, 9(x19)
li x20, 63
sb x20, 10(x19)
li x20, 43
sb x20, 11(x19)
li x20, 93
sb x20, 12(x19)
li x20, 57
sb x20, 13(x19)
li x20, 36
sb x20, 14(x19)
li x20, 77
sb x20, 15(x19)
li x19, 4608
li x20, 9
sb x20, 0(x19)
li x20, 15
sb x20, 1(x19)
li x20, 65
sb x20, 2(x19)
li x20, 53
sb x20, 3(x19)
li x20, 21
sb x20, 4(x19)
li x20, 96
sb x20, 5(x19)
li x20, 43
sb x20, 6(x19)
li x20, 19
sb x20, 7(x19)
li x20, 62
sb x20, 8(x19)
li x20, 53
sb x20, 9(x19)
li x20, 5
sb x20, 10(x19)
li x20, 85
sb x20, 11(x19)
li x20, 9
sb x20, 12(x19)
li x20, 97
sb x20, 13(x19)
li x20, 71
sb x20, 14(x19)
li x20, 73
sb x20, 15(x19)
li x23, 4353
li x24, 4096
li x25, 4608
li x26, 4865
li x11, 0
li x12, 16
li x10, 0
edge_1:
add x13, x23, x11
lbu x14, 1(x13)
lbu x15, -1(x13)
sub x14, x14, x15
srai x15, x14, 63
xor x14, x14, x15
sub x14, x14, x15
add x13, x25, x11
lbu x16, 0(x13)
add x13, x24, x11
lbu x17, 0(x13)
sub x16, x16, x17
srai x17, x16, 63
xor x16, x16, x17
sub x16, x16, x17
add x14, x14, x16
add x13, x26, x11
sb x14, 0(x13)
add x10, x10, x14
addi x11, x11, 1
blt x11, x12, edge_1
li x30, 0
li x31, 0
li x29, 0
li x19, 4865
# check edge[0] = 113
lbu x21, 0(x19)
li x22, 113
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
# check edge[1] = 22
lbu x21, 1(x19)
li x22, 22
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
mv x29, x30
ok_3:
# check edge[2] = 65
lbu x21, 2(x19)
li x22, 65
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
# check edge[3] = 122
lbu x21, 3(x19)
li x22, 122
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
# check edge[4] = 116
lbu x21, 4(x19)
li x22, 116
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
mv x29, x30
ok_6:
# check edge[5] = 159
lbu x21, 5(x19)
li x22, 159
addi x30, x30, 1
beq x21, x22, ok_7
addi x31, x31, 1
mv x29, x30
ok_7:
# check edge[6] = 62
lbu x21, 6(x19)
li x22, 62
addi x30, x30, 1
beq x21, x22, ok_8
addi x31, x31, 1
mv x29, x30
ok_8:
# check edge[7] = 96
lbu x21, 7(x19)
li x22, 96
addi x30, x30, 1
beq x21, x22, ok_9
addi x31, x31, 1
mv x29, x30
ok_9:
# check edge[8] = 12
lbu x21, 8(x19)
li x22, 12
addi x30, x30, 1
beq x21, x22, ok_10
addi x31, x31, 1
mv x29, x30
ok_10:
# check edge[9] = 26
lbu x21, 9(x19)
li x22, 26
addi x30, x30, 1
beq x21, x22, ok_11
addi x31, x31, 1
mv x29, x30
ok_11:
# check edge[10] = 118
lbu x21, 10(x19)
li x22, 118
addi x30, x30, 1
beq x21, x22, ok_12
addi x31, x31, 1
mv x29, x30
ok_12:
# check edge[11] = 75
lbu x21, 11(x19)
li x22, 75
addi x30, x30, 1
beq x21, x22, ok_13
addi x31, x31, 1
mv x29, x30
ok_13:
# check edge[12] = 64
lbu x21, 12(x19)
li x22, 64
addi x30, x30, 1
beq x21, x22, ok_14
addi x31, x31, 1
mv x29, x30
ok_14:
# check edge[13] = 80
lbu x21, 13(x19)
li x22, 80
addi x30, x30, 1
beq x21, x22, ok_15
addi x31, x31, 1
mv x29, x30
ok_15:
# check edge[14] = 33
lbu x21, 14(x19)
li x22, 33
addi x30, x30, 1
beq x21, x22, ok_16
addi x31, x31, 1
mv x29, x30
ok_16:
# check edge[15] = 63
lbu x21, 15(x19)
li x22, 63
addi x30, x30, 1
beq x21, x22, ok_17
addi x31, x31, 1
mv x29, x30
ok_17:
# check edge total = 1226
li x22, 1226
addi x30, x30, 1
beq x10, x22, ok_18
addi x31, x31, 1
mv x29, x30
ok_18:
