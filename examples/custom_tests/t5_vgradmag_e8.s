# vgradmag, e8: |gx| + |gy| on SIGNED inputs, UNSIGNED result saturated at 255
# gx = { 0, 100, 127, -128, -128, 50, -1, 10 }
# gy = { 0, 100, -128, -128, 0, -60, -1, -20 }
# EXPECT v3 = { 0, 200, 255, 255, 128, 110, 2, 30 }   (unsigned view)
#   127 and -128 -> 255 (exactly fits), -128 and -128 -> 256 saturates to 255, 100 and 100 -> 200
.text
li x6, 0x1000
li x20, 0
sb x20, 0(x6)
li x20, 100
sb x20, 1(x6)
li x20, 127
sb x20, 2(x6)
li x20, 128
sb x20, 3(x6)
li x20, 128
sb x20, 4(x6)
li x20, 50
sb x20, 5(x6)
li x20, 255
sb x20, 6(x6)
li x20, 10
sb x20, 7(x6)
li x7, 0x1100
li x20, 0
sb x20, 0(x7)
li x20, 100
sb x20, 1(x7)
li x20, 128
sb x20, 2(x7)
li x20, 128
sb x20, 3(x7)
li x20, 0
sb x20, 4(x7)
li x20, 196
sb x20, 5(x7)
li x20, 255
sb x20, 6(x7)
li x20, 236
sb x20, 7(x7)
li x5, 8
vsetvli x11, x5, e8, m1
vle8.v v1, (x6)
vle8.v v2, (x7)
vgradmag v3, v1, v2
