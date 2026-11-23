# vsad, e32: the sum needs more than 32 bits, so it goes to a 64-bit scalar register
# a = { 4294967295, 4294967295, 4294967295, 4294967295 }
# b = { 0, 0, 0, 1 }
# EXPECT x12 = 17179869179   (= 4 * 4294967295 - 1)
.text
li x6, 0x1000
li x20, 4294967295
sw x20, 0(x6)
li x20, 4294967295
sw x20, 4(x6)
li x20, 4294967295
sw x20, 8(x6)
li x20, 4294967295
sw x20, 12(x6)
li x7, 0x1100
li x20, 0
sw x20, 0(x7)
li x20, 0
sw x20, 4(x7)
li x20, 0
sw x20, 8(x7)
li x20, 1
sw x20, 12(x7)
li x5, 4
vsetvli x11, x5, e32, m1
vle32.v v1, (x6)
vle32.v v2, (x7)
vsad x12, v1, v2
