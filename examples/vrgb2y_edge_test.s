
.text

# Configure e8, m1, VL = 4
li x5, 4
vsetvli x11, x5, e8, m1

# Red channel: {255, 0, 0, 255}
li x6, 0x1000
li x20, 255
sb x20, 0(x6)
li x20, 0
sb x20, 1(x6)
sb x20, 2(x6)
li x20, 255
sb x20, 3(x6)

# Green channel: {0, 255, 0, 255}
li x7, 0x1100
li x20, 0
sb x20, 0(x7)
li x20, 255
sb x20, 1(x7)
li x20, 0
sb x20, 2(x7)
li x20, 255
sb x20, 3(x7)

# Blue channel: {0, 0, 255, 255}
li x8, 0x1200
li x20, 0
sb x20, 0(x8)
sb x20, 1(x8)
li x20, 255
sb x20, 2(x8)
sb x20, 3(x8)

# Load planar RGB vectors
vle8.v v1, (x6)
vle8.v v2, (x7)
vle8.v v3, (x8)

# Convert RGB to grayscale
vrgb2y v8, v1
