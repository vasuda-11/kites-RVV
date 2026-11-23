# vabd, e8, vl = 8 (unsigned |a-b|; lanes 8..15 stay 0)
# a = { 0, 255, 10, 200, 100, 50, 0, 128 }
# b = { 255, 0, 10, 50, 200, 50, 1, 127 }
# EXPECT v3 = { 255, 255, 0, 150, 100, 0, 1, 1 }   (Decimal/Float view, unsigned)
#   0 vs 255 -> 255, 255 vs 0 -> 255, equal -> 0, 200 vs 50 -> 150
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
li x5, 8
vsetvli x11, x5, e8, m1
vle8.v v1, (x6)
vle8.v v2, (x7)
vabd v3, v1, v2
