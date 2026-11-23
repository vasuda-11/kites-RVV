# vsad - Block matching (find a patch in a picture) [standard]
# A 8x4 patch (cut from rows 6-9 and slightly noised) is slid down the 8x16 picture; one vsad scores each row, four rows per position. Lowest score = best match.
# Source picture: synthetic scene (sky, red house, door, sun, grass)
.text
li x19, 65536
li x20, 133
sh x20, 0(x19)
li x20, 131
sh x20, 2(x19)
li x20, 140
sh x20, 4(x19)
li x20, 134
sh x20, 6(x19)
li x20, 138
sh x20, 8(x19)
li x20, 133
sh x20, 10(x19)
li x20, 139
sh x20, 12(x19)
li x20, 136
sh x20, 14(x19)
li x20, 141
sh x20, 16(x19)
li x20, 145
sh x20, 18(x19)
li x20, 144
sh x20, 20(x19)
li x20, 139
sh x20, 22(x19)
li x20, 139
sh x20, 24(x19)
li x20, 137
sh x20, 26(x19)
li x20, 211
sh x20, 28(x19)
li x20, 211
sh x20, 30(x19)
li x20, 146
sh x20, 32(x19)
li x20, 150
sh x20, 34(x19)
li x20, 148
sh x20, 36(x19)
li x20, 150
sh x20, 38(x19)
li x20, 145
sh x20, 40(x19)
li x20, 151
sh x20, 42(x19)
li x20, 207
sh x20, 44(x19)
li x20, 211
sh x20, 46(x19)
li x20, 154
sh x20, 48(x19)
li x20, 154
sh x20, 50(x19)
li x20, 158
sh x20, 52(x19)
li x20, 154
sh x20, 54(x19)
li x20, 147
sh x20, 56(x19)
li x20, 157
sh x20, 58(x19)
li x20, 156
sh x20, 60(x19)
li x20, 150
sh x20, 62(x19)
li x20, 161
sh x20, 64(x19)
li x20, 163
sh x20, 66(x19)
li x20, 163
sh x20, 68(x19)
li x20, 165
sh x20, 70(x19)
li x20, 157
sh x20, 72(x19)
li x20, 159
sh x20, 74(x19)
li x20, 160
sh x20, 76(x19)
li x20, 162
sh x20, 78(x19)
li x20, 167
sh x20, 80(x19)
li x20, 171
sh x20, 82(x19)
li x20, 167
sh x20, 84(x19)
li x20, 170
sh x20, 86(x19)
li x20, 164
sh x20, 88(x19)
li x20, 165
sh x20, 90(x19)
li x20, 166
sh x20, 92(x19)
li x20, 163
sh x20, 94(x19)
li x20, 170
sh x20, 96(x19)
li x20, 84
sh x20, 98(x19)
li x20, 86
sh x20, 100(x19)
li x20, 91
sh x20, 102(x19)
li x20, 92
sh x20, 104(x19)
li x20, 83
sh x20, 106(x19)
li x20, 172
sh x20, 108(x19)
li x20, 169
sh x20, 110(x19)
li x20, 174
sh x20, 112(x19)
li x20, 88
sh x20, 114(x19)
li x20, 89
sh x20, 116(x19)
li x20, 89
sh x20, 118(x19)
li x20, 88
sh x20, 120(x19)
li x20, 85
sh x20, 122(x19)
li x20, 175
sh x20, 124(x19)
li x20, 175
sh x20, 126(x19)
li x20, 179
sh x20, 128(x19)
li x20, 92
sh x20, 130(x19)
li x20, 84
sh x20, 132(x19)
li x20, 88
sh x20, 134(x19)
li x20, 86
sh x20, 136(x19)
li x20, 88
sh x20, 138(x19)
li x20, 187
sh x20, 140(x19)
li x20, 188
sh x20, 142(x19)
li x20, 189
sh x20, 144(x19)
li x20, 85
sh x20, 146(x19)
li x20, 90
sh x20, 148(x19)
li x20, 87
sh x20, 150(x19)
li x20, 89
sh x20, 152(x19)
li x20, 84
sh x20, 154(x19)
li x20, 193
sh x20, 156(x19)
li x20, 195
sh x20, 158(x19)
li x20, 97
sh x20, 160(x19)
li x20, 88
sh x20, 162(x19)
li x20, 85
sh x20, 164(x19)
li x20, 45
sh x20, 166(x19)
li x20, 43
sh x20, 168(x19)
li x20, 87
sh x20, 170(x19)
li x20, 100
sh x20, 172(x19)
li x20, 94
sh x20, 174(x19)
li x20, 98
sh x20, 176(x19)
li x20, 89
sh x20, 178(x19)
li x20, 89
sh x20, 180(x19)
li x20, 45
sh x20, 182(x19)
li x20, 48
sh x20, 184(x19)
li x20, 84
sh x20, 186(x19)
li x20, 103
sh x20, 188(x19)
li x20, 97
sh x20, 190(x19)
li x20, 103
sh x20, 192(x19)
li x20, 86
sh x20, 194(x19)
li x20, 86
sh x20, 196(x19)
li x20, 41
sh x20, 198(x19)
li x20, 45
sh x20, 200(x19)
li x20, 86
sh x20, 202(x19)
li x20, 96
sh x20, 204(x19)
li x20, 106
sh x20, 206(x19)
li x20, 99
sh x20, 208(x19)
li x20, 103
sh x20, 210(x19)
li x20, 97
sh x20, 212(x19)
li x20, 101
sh x20, 214(x19)
li x20, 103
sh x20, 216(x19)
li x20, 98
sh x20, 218(x19)
li x20, 95
sh x20, 220(x19)
li x20, 100
sh x20, 222(x19)
li x20, 100
sh x20, 224(x19)
li x20, 100
sh x20, 226(x19)
li x20, 101
sh x20, 228(x19)
li x20, 100
sh x20, 230(x19)
li x20, 97
sh x20, 232(x19)
li x20, 97
sh x20, 234(x19)
li x20, 97
sh x20, 236(x19)
li x20, 99
sh x20, 238(x19)
li x20, 98
sh x20, 240(x19)
li x20, 101
sh x20, 242(x19)
li x20, 104
sh x20, 244(x19)
li x20, 97
sh x20, 246(x19)
li x20, 100
sh x20, 248(x19)
li x20, 99
sh x20, 250(x19)
li x20, 100
sh x20, 252(x19)
li x20, 97
sh x20, 254(x19)
li x19, 69632
li x20, 169
sh x20, 0(x19)
li x20, 86
sh x20, 2(x19)
li x20, 84
sh x20, 4(x19)
li x20, 89
sh x20, 6(x19)
li x20, 92
sh x20, 8(x19)
li x20, 80
sh x20, 10(x19)
li x20, 174
sh x20, 12(x19)
li x20, 171
sh x20, 14(x19)
li x20, 172
sh x20, 16(x19)
li x20, 87
sh x20, 18(x19)
li x20, 89
sh x20, 20(x19)
li x20, 91
sh x20, 22(x19)
li x20, 91
sh x20, 24(x19)
li x20, 83
sh x20, 26(x19)
li x20, 177
sh x20, 28(x19)
li x20, 175
sh x20, 30(x19)
li x20, 179
sh x20, 32(x19)
li x20, 95
sh x20, 34(x19)
li x20, 86
sh x20, 36(x19)
li x20, 86
sh x20, 38(x19)
li x20, 86
sh x20, 40(x19)
li x20, 88
sh x20, 42(x19)
li x20, 187
sh x20, 44(x19)
li x20, 189
sh x20, 46(x19)
li x20, 191
sh x20, 48(x19)
li x20, 82
sh x20, 50(x19)
li x20, 92
sh x20, 52(x19)
li x20, 86
sh x20, 54(x19)
li x20, 90
sh x20, 56(x19)
li x20, 83
sh x20, 58(x19)
li x20, 194
sh x20, 60(x19)
li x20, 193
sh x20, 62(x19)
li x23, 65536
li x24, 69632
li x25, 81920
li x5, 8
vsetvli x6, x5, e16, m1
vle16.v v10, (x24)
addi x24, x24, 16
vle16.v v11, (x24)
addi x24, x24, 16
vle16.v v12, (x24)
addi x24, x24, 16
vle16.v v13, (x24)
vmv.v.i v20, 0
li x11, 0
li x12, 13
L1:
vle16.v v1, (x23)
addi x23, x23, 16
vle16.v v2, (x23)
addi x23, x23, 16
vle16.v v3, (x23)
addi x23, x23, 16
vle16.v v4, (x23)
addi x23, x23, -32
vsub.vv v5, v1, v10
vrsub.vx v6, v5, x0
vmax.vv v14, v5, v6
vsub.vv v5, v2, v11
vrsub.vx v6, v5, x0
vmax.vv v15, v5, v6
vsub.vv v5, v3, v12
vrsub.vx v6, v5, x0
vmax.vv v16, v5, v6
vsub.vv v5, v4, v13
vrsub.vx v6, v5, x0
vmax.vv v17, v5, v6
vadd.vv v14, v14, v15
vadd.vv v14, v14, v16
vadd.vv v14, v14, v17
vwredsumu.vs v21, v14, v20
vmv.x.s x10, v21
sw x10, 0(x25)
addi x25, x25, 4
addi x11, x11, 1
blt x11, x12, L1
li x30, 0
li x31, 0
li x29, 0
li x19, 81920
# check vsad[0] = 1548
lw x21, 0(x19)
li x22, 1548
addi x30, x30, 1
beq x21, x22, ok1
addi x31, x31, 1
mv x29, x30
ok1:
# check vsad[1] = 1666
lw x21, 4(x19)
li x22, 1666
addi x30, x30, 1
beq x21, x22, ok2
addi x31, x31, 1
mv x29, x30
ok2:
# check vsad[2] = 1726
lw x21, 8(x19)
li x22, 1726
addi x30, x30, 1
beq x21, x22, ok3
addi x31, x31, 1
mv x29, x30
ok3:
# check vsad[3] = 1337
lw x21, 12(x19)
li x22, 1337
addi x30, x30, 1
beq x21, x22, ok4
addi x31, x31, 1
mv x29, x30
ok4:
# check vsad[4] = 972
lw x21, 16(x19)
li x22, 972
addi x30, x30, 1
beq x21, x22, ok5
addi x31, x31, 1
mv x29, x30
ok5:
# check vsad[5] = 546
lw x21, 20(x19)
li x22, 546
addi x30, x30, 1
beq x21, x22, ok6
addi x31, x31, 1
mv x29, x30
ok6:
# check vsad[6] = 47
lw x21, 24(x19)
li x22, 47
addi x30, x30, 1
beq x21, x22, ok7
addi x31, x31, 1
mv x29, x30
ok7:
# check vsad[7] = 515
lw x21, 28(x19)
li x22, 515
addi x30, x30, 1
beq x21, x22, ok8
addi x31, x31, 1
mv x29, x30
ok8:
# check vsad[8] = 855
lw x21, 32(x19)
li x22, 855
addi x30, x30, 1
beq x21, x22, ok9
addi x31, x31, 1
mv x29, x30
ok9:
# check vsad[9] = 1140
lw x21, 36(x19)
li x22, 1140
addi x30, x30, 1
beq x21, x22, ok10
addi x31, x31, 1
mv x29, x30
ok10:
# check vsad[10] = 1344
lw x21, 40(x19)
li x22, 1344
addi x30, x30, 1
beq x21, x22, ok11
addi x31, x31, 1
mv x29, x30
ok11:
# check vsad[11] = 1304
lw x21, 44(x19)
li x22, 1304
addi x30, x30, 1
beq x21, x22, ok12
addi x31, x31, 1
mv x29, x30
ok12:
# check vsad[12] = 1267
lw x21, 48(x19)
li x22, 1267
addi x30, x30, 1
beq x21, x22, ok13
addi x31, x31, 1
mv x29, x30
ok13:
