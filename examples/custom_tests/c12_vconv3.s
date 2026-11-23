# vconv3 vd, vs2, rs1: 3-tap convolution, zero padding at both ends of the active block, >> shift, clamp to 0..2^SEW-1
# rs1 packs c0 (7:0), c1 (15:8), c2 (23:16) as signed bytes and shift (28:24)
# SELF-CHECKING: at the end x30 = number of checks, x31 = number of failures (PASS when x31 = 0), x29 = number of the last failing check
.text
li x30, 0
li x31, 0
li x6, 0x1000
li x20, 10
sb x20, 0(x6)
li x20, 20
sb x20, 1(x6)
li x20, 30
sb x20, 2(x6)
li x20, 40
sb x20, 3(x6)
li x20, 50
sb x20, 4(x6)
li x20, 60
sb x20, 5(x6)
li x20, 70
sb x20, 6(x6)
li x20, 80
sb x20, 7(x6)
li x5, 8
vsetvli x11, x5, e8, m1
vle8.v v1, (x6)
li x5, 8
vsetvli x11, x5, e8, m1
li x13, 33620481
vconv3 v4, v1, x13
# check v4 = { 10, 20, 30, 40, 50, 60, 70, 57 }}  (smooth 1,2,1 >>2)
li x28, 0x2000
vse8.v v4, (x28)
lbu x21, 0(x28)
li x22, 10
addi x30, x30, 1
beq x21, x22, ok_1
addi x31, x31, 1
mv x29, x30
ok_1:
lbu x21, 1(x28)
li x22, 20
addi x30, x30, 1
beq x21, x22, ok_2
addi x31, x31, 1
mv x29, x30
ok_2:
lbu x21, 2(x28)
li x22, 30
addi x30, x30, 1
beq x21, x22, ok_3
addi x31, x31, 1
mv x29, x30
ok_3:
lbu x21, 3(x28)
li x22, 40
addi x30, x30, 1
beq x21, x22, ok_4
addi x31, x31, 1
mv x29, x30
ok_4:
lbu x21, 4(x28)
li x22, 50
addi x30, x30, 1
beq x21, x22, ok_5
addi x31, x31, 1
mv x29, x30
ok_5:
lbu x21, 5(x28)
li x22, 60
addi x30, x30, 1
beq x21, x22, ok_6
addi x31, x31, 1
mv x29, x30
ok_6:
lbu x21, 6(x28)
li x22, 70
addi x30, x30, 1
beq x21, x22, ok_7
addi x31, x31, 1
mv x29, x30
ok_7:
lbu x21, 7(x28)
li x22, 57
addi x30, x30, 1
beq x21, x22, ok_8
addi x31, x31, 1
mv x29, x30
ok_8:
li x5, 8
vsetvli x11, x5, e8, m1
li x13, 256
vconv3 v5, v1, x13
# check v5 = { 10, 20, 30, 40, 50, 60, 70, 80 }}  (identity)
li x28, 0x2000
vse8.v v5, (x28)
lbu x21, 0(x28)
li x22, 10
addi x30, x30, 1
beq x21, x22, ok_9
addi x31, x31, 1
mv x29, x30
ok_9:
lbu x21, 1(x28)
li x22, 20
addi x30, x30, 1
beq x21, x22, ok_10
addi x31, x31, 1
mv x29, x30
ok_10:
lbu x21, 2(x28)
li x22, 30
addi x30, x30, 1
beq x21, x22, ok_11
addi x31, x31, 1
mv x29, x30
ok_11:
lbu x21, 3(x28)
li x22, 40
addi x30, x30, 1
beq x21, x22, ok_12
addi x31, x31, 1
mv x29, x30
ok_12:
lbu x21, 4(x28)
li x22, 50
addi x30, x30, 1
beq x21, x22, ok_13
addi x31, x31, 1
mv x29, x30
ok_13:
lbu x21, 5(x28)
li x22, 60
addi x30, x30, 1
beq x21, x22, ok_14
addi x31, x31, 1
mv x29, x30
ok_14:
lbu x21, 6(x28)
li x22, 70
addi x30, x30, 1
beq x21, x22, ok_15
addi x31, x31, 1
mv x29, x30
ok_15:
lbu x21, 7(x28)
li x22, 80
addi x30, x30, 1
beq x21, x22, ok_16
addi x31, x31, 1
mv x29, x30
ok_16:
li x5, 8
vsetvli x11, x5, e8, m1
li x13, 65791
vconv3 v6, v1, x13
# check v6 = { 20, 20, 20, 20, 20, 20, 20, 0 }}  (edge -1,0,1 (negative clamps to 0))
li x28, 0x2000
vse8.v v6, (x28)
lbu x21, 0(x28)
li x22, 20
addi x30, x30, 1
beq x21, x22, ok_17
addi x31, x31, 1
mv x29, x30
ok_17:
lbu x21, 1(x28)
li x22, 20
addi x30, x30, 1
beq x21, x22, ok_18
addi x31, x31, 1
mv x29, x30
ok_18:
lbu x21, 2(x28)
li x22, 20
addi x30, x30, 1
beq x21, x22, ok_19
addi x31, x31, 1
mv x29, x30
ok_19:
lbu x21, 3(x28)
li x22, 20
addi x30, x30, 1
beq x21, x22, ok_20
addi x31, x31, 1
mv x29, x30
ok_20:
lbu x21, 4(x28)
li x22, 20
addi x30, x30, 1
beq x21, x22, ok_21
addi x31, x31, 1
mv x29, x30
ok_21:
lbu x21, 5(x28)
li x22, 20
addi x30, x30, 1
beq x21, x22, ok_22
addi x31, x31, 1
mv x29, x30
ok_22:
lbu x21, 6(x28)
li x22, 20
addi x30, x30, 1
beq x21, x22, ok_23
addi x31, x31, 1
mv x29, x30
ok_23:
lbu x21, 7(x28)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok_24
addi x31, x31, 1
mv x29, x30
ok_24:
li x5, 8
vsetvli x11, x5, e8, m1
li x13, 131586
vconv3 v7, v1, x13
# check v7 = { 60, 120, 180, 240, 255, 255, 255, 255 }}  (2,2,2 (large sums clamp at 255))
li x28, 0x2000
vse8.v v7, (x28)
lbu x21, 0(x28)
li x22, 60
addi x30, x30, 1
beq x21, x22, ok_25
addi x31, x31, 1
mv x29, x30
ok_25:
lbu x21, 1(x28)
li x22, 120
addi x30, x30, 1
beq x21, x22, ok_26
addi x31, x31, 1
mv x29, x30
ok_26:
lbu x21, 2(x28)
li x22, 180
addi x30, x30, 1
beq x21, x22, ok_27
addi x31, x31, 1
mv x29, x30
ok_27:
lbu x21, 3(x28)
li x22, 240
addi x30, x30, 1
beq x21, x22, ok_28
addi x31, x31, 1
mv x29, x30
ok_28:
lbu x21, 4(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_29
addi x31, x31, 1
mv x29, x30
ok_29:
lbu x21, 5(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_30
addi x31, x31, 1
mv x29, x30
ok_30:
lbu x21, 6(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_31
addi x31, x31, 1
mv x29, x30
ok_31:
lbu x21, 7(x28)
li x22, 255
addi x30, x30, 1
beq x21, x22, ok_32
addi x31, x31, 1
mv x29, x30
ok_32:
li x5, 4
vsetvli x11, x5, e8, m1
li x13, 33620481
vconv3 v8, v1, x13
# check v8 = { 10, 20, 30, 27 }}  (smooth, vl = 4 (padding at block end))
li x28, 0x2000
vse8.v v8, (x28)
lbu x21, 0(x28)
li x22, 10
addi x30, x30, 1
beq x21, x22, ok_33
addi x31, x31, 1
mv x29, x30
ok_33:
lbu x21, 1(x28)
li x22, 20
addi x30, x30, 1
beq x21, x22, ok_34
addi x31, x31, 1
mv x29, x30
ok_34:
lbu x21, 2(x28)
li x22, 30
addi x30, x30, 1
beq x21, x22, ok_35
addi x31, x31, 1
mv x29, x30
ok_35:
lbu x21, 3(x28)
li x22, 27
addi x30, x30, 1
beq x21, x22, ok_36
addi x31, x31, 1
mv x29, x30
ok_36:
li x6, 0x1000
li x20, 1000
sw x20, 0(x6)
li x20, 2000
sw x20, 4(x6)
li x20, 3000
sw x20, 8(x6)
li x20, 4000
sw x20, 12(x6)
li x5, 4
vsetvli x11, x5, e32, m1
vle32.v v1, (x6)
li x13, 33620481
vconv3 v9, v1, x13
# check v9 = { 1000, 2000, 3000, 2750 }}  (e32 smoothing)
li x28, 0x2000
vse32.v v9, (x28)
lw x21, 0(x28)
li x22, 1000
addi x30, x30, 1
beq x21, x22, ok_37
addi x31, x31, 1
mv x29, x30
ok_37:
lw x21, 4(x28)
li x22, 2000
addi x30, x30, 1
beq x21, x22, ok_38
addi x31, x31, 1
mv x29, x30
ok_38:
lw x21, 8(x28)
li x22, 3000
addi x30, x30, 1
beq x21, x22, ok_39
addi x31, x31, 1
mv x29, x30
ok_39:
lw x21, 12(x28)
li x22, 2750
addi x30, x30, 1
beq x21, x22, ok_40
addi x31, x31, 1
mv x29, x30
ok_40:
