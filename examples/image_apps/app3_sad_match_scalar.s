# Application 3: block matching (motion estimation) with sum of absolute differences [scalar]
# Template T (16 pixels) at 0x1100; search strip S (19 pixels) at 0x1000.
# SAD_k = sum |S[k+i]-T[i]| for k = 0..3 -> x10..x13; x14 = best offset k, x15 = its SAD
# Expected SADs=[987, 701, 32, 704] best offset=2 best SAD=32
.text
li x19, 4096
li x20, 145
sb x20, 0(x19)
li x20, 197
sb x20, 1(x19)
li x20, 123
sb x20, 2(x19)
li x20, 129
sb x20, 3(x19)
li x20, 133
sb x20, 4(x19)
li x20, 192
sb x20, 5(x19)
li x20, 165
sb x20, 6(x19)
li x20, 190
sb x20, 7(x19)
li x20, 160
sb x20, 8(x19)
li x20, 57
sb x20, 9(x19)
li x20, 65
sb x20, 10(x19)
li x20, 110
sb x20, 11(x19)
li x20, 163
sb x20, 12(x19)
li x20, 55
sb x20, 13(x19)
li x20, 53
sb x20, 14(x19)
li x20, 116
sb x20, 15(x19)
li x20, 185
sb x20, 16(x19)
li x20, 152
sb x20, 17(x19)
li x20, 85
sb x20, 18(x19)
li x19, 4352
li x20, 120
sb x20, 0(x19)
li x20, 127
sb x20, 1(x19)
li x20, 129
sb x20, 2(x19)
li x20, 192
sb x20, 3(x19)
li x20, 167
sb x20, 4(x19)
li x20, 188
sb x20, 5(x19)
li x20, 156
sb x20, 6(x19)
li x20, 57
sb x20, 7(x19)
li x20, 63
sb x20, 8(x19)
li x20, 109
sb x20, 9(x19)
li x20, 161
sb x20, 10(x19)
li x20, 56
sb x20, 11(x19)
li x20, 55
sb x20, 12(x19)
li x20, 119
sb x20, 13(x19)
li x20, 187
sb x20, 14(x19)
li x20, 154
sb x20, 15(x19)
li x23, 4096
li x24, 4352
li x9, 16
li x10, 0
li x8, 0
sad_1:
add x5, x23, x8
lbu x6, 0(x5)
add x5, x24, x8
lbu x7, 0(x5)
sub x6, x6, x7
srai x7, x6, 63
xor x6, x6, x7
sub x6, x6, x7
add x10, x10, x6
addi x8, x8, 1
blt x8, x9, sad_1
li x11, 0
li x8, 0
sad_2:
add x5, x23, x8
lbu x6, 1(x5)
add x5, x24, x8
lbu x7, 0(x5)
sub x6, x6, x7
srai x7, x6, 63
xor x6, x6, x7
sub x6, x6, x7
add x11, x11, x6
addi x8, x8, 1
blt x8, x9, sad_2
li x12, 0
li x8, 0
sad_3:
add x5, x23, x8
lbu x6, 2(x5)
add x5, x24, x8
lbu x7, 0(x5)
sub x6, x6, x7
srai x7, x6, 63
xor x6, x6, x7
sub x6, x6, x7
add x12, x12, x6
addi x8, x8, 1
blt x8, x9, sad_3
li x13, 0
li x8, 0
sad_4:
add x5, x23, x8
lbu x6, 3(x5)
add x5, x24, x8
lbu x7, 0(x5)
sub x6, x6, x7
srai x7, x6, 63
xor x6, x6, x7
sub x6, x6, x7
add x13, x13, x6
addi x8, x8, 1
blt x8, x9, sad_4
mv x14, x0
mv x15, x10
bge x11, x15, skip_5
mv x15, x11
li x14, 1
skip_5:
bge x12, x15, skip_6
mv x15, x12
li x14, 2
skip_6:
bge x13, x15, skip_7
mv x15, x13
li x14, 3
skip_7:
li x30, 0
li x31, 0
li x29, 0
# check SAD offset 0 = 987
li x22, 987
addi x30, x30, 1
beq x10, x22, ok_8
addi x31, x31, 1
mv x29, x30
ok_8:
# check SAD offset 1 = 701
li x22, 701
addi x30, x30, 1
beq x11, x22, ok_9
addi x31, x31, 1
mv x29, x30
ok_9:
# check SAD offset 2 = 32
li x22, 32
addi x30, x30, 1
beq x12, x22, ok_10
addi x31, x31, 1
mv x29, x30
ok_10:
# check SAD offset 3 = 704
li x22, 704
addi x30, x30, 1
beq x13, x22, ok_11
addi x31, x31, 1
mv x29, x30
ok_11:
# check best offset = 2
li x22, 2
addi x30, x30, 1
beq x14, x22, ok_12
addi x31, x31, 1
mv x29, x30
ok_12:
# check best SAD = 32
li x22, 32
addi x30, x30, 1
beq x15, x22, ok_13
addi x31, x31, 1
mv x29, x30
ok_13:
