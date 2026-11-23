
.text

# Input arrays
li x6, 0x1000
li x7, 0x1100

# A = {10, 20, 30, 40}
li t0, 10
sb t0, 0(x6)
li t0, 20
sb t0, 1(x6)
li t0, 30
sb t0, 2(x6)
li t0, 40
sb t0, 3(x6)

# B = {3, 5, 7, 9}
li t0, 3
sb t0, 0(x7)
li t0, 5
sb t0, 1(x7)
li t0, 7
sb t0, 2(x7)
li t0, 9
sb t0, 3(x7)

# Configure vector length
li x5, 4
vsetvli x11, x5, e8, m1

# Load input vectors
vle8.v v1, (x6)
vle8.v v2, (x7)

# Absolute difference using standard RVV
vmaxu.vv v4, v1, v2
vmin.vv v5, v1, v2
vsub.vv v6, v4, v5

# Store output
li x8, 0x1200
vse8.v v6, (x8)
