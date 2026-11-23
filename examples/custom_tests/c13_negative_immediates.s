# scalar regression: negative immediates must stay negative (addi, load offsets, loops)
# this broke when vsetvli shared the immediate decode of addi/loads
# SELF-CHECKING: at the end x30 = number of checks, x31 = number of failures (PASS when x31 = 0), x29 = number of the last failing check
.text
li x30, 0
li x31, 0
addi x5, x0, -3
# check x5 == -3
li x22, -3
mv x21, x5
addi x30, x30, 1
beq x21, x22, ok_1
addi x31, x31, 1
mv x29, x30
ok_1:
li x6, -50
# check x6 == -50
li x22, -50
mv x21, x6
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
addi x7, x0, -2048
# check x7 == -2048
li x22, -2048
mv x21, x7
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
mv x29, x30
ok_3:
li x8, 0x1000
li x9, 123
sw x9, 0(x8)
addi x10, x8, 4
lw x12, -4(x10)
# check x12 == 123 lw with a negative offset
li x22, 123
mv x21, x12
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
li x13, 5
li x14, 0
loop13:
add x14, x14, x13
addi x13, x13, -1
bne x13, x0, loop13
# check x14 == 15 loop 5+4+3+2+1
li x22, 15
mv x21, x14
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
