# vrgb2y, e8: Y = (77R + 150G + 29B) >> 8 ; R = v1, G = v2, B = v3 (planar, 3 consecutive registers)
# pixels: red=(255,0,0), green=(0,255,0), blue=(0,0,255), white=(255,255,255), black=(0,0,0), gray128=(128,128,128), yellow=(255,255,0), cyan=(0,255,255)
# EXPECT v4 = { 76, 149, 28, 255, 0, 128, 226, 178 }   (unsigned view)
#   white -> 255, black -> 0, gray 128 -> 128 (the weights add up to 256)
.text
li x6, 0x1000
li x20, 255
sb x20, 0(x6)
li x20, 0
sb x20, 1(x6)
li x20, 0
sb x20, 2(x6)
li x20, 255
sb x20, 3(x6)
li x20, 0
sb x20, 4(x6)
li x20, 128
sb x20, 5(x6)
li x20, 255
sb x20, 6(x6)
li x20, 0
sb x20, 7(x6)
li x7, 0x1100
li x20, 0
sb x20, 0(x7)
li x20, 255
sb x20, 1(x7)
li x20, 0
sb x20, 2(x7)
li x20, 255
sb x20, 3(x7)
li x20, 0
sb x20, 4(x7)
li x20, 128
sb x20, 5(x7)
li x20, 255
sb x20, 6(x7)
li x20, 255
sb x20, 7(x7)
li x8, 0x1200
li x20, 0
sb x20, 0(x8)
li x20, 0
sb x20, 1(x8)
li x20, 255
sb x20, 2(x8)
li x20, 255
sb x20, 3(x8)
li x20, 0
sb x20, 4(x8)
li x20, 128
sb x20, 5(x8)
li x20, 0
sb x20, 6(x8)
li x20, 255
sb x20, 7(x8)
li x5, 8
vsetvli x11, x5, e8, m1
vle8.v v1, (x6)
vle8.v v2, (x7)
vle8.v v3, (x8)
vrgb2y v4, v1
