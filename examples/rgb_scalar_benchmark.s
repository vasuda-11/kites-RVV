.text

# RGB input arrays
# R = {255, 0, 0, 255}
# G = {0, 255, 0, 255}
# B = {0, 0, 255, 255}
# Expected grayscale = {76, 149, 28, 255}

li x6, 0x1000
li x7, 0x1100
li x8, 0x1200
li x9, 0x1300

# Initialize R
li x20, 255
sb x20, 0(x6)
li x20, 0
sb x20, 1(x6)
sb x20, 2(x6)
li x20, 255
sb x20, 3(x6)

# Initialize G
li x20, 0
sb x20, 0(x7)
li x20, 255
sb x20, 1(x7)
li x20, 0
sb x20, 2(x7)
li x20, 255
sb x20, 3(x7)

# Initialize B
li x20, 0
sb x20, 0(x8)
sb x20, 1(x8)
li x20, 255
sb x20, 2(x8)
li x20, 255
sb x20, 3(x8)

# Pixel 0
lbu x10, 0(x6)
lbu x11, 0(x7)
lbu x12, 0(x8)
li x13, 77
mul x14, x10, x13
li x13, 150
mul x15, x11, x13
add x14, x14, x15
li x13, 29
mul x16, x12, x13
add x14, x14, x16
srli x14, x14, 8
sb x14, 0(x9)

# Pixel 1
lbu x10, 1(x6)
lbu x11, 1(x7)
lbu x12, 1(x8)
li x13, 77
mul x14, x10, x13
li x13, 150
mul x15, x11, x13
add x14, x14, x15
li x13, 29
mul x16, x12, x13
add x14, x14, x16
srli x14, x14, 8
sb x14, 1(x9)

# Pixel 2
lbu x10, 2(x6)
lbu x11, 2(x7)
lbu x12, 2(x8)
li x13, 77
mul x14, x10, x13
li x13, 150
mul x15, x11, x13
add x14, x14, x15
li x13, 29
mul x16, x12, x13
add x14, x14, x16
srli x14, x14, 8
sb x14, 2(x9)

# Pixel 3
lbu x10, 3(x6)
lbu x11, 3(x7)
lbu x12, 3(x8)
li x13, 77
mul x14, x10, x13
li x13, 150
mul x15, x11, x13
add x14, x14, x15
li x13, 29
mul x16, x12, x13
add x14, x14, x16
srli x14, x14, 8
sb x14, 3(x9)
