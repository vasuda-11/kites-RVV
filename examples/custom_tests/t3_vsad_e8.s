# vsad, e8: x[rd] = sum of |a-b| over the first vl elements (unsigned, 64-bit result)
# a = { 0, 255, 10, 200, 100, 50, 0, 128, 1, 2, 3, 4, 5, 6, 7, 8 }
# b = { 255, 0, 10, 50, 200, 50, 1, 127, 8, 7, 6, 5, 4, 3, 2, 1 }
# EXPECT x12 = 794   (vl = 16, all lanes)
# EXPECT x13 = 760   (vl = 5: 255 + 255 + 0 + 150 + 100)
# EXPECT x14 = 0     (vl = 0: nothing to add)
.text
li x6, 0x1000
li x20, 0
sb x20, 0(x6)
li x20, 255
sb x20, 1(x6)
li x20, 10
sb x20, 2(x6)
li x20, 200
sb x20, 3(x6)
li x20, 100
sb x20, 4(x6)
li x20, 50
sb x20, 5(x6)
li x20, 0
sb x20, 6(x6)
li x20, 128
sb x20, 7(x6)
li x20, 1
sb x20, 8(x6)
li x20, 2
sb x20, 9(x6)
li x20, 3
sb x20, 10(x6)
li x20, 4
sb x20, 11(x6)
li x20, 5
sb x20, 12(x6)
li x20, 6
sb x20, 13(x6)
li x20, 7
sb x20, 14(x6)
li x20, 8
sb x20, 15(x6)
li x7, 0x1100
li x20, 255
sb x20, 0(x7)
li x20, 0
sb x20, 1(x7)
li x20, 10
sb x20, 2(x7)
li x20, 50
sb x20, 3(x7)
li x20, 200
sb x20, 4(x7)
li x20, 50
sb x20, 5(x7)
li x20, 1
sb x20, 6(x7)
li x20, 127
sb x20, 7(x7)
li x20, 8
sb x20, 8(x7)
li x20, 7
sb x20, 9(x7)
li x20, 6
sb x20, 10(x7)
li x20, 5
sb x20, 11(x7)
li x20, 4
sb x20, 12(x7)
li x20, 3
sb x20, 13(x7)
li x20, 2
sb x20, 14(x7)
li x20, 1
sb x20, 15(x7)
li x5, 16
vsetvli x11, x5, e8, m1
vle8.v v1, (x6)
vle8.v v2, (x7)
vsad x12, v1, v2
li x5, 5
vsetvli x11, x5, e8, m1
vsad x13, v1, v2
li x5, 0
vsetvli x11, x5, e8, m1
vsad x14, v1, v2
