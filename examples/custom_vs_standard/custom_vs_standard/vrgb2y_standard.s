# vrgb2y -- RGB -> grayscale (77R+150G+29B)>>8 for 8 pixels  [std]
# Inputs: R 0x1000, G 0x1100, B 0x1200
# Expected: out at 0x1400 = [221, 131, 170, 94, 134, 56, 160, 81]
.text
li x19, 4096
li x20, 198
sh x20, 0(x19)
li x20, 108
sh x20, 2(x19)
li x20, 77
sh x20, 4(x19)
li x20, 236
sh x20, 6(x19)
li x20, 91
sh x20, 8(x19)
li x20, 173
sh x20, 10(x19)
li x20, 42
sh x20, 12(x19)
li x20, 44
sh x20, 14(x19)
li x19, 4352
li x20, 240
sh x20, 0(x19)
li x20, 161
sh x20, 2(x19)
li x20, 206
sh x20, 4(x19)
li x20, 21
sh x20, 6(x19)
li x20, 137
sh x20, 8(x19)
li x20, 3
sh x20, 10(x19)
li x20, 217
sh x20, 12(x19)
li x20, 104
sh x20, 14(x19)
li x19, 4608
li x20, 185
sh x20, 0(x19)
li x20, 41
sh x20, 2(x19)
li x20, 236
sh x20, 4(x19)
li x20, 101
sh x20, 6(x19)
li x20, 236
sh x20, 8(x19)
li x20, 26
sh x20, 10(x19)
li x20, 183
sh x20, 12(x19)
li x20, 66
sh x20, 14(x19)
li x5, 8
vsetvli x6, x5, e16, m1
li x19, 4096
vle16.v v2, (x19)
li x19, 4352
vle16.v v3, (x19)
li x19, 4608
vle16.v v4, (x19)
#compute
li x7, 77
vmul.vx v6, v2, x7
li x7, 150
vmul.vx v7, v3, x7
li x7, 29
vmul.vx v8, v4, x7
vadd.vv v6, v6, v7
vadd.vv v6, v6, v8
vsrl.vi v6, v6, 8
li x19, 5120
vse16.v v6, (x19)
li x30, 0
li x31, 0
li x29, 0
li x19, 5120
# check gray[0] = 221
lhu x21, 0(x19)
li x22, 221
addi x30, x30, 1
beq x21, x22, ok_1
addi x31, x31, 1
mv x29, x30
ok_1:
# check gray[1] = 131
lhu x21, 2(x19)
li x22, 131
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
# check gray[2] = 170
lhu x21, 4(x19)
li x22, 170
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
mv x29, x30
ok_3:
# check gray[3] = 94
lhu x21, 6(x19)
li x22, 94
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
# check gray[4] = 134
lhu x21, 8(x19)
li x22, 134
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
# check gray[5] = 56
lhu x21, 10(x19)
li x22, 56
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
mv x29, x30
ok_6:
# check gray[6] = 160
lhu x21, 12(x19)
li x22, 160
addi x30, x30, 1
beq x21, x22, ok_7
addi x31, x31, 1
mv x29, x30
ok_7:
# check gray[7] = 81
lhu x21, 14(x19)
li x22, 81
addi x30, x30, 1
beq x21, x22, ok_8
addi x31, x31, 1
mv x29, x30
ok_8:
