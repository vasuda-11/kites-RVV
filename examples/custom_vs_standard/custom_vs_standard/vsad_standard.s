# vsad -- sum of absolute differences of 8 pixels, result in a scalar register  [std]
# Inputs: A at 0x1000, B at 0x1100
# Expected: x10 = 588
.text
li x19, 4096
li x20, 206
sh x20, 0(x19)
li x20, 194
sh x20, 2(x19)
li x20, 102
sh x20, 4(x19)
li x20, 91
sh x20, 6(x19)
li x20, 117
sh x20, 8(x19)
li x20, 127
sh x20, 10(x19)
li x20, 68
sh x20, 12(x19)
li x20, 44
sh x20, 14(x19)
li x19, 4352
li x20, 128
sh x20, 0(x19)
li x20, 196
sh x20, 2(x19)
li x20, 45
sh x20, 4(x19)
li x20, 250
sh x20, 6(x19)
li x20, 102
sh x20, 8(x19)
li x20, 215
sh x20, 10(x19)
li x20, 110
sh x20, 12(x19)
li x20, 191
sh x20, 14(x19)
li x5, 8
vsetvli x6, x5, e16, m1
li x19, 4096
vle16.v v1, (x19)
li x19, 4352
vle16.v v2, (x19)
#compute
vsub.vv v3, v1, v2
vrsub.vx v4, v3, x0
vmax.vv v5, v3, v4
vmv.v.i v6, 0
vwredsumu.vs v7, v5, v6
li x5, 1
vsetvli x6, x5, e32, m1
vmv.x.s x10, v7
li x30, 0
li x31, 0
li x29, 0
# check sad = 588
li x22, 588
addi x30, x30, 1
beq x10, x22, ok_1
addi x31, x31, 1
mv x29, x30
ok_1:
