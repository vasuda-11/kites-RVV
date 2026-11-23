# Application 3: block matching (motion estimation) with sum of absolute differences [vector]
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
li x5, 16
vsetvli x6, x5, e8, m1
li x19, 4352
vle8.v v1, (x19)
li x19, 4096
vle8.v v2, (x19)
vsad x10, v2, v1
li x19, 4097
vle8.v v2, (x19)
vsad x11, v2, v1
li x19, 4098
vle8.v v2, (x19)
vsad x12, v2, v1
li x19, 4099
vle8.v v2, (x19)
vsad x13, v2, v1
mv x14, x0
mv x15, x10
bge x11, x15, skip_1
mv x15, x11
li x14, 1
skip_1:
bge x12, x15, skip_2
mv x15, x12
li x14, 2
skip_2:
bge x13, x15, skip_3
mv x15, x13
li x14, 3
skip_3:
