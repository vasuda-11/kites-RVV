# vabd, e32, vl = 4 (full 32-bit unsigned range, no overflow)
# a = { 4294967295, 0, 5, 100 }
# b = { 0, 4294967295, 9, 100 }
# EXPECT v3 = { 4294967295, 4294967295, 4, 0 }   (unsigned view)
.text
li x6, 0x1000
li x20, 4294967295
sw x20, 0(x6)
li x20, 0
sw x20, 4(x6)
li x20, 5
sw x20, 8(x6)
li x20, 100
sw x20, 12(x6)
li x7, 0x1100
li x20, 0
sw x20, 0(x7)
li x20, 4294967295
sw x20, 4(x7)
li x20, 9
sw x20, 8(x7)
li x20, 100
sw x20, 12(x7)
li x5, 4
vsetvli x11, x5, e32, m1
vle32.v v1, (x6)
vle32.v v2, (x7)
vabd v3, v1, v2
