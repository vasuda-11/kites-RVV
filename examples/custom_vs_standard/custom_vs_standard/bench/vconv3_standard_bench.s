# vconv3 -- 3-tap smoothing (3,5,2)>>3, zero padded, 8 pixels  [std]
# Inputs: X at 0x1102..0x1111 (zero pad halfwords at 0x1100 and 0x1112)
# Expected: out at 0x1400 = [647, 894, 603, 452, 739, 793, 589, 297]
.text
li x19, 4354
li x20, 700
sh x20, 0(x19)
li x20, 839
sh x20, 2(x19)
li x20, 429
sh x20, 4(x19)
li x20, 83
sh x20, 6(x19)
li x20, 959
sh x20, 8(x19)
li x20, 435
sh x20, 10(x19)
li x20, 647
sh x20, 12(x19)
li x20, 88
sh x20, 14(x19)
li x5, 8
vsetvli x6, x5, e16, m1
li x19, 4352
vle16.v v1, (x19)
li x19, 4354
vle16.v v2, (x19)
li x19, 4356
vle16.v v3, (x19)
#compute
li x7, 3
vmul.vx v4, v1, x7
li x7, 5
vmul.vx v5, v2, x7
li x7, 2
vmul.vx v6, v3, x7
vadd.vv v4, v4, v5
vadd.vv v4, v4, v6
vsrl.vi v4, v4, 3
li x19, 5120
vse16.v v4, (x19)
