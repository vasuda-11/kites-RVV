.text

# Same RGB input as the scalar benchmark
# Expected grayscale = {76, 149, 28, 255}

li x6, 0x1000
li x7, 0x1100
li x8, 0x1200
li x9, 0x1300

# Initialize R = {255, 0, 0, 255}
li x20, 255
sb x20, 0(x6)
li x20, 0
sb x20, 1(x6)
sb x20, 2(x6)
li x20, 255
sb x20, 3(x6)

# Initialize G = {0, 255, 0, 255}
li x20, 0
sb x20, 0(x7)
li x20, 255
sb x20, 1(x7)
li x20, 0
sb x20, 2(x7)
li x20, 255
sb x20, 3(x7)

# Initialize B = {0, 0, 255, 255}
li x20, 0
sb x20, 0(x8)
sb x20, 1(x8)
li x20, 255
sb x20, 2(x8)
li x20, 255
sb x20, 3(x8)

# Configure four 8-bit vector lanes
li x5, 4
vsetvli x11, x5, e8, m1

# Load planar RGB channels
vle8.v v1, (x6)
vle8.v v2, (x7)
vle8.v v3, (x8)

# Convert RGB to grayscale
vrgb2y v4, v1

# Store grayscale output
vse8.v v4, (x9)
