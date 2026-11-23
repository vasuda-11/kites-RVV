# vabd -- element-wise absolute difference |a-b| of 8 pixels (16-bit lanes)  [sca]
# Inputs: A at 0x1000, B at 0x1100
# Expected: out at 0x1400 = [78, 2, 57, 159, 15, 88, 42, 147]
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
li x25, 5120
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
add x14, x25, x13
sh x15, 0(x14)
addi x11, x11, 1
blt x11, x12, l_1
li x30, 0
li x31, 0
li x29, 0
li x19, 5120
# check abd[0] = 78
lhu x21, 0(x19)
li x22, 78
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
# check abd[1] = 2
lhu x21, 2(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
mv x29, x30
ok_3:
# check abd[2] = 57
lhu x21, 4(x19)
li x22, 57
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
# check abd[3] = 159
lhu x21, 6(x19)
li x22, 159
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
# check abd[4] = 15
lhu x21, 8(x19)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
mv x29, x30
ok_6:
# check abd[5] = 88
lhu x21, 10(x19)
li x22, 88
addi x30, x30, 1
beq x21, x22, ok_7
addi x31, x31, 1
mv x29, x30
ok_7:
# check abd[6] = 42
lhu x21, 12(x19)
li x22, 42
addi x30, x30, 1
beq x21, x22, ok_8
addi x31, x31, 1
mv x29, x30
ok_8:
# check abd[7] = 147
lhu x21, 14(x19)
li x22, 147
addi x30, x30, 1
beq x21, x22, ok_9
addi x31, x31, 1
mv x29, x30
ok_9:
