# vsad -- sum of absolute differences of 8 pixels, result in a scalar register  [sca]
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
li x23, 4096
li x24, 4352
li x10, 0
li x11, 0
li x12, 8
l_1:
slli x13, x11, 1
add x14, x23, x13
lhu x15, 0(x14)
add x14, x24, x13
lhu x16, 0(x14)
sub x15, x15, x16
srai x16, x15, 63
xor x15, x15, x16
sub x15, x15, x16
add x10, x10, x15
addi x11, x11, 1
blt x11, x12, l_1
li x30, 0
li x31, 0
li x29, 0
# check sad = 588
li x22, 588
addi x30, x30, 1
beq x10, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
