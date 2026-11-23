# vgradmag -- gradient magnitude |gx|+|gy| (signed 16-bit inputs)  [cus]
# Inputs: gx at 0x1000, gy at 0x1100
# Expected: out at 0x1400 = [588, 1016, 1111, 1455, 1397, 857, 869, 607]
.text
li x19, 4096
li x20, -458
sh x20, 0(x19)
li x20, 564
sh x20, 2(x19)
li x20, -571
sh x20, 4(x19)
li x20, 630
sh x20, 6(x19)
li x20, 721
sh x20, 8(x19)
li x20, 4
sh x20, 10(x19)
li x20, 319
sh x20, 12(x19)
li x20, -537
sh x20, 14(x19)
li x19, 4352
li x20, 130
sh x20, 0(x19)
li x20, 452
sh x20, 2(x19)
li x20, -540
sh x20, 4(x19)
li x20, -825
sh x20, 6(x19)
li x20, -676
sh x20, 8(x19)
li x20, -853
sh x20, 10(x19)
li x20, -550
sh x20, 12(x19)
li x20, 70
sh x20, 14(x19)
li x5, 8
vsetvli x6, x5, e16, m1
li x19, 4096
vle16.v v1, (x19)
li x19, 4352
vle16.v v2, (x19)
#compute
vgradmag v6, v1, v2
li x19, 5120
vse16.v v6, (x19)
