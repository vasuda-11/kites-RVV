# vconv3, e8: y[i] = c0*x[i-1] + c1*x[i] + c2*x[i+1], zero padding, then >> shift, clamped to 0..255
# coefficients are packed in rs1: c0 = bits 7:0, c1 = 15:8, c2 = 23:16 (signed 8-bit), shift = 28:24
# x = { 10, 20, 30, 40, 50, 60, 70, 80 } in v1
# EXPECT v4 = { 10, 20, 30, 40, 50, 60, 70, 57 }   smooth 1,2,1 >>2  (x13 = 0x2010201)
# EXPECT v5 = { 10, 20, 30, 40, 50, 60, 70, 80 }   identity 0,1,0 >>0  (x14 = 0x100)
# EXPECT v6 = { 20, 20, 20, 20, 20, 20, 20, 0 }   edge -1,0,1 >>0 (negatives clamp to 0)  (x15 = 0x100ff)
# EXPECT v7 = { 60, 120, 180, 240, 255, 255, 255, 255 }   sum 2,2,2 >>0 (large sums clamp at 255)  (x16 = 0x20202)
# EXPECT v8 = { 10, 20, 30, 27 }   smooth 1,2,1 >>2, vl = 4 (zero padding at the block end)  (x17 = 0x2010201)
.text
li x6, 0x1000
li x20, 10
sb x20, 0(x6)
li x20, 20
sb x20, 1(x6)
li x20, 30
sb x20, 2(x6)
li x20, 40
sb x20, 3(x6)
li x20, 50
sb x20, 4(x6)
li x20, 60
sb x20, 5(x6)
li x20, 70
sb x20, 6(x6)
li x20, 80
sb x20, 7(x6)
li x5, 8
vsetvli x11, x5, e8, m1
vle8.v v1, (x6)
li x5, 8
vsetvli x11, x5, e8, m1
li x13, 0x2010201
vconv3 v4, v1, x13
li x5, 8
vsetvli x11, x5, e8, m1
li x14, 0x100
vconv3 v5, v1, x14
li x5, 8
vsetvli x11, x5, e8, m1
li x15, 0x100ff
vconv3 v6, v1, x15
li x5, 8
vsetvli x11, x5, e8, m1
li x16, 0x20202
vconv3 v7, v1, x16
li x5, 4
vsetvli x11, x5, e8, m1
li x17, 0x2010201
vconv3 v8, v1, x17
