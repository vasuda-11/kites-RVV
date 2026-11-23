# RVV integer-arithmetic test for the RVSS (single-cycle) processor.
# Run:  ./build/kites-cli examples/vector_arith_rvss_test.s --vm rvss --mem-dump 0x1200 2
#
# v1 = { 5, -3, 100, 7 }      v2 = { 2, 9, -50, 7 }       (e32, vl = 4)
.text
li x6, 0x1000
li x7, 0x1100
li t0, 5
sw t0, 0(x6)
li t0, -3
sw t0, 4(x6)
li t0, 100
sw t0, 8(x6)
li t0, 7
sw t0, 12(x6)
li t0, 2
sw t0, 0(x7)
li t0, 9
sw t0, 4(x7)
li t0, -50
sw t0, 8(x7)
li t0, 7
sw t0, 12(x7)

li x5, 4
vsetvli x11, x5, e32, m1        # x11 = 4
vle32.v v1, (x6)
vle32.v v2, (x7)

vadd.vv  v20, v1, v2            # { 7, 6, 50, 14 }
vsub.vv  v21, v1, v2            # { 3, -12, 150, 0 }   (vs2 - vs1)
vmin.vv  v3, v1, v2             # { 2, -3, -50, 7 }    signed
vmaxu.vv v4, v1, v2             # { 5, 0xFFFFFFFD, 0xFFFFFFCE, 7 }   unsigned
vmax.vv  v5, v1, v2             # { 5, 9, 100, 7 }     signed

li x12, 10
vrsub.vx v6, v1, x12            # 10 - v1  = { 5, 13, -90, 3 }
vsrl.vi  v7, v1, 1              # logical >> 1 = { 2, 0x7FFFFFFE, 50, 3 }
li x13, 3
vmul.vx  v8, v1, x13            # v1 * 3   = { 15, -9, 300, 21 }
vmv.v.i  v9, 1                  # v9 = { 1, 1, 1, 1 }
vmacc.vx v9, x13, v1            # v9 = 3*v1 + v9 = { 16, -8, 301, 22 }
vmv.v.i  v10, -3                # v10 = { -3, -3, -3, -3 }

vmv.x.s  x14, v1                # x14 = 5
vmv.x.s  x15, v10               # x15 = -3 (sign-extended)

vwredsumu.vs v11, v1, v2        # v11[0] (64-bit) = v2[0..1] (as 64-bit) + sum(zext(v1))
                                #                 = 0x9_00000002 + 0x1_0000006D = 0xA_0000006F

li x8, 0x1200
vse32.v v9, (x8)                # memory @0x1200 = 16, -8, 301, 22
