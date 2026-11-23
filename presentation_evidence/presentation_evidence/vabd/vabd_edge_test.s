
.text

# Configure e8, m1, VL = 4
li x5, 4
vsetvli x11, x5, e8, m1

# Input A = {0, 255, 100, 50}
li x6, 0x1000
li x20, 0
sb x20, 0(x6)
li x20, 255
sb x20, 1(x6)
li x20, 100
sb x20, 2(x6)
li x20, 50
sb x20, 3(x6)

# Input B = {0, 0, 200, 50}
li x7, 0x1100
li x20, 0
sb x20, 0(x7)
sb x20, 1(x7)
li x20, 200
sb x20, 2(x7)
li x20, 50
sb x20, 3(x7)

# Load vectors
vle8.v v1, (x6)
vle8.v v2, (x7)

# Absolute difference
vabd v3, v1, v2

# Reverse operands to check symmetry
vabd v4, v2, v1
