# vmv.v.i (splat, immediate sign-extended to SEW) and vmv.x.s (element 0, sign-extended, ignores vl)
# SELF-CHECKING: at the end x30 = number of checks, x31 = number of failures (PASS when x31 = 0), x29 = number of the last failing check
.text
li x30, 0
li x31, 0
li x5, 16
vsetvli x11, x5, e8, m1
vmv.v.i v1, -1
vmv.v.i v2, 15
# check v1 = { 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255 }}  (vmv.v.i -1 at e8)
li x28, 0x2000
vse8.v v1, (x28)
lbu x21, 0(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_1
addi x31, x31, 1
mv x29, x30
ok_1:
lbu x21, 1(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
lbu x21, 2(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
mv x29, x30
ok_3:
lbu x21, 3(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
lbu x21, 4(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
lbu x21, 5(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
mv x29, x30
ok_6:
lbu x21, 6(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_7
addi x31, x31, 1
mv x29, x30
ok_7:
lbu x21, 7(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_8
addi x31, x31, 1
mv x29, x30
ok_8:
lbu x21, 8(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_9
addi x31, x31, 1
mv x29, x30
ok_9:
lbu x21, 9(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_10
addi x31, x31, 1
mv x29, x30
ok_10:
lbu x21, 10(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_11
addi x31, x31, 1
mv x29, x30
ok_11:
lbu x21, 11(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_12
addi x31, x31, 1
mv x29, x30
ok_12:
lbu x21, 12(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_13
addi x31, x31, 1
mv x29, x30
ok_13:
lbu x21, 13(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_14
addi x31, x31, 1
mv x29, x30
ok_14:
lbu x21, 14(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_15
addi x31, x31, 1
mv x29, x30
ok_15:
lbu x21, 15(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_16
addi x31, x31, 1
mv x29, x30
ok_16:
# check v2 = { 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15 }}
li x28, 0x2000
vse8.v v2, (x28)
lbu x21, 0(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_17
addi x31, x31, 1
mv x29, x30
ok_17:
lbu x21, 1(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_18
addi x31, x31, 1
mv x29, x30
ok_18:
lbu x21, 2(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_19
addi x31, x31, 1
mv x29, x30
ok_19:
lbu x21, 3(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_20
addi x31, x31, 1
mv x29, x30
ok_20:
lbu x21, 4(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_21
addi x31, x31, 1
mv x29, x30
ok_21:
lbu x21, 5(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_22
addi x31, x31, 1
mv x29, x30
ok_22:
lbu x21, 6(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_23
addi x31, x31, 1
mv x29, x30
ok_23:
lbu x21, 7(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_24
addi x31, x31, 1
mv x29, x30
ok_24:
lbu x21, 8(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_25
addi x31, x31, 1
mv x29, x30
ok_25:
lbu x21, 9(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_26
addi x31, x31, 1
mv x29, x30
ok_26:
lbu x21, 10(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_27
addi x31, x31, 1
mv x29, x30
ok_27:
lbu x21, 11(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_28
addi x31, x31, 1
mv x29, x30
ok_28:
lbu x21, 12(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_29
addi x31, x31, 1
mv x29, x30
ok_29:
lbu x21, 13(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_30
addi x31, x31, 1
mv x29, x30
ok_30:
lbu x21, 14(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_31
addi x31, x31, 1
mv x29, x30
ok_31:
lbu x21, 15(x28)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok_32
addi x31, x31, 1
mv x29, x30
ok_32:
li x5, 8
vsetvli x11, x5, e16, m1
vmv.v.i v3, -16
# check v3 = { 65520, 65520, 65520, 65520, 65520, 65520, 65520, 65520 }}  (vmv.v.i -16 at e16)
li x28, 0x2000
vse16.v v3, (x28)
lhu x21, 0(x28)
li x22, 65520
addi x30, x30, 1
beq x21, x22, ok_33
addi x31, x31, 1
mv x29, x30
ok_33:
lhu x21, 2(x28)
li x22, 65520
addi x30, x30, 1
beq x21, x22, ok_34
addi x31, x31, 1
mv x29, x30
ok_34:
lhu x21, 4(x28)
li x22, 65520
addi x30, x30, 1
beq x21, x22, ok_35
addi x31, x31, 1
mv x29, x30
ok_35:
lhu x21, 6(x28)
li x22, 65520
addi x30, x30, 1
beq x21, x22, ok_36
addi x31, x31, 1
mv x29, x30
ok_36:
lhu x21, 8(x28)
li x22, 65520
addi x30, x30, 1
beq x21, x22, ok_37
addi x31, x31, 1
mv x29, x30
ok_37:
lhu x21, 10(x28)
li x22, 65520
addi x30, x30, 1
beq x21, x22, ok_38
addi x31, x31, 1
mv x29, x30
ok_38:
lhu x21, 12(x28)
li x22, 65520
addi x30, x30, 1
beq x21, x22, ok_39
addi x31, x31, 1
mv x29, x30
ok_39:
lhu x21, 14(x28)
li x22, 65520
addi x30, x30, 1
beq x21, x22, ok_40
addi x31, x31, 1
mv x29, x30
ok_40:
li x5, 4
vsetvli x11, x5, e32, m1
vmv.v.i v4, -3
# check v4 = { -3, -3, -3, -3 }}  (vmv.v.i -3 at e32)
li x28, 0x2000
vse32.v v4, (x28)
lw x21, 0(x28)
li x22, -3
addi x30, x30, 1
beq x21, x22, ok_41
addi x31, x31, 1
mv x29, x30
ok_41:
lw x21, 4(x28)
li x22, -3
addi x30, x30, 1
beq x21, x22, ok_42
addi x31, x31, 1
mv x29, x30
ok_42:
lw x21, 8(x28)
li x22, -3
addi x30, x30, 1
beq x21, x22, ok_43
addi x31, x31, 1
mv x29, x30
ok_43:
lw x21, 12(x28)
li x22, -3
addi x30, x30, 1
beq x21, x22, ok_44
addi x31, x31, 1
mv x29, x30
ok_44:
vmv.v.i v5, 5
li x5, 2
vsetvli x11, x5, e32, m1
vmv.v.i v5, 9
li x5, 4
vsetvli x11, x5, e32, m1
# check v5 = { 9, 9, 5, 5 }}  (tail undisturbed: lanes >= vl keep 5)
li x28, 0x2000
vse32.v v5, (x28)
lw x21, 0(x28)
li x22, 9
addi x30, x30, 1
beq x21, x22, ok_45
addi x31, x31, 1
mv x29, x30
ok_45:
lw x21, 4(x28)
li x22, 9
addi x30, x30, 1
beq x21, x22, ok_46
addi x31, x31, 1
mv x29, x30
ok_46:
lw x21, 8(x28)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok_47
addi x31, x31, 1
mv x29, x30
ok_47:
lw x21, 12(x28)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok_48
addi x31, x31, 1
mv x29, x30
ok_48:
li x6, 0x1000
li x20, 128
sb x20, 0(x6)
li x20, 1
sb x20, 1(x6)
li x5, 16
vsetvli x11, x5, e8, m1
vle8.v v6, (x6)
vmv.x.s x14, v6
# check x14 == -128 e8 0x80 sign-extends
li x22, -128
mv x21, x14
addi x30, x30, 1
beq x21, x22, ok_49
addi x31, x31, 1
mv x29, x30
ok_49:
li x6, 0x1000
li x20, 32769
sh x20, 0(x6)
li x20, 2
sh x20, 2(x6)
li x5, 8
vsetvli x11, x5, e16, m1
vle16.v v6, (x6)
vmv.x.s x14, v6
# check x14 == -32767 e16 0x8001
li x22, -32767
mv x21, x14
addi x30, x30, 1
beq x21, x22, ok_50
addi x31, x31, 1
mv x29, x30
ok_50:
li x6, 0x1000
li x20, -2147483647
sw x20, 0(x6)
li x5, 4
vsetvli x11, x5, e32, m1
vle32.v v6, (x6)
vmv.x.s x14, v6
# check x14 == -2147483647 e32 0x80000001
li x22, -2147483647
mv x21, x14
addi x30, x30, 1
beq x21, x22, ok_51
addi x31, x31, 1
mv x29, x30
ok_51:
li x5, 0
vsetvli x11, x5, e32, m1
vmv.x.s x14, v6
# check x14 == -2147483647 vl = 0 still reads element 0
li x22, -2147483647
mv x21, x14
addi x30, x30, 1
beq x21, x22, ok_52
addi x31, x31, 1
mv x29, x30
ok_52:
