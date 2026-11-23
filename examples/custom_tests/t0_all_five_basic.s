# Custom image-processing instructions on the RVSS processor (see docs/CUSTOM_VECTOR_INSTRUCTIONS.md)
# Run:  ./build/kites-cli examples/image_vector_rvss_test.s --vm rvss
#
# a = { 4, 8, 12, 16 }   b = { 1, 20, 12, 100 }   (e8, vl = 4)
.text
li x6, 0x1000
li x7, 0x1100
li x20, 4
sb x20, 0(x6)
li x20, 8
sb x20, 1(x6)
li x20, 12
sb x20, 2(x6)
li x20, 16
sb x20, 3(x6)
li x20, 1
sb x20, 0(x7)
li x20, 20
sb x20, 1(x7)
li x20, 12
sb x20, 2(x7)
li x20, 100
sb x20, 3(x7)

li x5, 4
vsetvli x11, x5, e8, m1
vle8.v v1, (x6)
vle8.v v2, (x7)

vabd v3, v1, v2             # v3 = { 3, 12, 0, 84 }
vsad x12, v1, v2            # x12 = 3 + 12 + 0 + 84 = 99

li x13, 0x02010201          # c0 = 1, c1 = 2, c2 = 1, shift = 2
vconv3 v4, v1, x13          # v4 = { 4, 8, 12, 11 }   (zero padding at both ends)

vmv.v.i v5, -1              # R = 0xFF
vmv.v.i v6, -1              # G = 0xFF
vmv.v.i v7, -1              # B = 0xFF
vrgb2y v8, v5               # R = v5, G = v6, B = v7  ->  v8 = { 255, 255, 255, 255 }

vmv.v.i v14, 15
vmv.v.i v15, -16
vgradmag v9, v14, v15       # |15| + |-16| = 31 in every lane
