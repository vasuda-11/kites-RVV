# vgradmag -- gradient magnitude |gx|+|gy| (signed 16-bit inputs)  [init only]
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
