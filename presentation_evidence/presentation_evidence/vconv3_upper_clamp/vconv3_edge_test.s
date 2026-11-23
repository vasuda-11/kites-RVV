.text

li x5, 4
vsetvli x11, x5, e8, m1

li x6, 0x1000

# Input vector = {100, 100, 100, 100}
li x20, 100
sb x20, 0(x6)
sb x20, 1(x6)
sb x20, 2(x6)
sb x20, 3(x6)

vle8.v v1, (x6)

# c0 = 10, c1 = 10, c2 = 10, shift = 0
li x13, 0x000a0a0a

vconv3 v2, v1, x13
