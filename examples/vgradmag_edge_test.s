
.text

# Configure e8, m1, VL = 4
li x5, 4
vsetvli x11, x5, e8, m1

# gx = {-128, -10, 0, 127}
li x6, 0x1000

li x20, 0x80
sb x20, 0(x6)

li x20, 0xf6
sb x20, 1(x6)

li x20, 0
sb x20, 2(x6)

li x20, 0x7f
sb x20, 3(x6)

# gy = {-128, 20, 0, -128}
li x7, 0x1100

li x20, 0x80
sb x20, 0(x7)

li x20, 20
sb x20, 1(x7)

li x20, 0
sb x20, 2(x7)

li x20, 0x80
sb x20, 3(x7)

# Load input vectors
vle8.v v1, (x6)
vle8.v v2, (x7)

# Calculate gradient magnitude
vgradmag v3, v1, v2
