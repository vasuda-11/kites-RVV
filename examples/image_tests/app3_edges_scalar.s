# vgradmag - Edge detection (gradient magnitude) [scalar]
# Grey 8x16 picture. gx = right - left neighbour, gy = below - above (edge pixels repeated at the border). vgradmag returns |gx|+|gy| in one instruction.
# Source picture: synthetic scene (sky, red house, door, sun, grass)
.text
li x19, 65536
li x20, 134
sh x20, 0(x19)
li x20, 134
sh x20, 2(x19)
li x20, 132
sh x20, 4(x19)
li x20, 140
sh x20, 6(x19)
li x20, 136
sh x20, 8(x19)
li x20, 137
sh x20, 10(x19)
li x20, 133
sh x20, 12(x19)
li x20, 138
sh x20, 14(x19)
li x20, 137
sh x20, 16(x19)
li x20, 137
sh x20, 18(x19)
li x20, 134
sh x20, 20(x19)
li x20, 134
sh x20, 22(x19)
li x20, 132
sh x20, 24(x19)
li x20, 140
sh x20, 26(x19)
li x20, 136
sh x20, 28(x19)
li x20, 137
sh x20, 30(x19)
li x20, 133
sh x20, 32(x19)
li x20, 138
sh x20, 34(x19)
li x20, 137
sh x20, 36(x19)
li x20, 137
sh x20, 38(x19)
li x20, 143
sh x20, 40(x19)
li x20, 143
sh x20, 42(x19)
li x20, 145
sh x20, 44(x19)
li x20, 142
sh x20, 46(x19)
li x20, 138
sh x20, 48(x19)
li x20, 139
sh x20, 50(x19)
li x20, 139
sh x20, 52(x19)
li x20, 209
sh x20, 54(x19)
li x20, 209
sh x20, 56(x19)
li x20, 209
sh x20, 58(x19)
li x20, 145
sh x20, 60(x19)
li x20, 145
sh x20, 62(x19)
li x20, 149
sh x20, 64(x19)
li x20, 149
sh x20, 66(x19)
li x20, 151
sh x20, 68(x19)
li x20, 147
sh x20, 70(x19)
li x20, 149
sh x20, 72(x19)
li x20, 206
sh x20, 74(x19)
li x20, 210
sh x20, 76(x19)
li x20, 210
sh x20, 78(x19)
li x20, 153
sh x20, 80(x19)
li x20, 153
sh x20, 82(x19)
li x20, 153
sh x20, 84(x19)
li x20, 157
sh x20, 86(x19)
li x20, 155
sh x20, 88(x19)
li x20, 149
sh x20, 90(x19)
li x20, 156
sh x20, 92(x19)
li x20, 154
sh x20, 94(x19)
li x20, 152
sh x20, 96(x19)
li x20, 152
sh x20, 98(x19)
li x20, 161
sh x20, 100(x19)
li x20, 161
sh x20, 102(x19)
li x20, 165
sh x20, 104(x19)
li x20, 163
sh x20, 106(x19)
li x20, 163
sh x20, 108(x19)
li x20, 157
sh x20, 110(x19)
li x20, 161
sh x20, 112(x19)
li x20, 160
sh x20, 114(x19)
li x20, 161
sh x20, 116(x19)
li x20, 161
sh x20, 118(x19)
li x20, 165
sh x20, 120(x19)
li x20, 165
sh x20, 122(x19)
li x20, 169
sh x20, 124(x19)
li x20, 166
sh x20, 126(x19)
li x20, 170
sh x20, 128(x19)
li x20, 163
sh x20, 130(x19)
li x20, 164
sh x20, 132(x19)
li x20, 164
sh x20, 134(x19)
li x20, 163
sh x20, 136(x19)
li x20, 163
sh x20, 138(x19)
li x20, 172
sh x20, 140(x19)
li x20, 172
sh x20, 142(x19)
li x20, 86
sh x20, 144(x19)
li x20, 87
sh x20, 146(x19)
li x20, 89
sh x20, 148(x19)
li x20, 91
sh x20, 150(x19)
li x20, 84
sh x20, 152(x19)
li x20, 173
sh x20, 154(x19)
li x20, 170
sh x20, 156(x19)
li x20, 170
sh x20, 158(x19)
li x20, 176
sh x20, 160(x19)
li x20, 176
sh x20, 162(x19)
li x20, 90
sh x20, 164(x19)
li x20, 89
sh x20, 166(x19)
li x20, 91
sh x20, 168(x19)
li x20, 90
sh x20, 170(x19)
li x20, 85
sh x20, 172(x19)
li x20, 176
sh x20, 174(x19)
li x20, 176
sh x20, 176(x19)
li x20, 176
sh x20, 178(x19)
li x20, 180
sh x20, 180(x19)
li x20, 180
sh x20, 182(x19)
li x20, 90
sh x20, 184(x19)
li x20, 84
sh x20, 186(x19)
li x20, 90
sh x20, 188(x19)
li x20, 87
sh x20, 190(x19)
li x20, 90
sh x20, 192(x19)
li x20, 187
sh x20, 194(x19)
li x20, 188
sh x20, 196(x19)
li x20, 188
sh x20, 198(x19)
li x20, 191
sh x20, 200(x19)
li x20, 191
sh x20, 202(x19)
li x20, 83
sh x20, 204(x19)
li x20, 90
sh x20, 206(x19)
li x20, 85
sh x20, 208(x19)
li x20, 90
sh x20, 210(x19)
li x20, 86
sh x20, 212(x19)
li x20, 193
sh x20, 214(x19)
li x20, 195
sh x20, 216(x19)
li x20, 195
sh x20, 218(x19)
li x20, 99
sh x20, 220(x19)
li x20, 99
sh x20, 222(x19)
li x20, 86
sh x20, 224(x19)
li x20, 83
sh x20, 226(x19)
li x20, 43
sh x20, 228(x19)
li x20, 42
sh x20, 230(x19)
li x20, 86
sh x20, 232(x19)
li x20, 98
sh x20, 234(x19)
li x20, 95
sh x20, 236(x19)
li x20, 95
sh x20, 238(x19)
li x20, 100
sh x20, 240(x19)
li x20, 100
sh x20, 242(x19)
li x20, 90
sh x20, 244(x19)
li x20, 89
sh x20, 246(x19)
li x20, 45
sh x20, 248(x19)
li x20, 46
sh x20, 250(x19)
li x20, 86
sh x20, 252(x19)
li x20, 102
sh x20, 254(x19)
li x20, 98
sh x20, 256(x19)
li x20, 98
sh x20, 258(x19)
li x20, 103
sh x20, 260(x19)
li x20, 103
sh x20, 262(x19)
li x20, 85
sh x20, 264(x19)
li x20, 88
sh x20, 266(x19)
li x20, 42
sh x20, 268(x19)
li x20, 46
sh x20, 270(x19)
li x20, 86
sh x20, 272(x19)
li x20, 98
sh x20, 274(x19)
li x20, 104
sh x20, 276(x19)
li x20, 104
sh x20, 278(x19)
li x20, 101
sh x20, 280(x19)
li x20, 101
sh x20, 282(x19)
li x20, 102
sh x20, 284(x19)
li x20, 99
sh x20, 286(x19)
li x20, 103
sh x20, 288(x19)
li x20, 104
sh x20, 290(x19)
li x20, 100
sh x20, 292(x19)
li x20, 97
sh x20, 294(x19)
li x20, 101
sh x20, 296(x19)
li x20, 101
sh x20, 298(x19)
li x20, 99
sh x20, 300(x19)
li x20, 99
sh x20, 302(x19)
li x20, 101
sh x20, 304(x19)
li x20, 102
sh x20, 306(x19)
li x20, 101
sh x20, 308(x19)
li x20, 96
sh x20, 310(x19)
li x20, 96
sh x20, 312(x19)
li x20, 95
sh x20, 314(x19)
li x20, 97
sh x20, 316(x19)
li x20, 97
sh x20, 318(x19)
li x20, 100
sh x20, 320(x19)
li x20, 100
sh x20, 322(x19)
li x20, 100
sh x20, 324(x19)
li x20, 102
sh x20, 326(x19)
li x20, 96
sh x20, 328(x19)
li x20, 98
sh x20, 330(x19)
li x20, 99
sh x20, 332(x19)
li x20, 101
sh x20, 334(x19)
li x20, 98
sh x20, 336(x19)
li x20, 98
sh x20, 338(x19)
li x20, 100
sh x20, 340(x19)
li x20, 100
sh x20, 342(x19)
li x20, 100
sh x20, 344(x19)
li x20, 102
sh x20, 346(x19)
li x20, 96
sh x20, 348(x19)
li x20, 98
sh x20, 350(x19)
li x20, 99
sh x20, 352(x19)
li x20, 101
sh x20, 354(x19)
li x20, 98
sh x20, 356(x19)
li x20, 98
sh x20, 358(x19)
li x23, 65556
li x25, 81920
li x11, 0
li x12, 16
Lr1:
mv x27, x23
li x13, 0
li x14, 8
Lc2:
lhu x15, 4(x27)
lhu x16, 0(x27)
sub x15, x15, x16
lhu x16, -18(x27)
lhu x17, 22(x27)
sub x16, x17, x16
srai x17, x15, 63
xor x15, x15, x17
sub x15, x15, x17
srai x17, x16, 63
xor x16, x16, x17
sub x16, x16, x17
add x15, x15, x16
sh x15, 0(x25)
addi x27, x27, 2
addi x25, x25, 2
addi x13, x13, 1
blt x13, x14, Lc2
addi x23, x23, 20
addi x11, x11, 1
blt x11, x12, Lr1
li x30, 0
li x31, 0
li x29, 0
li x19, 81920
# check vgradmag[0] = 11
lhu x21, 0(x19)
li x22, 11
addi x30, x30, 1
beq x21, x22, ok1
addi x31, x31, 1
mv x29, x30
ok1:
# check vgradmag[1] = 19
lhu x21, 2(x19)
li x22, 19
addi x30, x30, 1
beq x21, x22, ok2
addi x31, x31, 1
mv x29, x30
ok2:
# check vgradmag[2] = 6
lhu x21, 4(x19)
li x22, 6
addi x30, x30, 1
beq x21, x22, ok3
addi x31, x31, 1
mv x29, x30
ok3:
# check vgradmag[3] = 5
lhu x21, 6(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok4
addi x31, x31, 1
mv x29, x30
ok4:
# check vgradmag[4] = 5
lhu x21, 8(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok5
addi x31, x31, 1
mv x29, x30
ok5:
# check vgradmag[5] = 7
lhu x21, 10(x19)
li x22, 7
addi x30, x30, 1
beq x21, x22, ok6
addi x31, x31, 1
mv x29, x30
ok6:
# check vgradmag[6] = 75
lhu x21, 12(x19)
li x22, 75
addi x30, x30, 1
beq x21, x22, ok7
addi x31, x31, 1
mv x29, x30
ok7:
# check vgradmag[7] = 73
lhu x21, 14(x19)
li x22, 73
addi x30, x30, 1
beq x21, x22, ok8
addi x31, x31, 1
mv x29, x30
ok8:
# check vgradmag[8] = 13
lhu x21, 16(x19)
li x22, 13
addi x30, x30, 1
beq x21, x22, ok9
addi x31, x31, 1
mv x29, x30
ok9:
# check vgradmag[9] = 18
lhu x21, 18(x19)
li x22, 18
addi x30, x30, 1
beq x21, x22, ok10
addi x31, x31, 1
mv x29, x30
ok10:
# check vgradmag[10] = 16
lhu x21, 20(x19)
li x22, 16
addi x30, x30, 1
beq x21, x22, ok11
addi x31, x31, 1
mv x29, x30
ok11:
# check vgradmag[11] = 18
lhu x21, 22(x19)
li x22, 18
addi x30, x30, 1
beq x21, x22, ok12
addi x31, x31, 1
mv x29, x30
ok12:
# check vgradmag[12] = 11
lhu x21, 24(x19)
li x22, 11
addi x30, x30, 1
beq x21, x22, ok13
addi x31, x31, 1
mv x29, x30
ok13:
# check vgradmag[13] = 86
lhu x21, 26(x19)
li x22, 86
addi x30, x30, 1
beq x21, x22, ok14
addi x31, x31, 1
mv x29, x30
ok14:
# check vgradmag[14] = 138
lhu x21, 28(x19)
li x22, 138
addi x30, x30, 1
beq x21, x22, ok15
addi x31, x31, 1
mv x29, x30
ok15:
# check vgradmag[15] = 73
lhu x21, 30(x19)
li x22, 73
addi x30, x30, 1
beq x21, x22, ok16
addi x31, x31, 1
mv x29, x30
ok16:
# check vgradmag[16] = 14
lhu x21, 32(x19)
li x22, 14
addi x30, x30, 1
beq x21, x22, ok17
addi x31, x31, 1
mv x29, x30
ok17:
# check vgradmag[17] = 12
lhu x21, 34(x19)
li x22, 12
addi x30, x30, 1
beq x21, x22, ok18
addi x31, x31, 1
mv x29, x30
ok18:
# check vgradmag[18] = 17
lhu x21, 36(x19)
li x22, 17
addi x30, x30, 1
beq x21, x22, ok19
addi x31, x31, 1
mv x29, x30
ok19:
# check vgradmag[19] = 19
lhu x21, 38(x19)
li x22, 19
addi x30, x30, 1
beq x21, x22, ok20
addi x31, x31, 1
mv x29, x30
ok20:
# check vgradmag[20] = 12
lhu x21, 40(x19)
li x22, 12
addi x30, x30, 1
beq x21, x22, ok21
addi x31, x31, 1
mv x29, x30
ok21:
# check vgradmag[21] = 76
lhu x21, 42(x19)
li x22, 76
addi x30, x30, 1
beq x21, x22, ok22
addi x31, x31, 1
mv x29, x30
ok22:
# check vgradmag[22] = 116
lhu x21, 44(x19)
li x22, 116
addi x30, x30, 1
beq x21, x22, ok23
addi x31, x31, 1
mv x29, x30
ok23:
# check vgradmag[23] = 61
lhu x21, 46(x19)
li x22, 61
addi x30, x30, 1
beq x21, x22, ok24
addi x31, x31, 1
mv x29, x30
ok24:
# check vgradmag[24] = 16
lhu x21, 48(x19)
li x22, 16
addi x30, x30, 1
beq x21, x22, ok25
addi x31, x31, 1
mv x29, x30
ok25:
# check vgradmag[25] = 20
lhu x21, 50(x19)
li x22, 20
addi x30, x30, 1
beq x21, x22, ok26
addi x31, x31, 1
mv x29, x30
ok26:
# check vgradmag[26] = 16
lhu x21, 52(x19)
li x22, 16
addi x30, x30, 1
beq x21, x22, ok27
addi x31, x31, 1
mv x29, x30
ok27:
# check vgradmag[27] = 20
lhu x21, 54(x19)
li x22, 20
addi x30, x30, 1
beq x21, x22, ok28
addi x31, x31, 1
mv x29, x30
ok28:
# check vgradmag[28] = 11
lhu x21, 56(x19)
li x22, 11
addi x30, x30, 1
beq x21, x22, ok29
addi x31, x31, 1
mv x29, x30
ok29:
# check vgradmag[29] = 17
lhu x21, 58(x19)
li x22, 17
addi x30, x30, 1
beq x21, x22, ok30
addi x31, x31, 1
mv x29, x30
ok30:
# check vgradmag[30] = 50
lhu x21, 60(x19)
li x22, 50
addi x30, x30, 1
beq x21, x22, ok31
addi x31, x31, 1
mv x29, x30
ok31:
# check vgradmag[31] = 51
lhu x21, 62(x19)
li x22, 51
addi x30, x30, 1
beq x21, x22, ok32
addi x31, x31, 1
mv x29, x30
ok32:
# check vgradmag[32] = 16
lhu x21, 64(x19)
li x22, 16
addi x30, x30, 1
beq x21, x22, ok33
addi x31, x31, 1
mv x29, x30
ok33:
# check vgradmag[33] = 18
lhu x21, 66(x19)
li x22, 18
addi x30, x30, 1
beq x21, x22, ok34
addi x31, x31, 1
mv x29, x30
ok34:
# check vgradmag[34] = 11
lhu x21, 68(x19)
li x22, 11
addi x30, x30, 1
beq x21, x22, ok35
addi x31, x31, 1
mv x29, x30
ok35:
# check vgradmag[35] = 21
lhu x21, 70(x19)
li x22, 21
addi x30, x30, 1
beq x21, x22, ok36
addi x31, x31, 1
mv x29, x30
ok36:
# check vgradmag[36] = 16
lhu x21, 72(x19)
li x22, 16
addi x30, x30, 1
beq x21, x22, ok37
addi x31, x31, 1
mv x29, x30
ok37:
# check vgradmag[37] = 11
lhu x21, 74(x19)
li x22, 11
addi x30, x30, 1
beq x21, x22, ok38
addi x31, x31, 1
mv x29, x30
ok38:
# check vgradmag[38] = 10
lhu x21, 76(x19)
li x22, 10
addi x30, x30, 1
beq x21, x22, ok39
addi x31, x31, 1
mv x29, x30
ok39:
# check vgradmag[39] = 12
lhu x21, 78(x19)
li x22, 12
addi x30, x30, 1
beq x21, x22, ok40
addi x31, x31, 1
mv x29, x30
ok40:
# check vgradmag[40] = 15
lhu x21, 80(x19)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok41
addi x31, x31, 1
mv x29, x30
ok41:
# check vgradmag[41] = 80
lhu x21, 82(x19)
li x22, 80
addi x30, x30, 1
beq x21, x22, ok42
addi x31, x31, 1
mv x29, x30
ok42:
# check vgradmag[42] = 77
lhu x21, 84(x19)
li x22, 77
addi x30, x30, 1
beq x21, x22, ok43
addi x31, x31, 1
mv x29, x30
ok43:
# check vgradmag[43] = 77
lhu x21, 86(x19)
li x22, 77
addi x30, x30, 1
beq x21, x22, ok44
addi x31, x31, 1
mv x29, x30
ok44:
# check vgradmag[44] = 72
lhu x21, 88(x19)
li x22, 72
addi x30, x30, 1
beq x21, x22, ok45
addi x31, x31, 1
mv x29, x30
ok45:
# check vgradmag[45] = 78
lhu x21, 90(x19)
li x22, 78
addi x30, x30, 1
beq x21, x22, ok46
addi x31, x31, 1
mv x29, x30
ok46:
# check vgradmag[46] = 14
lhu x21, 92(x19)
li x22, 14
addi x30, x30, 1
beq x21, x22, ok47
addi x31, x31, 1
mv x29, x30
ok47:
# check vgradmag[47] = 10
lhu x21, 94(x19)
li x22, 10
addi x30, x30, 1
beq x21, x22, ok48
addi x31, x31, 1
mv x29, x30
ok48:
# check vgradmag[48] = 97
lhu x21, 96(x19)
li x22, 97
addi x30, x30, 1
beq x21, x22, ok49
addi x31, x31, 1
mv x29, x30
ok49:
# check vgradmag[49] = 164
lhu x21, 98(x19)
li x22, 164
addi x30, x30, 1
beq x21, x22, ok50
addi x31, x31, 1
mv x29, x30
ok50:
# check vgradmag[50] = 80
lhu x21, 100(x19)
li x22, 80
addi x30, x30, 1
beq x21, x22, ok51
addi x31, x31, 1
mv x29, x30
ok51:
# check vgradmag[51] = 83
lhu x21, 102(x19)
li x22, 83
addi x30, x30, 1
beq x21, x22, ok52
addi x31, x31, 1
mv x29, x30
ok52:
# check vgradmag[52] = 78
lhu x21, 104(x19)
li x22, 78
addi x30, x30, 1
beq x21, x22, ok53
addi x31, x31, 1
mv x29, x30
ok53:
# check vgradmag[53] = 161
lhu x21, 106(x19)
li x22, 161
addi x30, x30, 1
beq x21, x22, ok54
addi x31, x31, 1
mv x29, x30
ok54:
# check vgradmag[54] = 98
lhu x21, 108(x19)
li x22, 98
addi x30, x30, 1
beq x21, x22, ok55
addi x31, x31, 1
mv x29, x30
ok55:
# check vgradmag[55] = 16
lhu x21, 110(x19)
li x22, 16
addi x30, x30, 1
beq x21, x22, ok56
addi x31, x31, 1
mv x29, x30
ok56:
# check vgradmag[56] = 94
lhu x21, 112(x19)
li x22, 94
addi x30, x30, 1
beq x21, x22, ok57
addi x31, x31, 1
mv x29, x30
ok57:
# check vgradmag[57] = 91
lhu x21, 114(x19)
li x22, 91
addi x30, x30, 1
beq x21, x22, ok58
addi x31, x31, 1
mv x29, x30
ok58:
# check vgradmag[58] = 4
lhu x21, 116(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok59
addi x31, x31, 1
mv x29, x30
ok59:
# check vgradmag[59] = 2
lhu x21, 118(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok60
addi x31, x31, 1
mv x29, x30
ok60:
# check vgradmag[60] = 10
lhu x21, 120(x19)
li x22, 10
addi x30, x30, 1
beq x21, x22, ok61
addi x31, x31, 1
mv x29, x30
ok61:
# check vgradmag[61] = 92
lhu x21, 122(x19)
li x22, 92
addi x30, x30, 1
beq x21, x22, ok62
addi x31, x31, 1
mv x29, x30
ok62:
# check vgradmag[62] = 105
lhu x21, 124(x19)
li x22, 105
addi x30, x30, 1
beq x21, x22, ok63
addi x31, x31, 1
mv x29, x30
ok63:
# check vgradmag[63] = 18
lhu x21, 126(x19)
li x22, 18
addi x30, x30, 1
beq x21, x22, ok64
addi x31, x31, 1
mv x29, x30
ok64:
# check vgradmag[64] = 105
lhu x21, 128(x19)
li x22, 105
addi x30, x30, 1
beq x21, x22, ok65
addi x31, x31, 1
mv x29, x30
ok65:
# check vgradmag[65] = 103
lhu x21, 130(x19)
li x22, 103
addi x30, x30, 1
beq x21, x22, ok66
addi x31, x31, 1
mv x29, x30
ok66:
# check vgradmag[66] = 1
lhu x21, 132(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok67
addi x31, x31, 1
mv x29, x30
ok67:
# check vgradmag[67] = 9
lhu x21, 134(x19)
li x22, 9
addi x30, x30, 1
beq x21, x22, ok68
addi x31, x31, 1
mv x29, x30
ok68:
# check vgradmag[68] = 0
lhu x21, 136(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok69
addi x31, x31, 1
mv x29, x30
ok69:
# check vgradmag[69] = 101
lhu x21, 138(x19)
li x22, 101
addi x30, x30, 1
beq x21, x22, ok70
addi x31, x31, 1
mv x29, x30
ok70:
# check vgradmag[70] = 115
lhu x21, 140(x19)
li x22, 115
addi x30, x30, 1
beq x21, x22, ok71
addi x31, x31, 1
mv x29, x30
ok71:
# check vgradmag[71] = 20
lhu x21, 142(x19)
li x22, 20
addi x30, x30, 1
beq x21, x22, ok72
addi x31, x31, 1
mv x29, x30
ok72:
# check vgradmag[72] = 189
lhu x21, 144(x19)
li x22, 189
addi x30, x30, 1
beq x21, x22, ok73
addi x31, x31, 1
mv x29, x30
ok73:
# check vgradmag[73] = 105
lhu x21, 146(x19)
li x22, 105
addi x30, x30, 1
beq x21, x22, ok74
addi x31, x31, 1
mv x29, x30
ok74:
# check vgradmag[74] = 3
lhu x21, 148(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok75
addi x31, x31, 1
mv x29, x30
ok75:
# check vgradmag[75] = 47
lhu x21, 150(x19)
li x22, 47
addi x30, x30, 1
beq x21, x22, ok76
addi x31, x31, 1
mv x29, x30
ok76:
# check vgradmag[76] = 46
lhu x21, 152(x19)
li x22, 46
addi x30, x30, 1
beq x21, x22, ok77
addi x31, x31, 1
mv x29, x30
ok77:
# check vgradmag[77] = 107
lhu x21, 154(x19)
li x22, 107
addi x30, x30, 1
beq x21, x22, ok78
addi x31, x31, 1
mv x29, x30
ok78:
# check vgradmag[78] = 198
lhu x21, 156(x19)
li x22, 198
addi x30, x30, 1
beq x21, x22, ok79
addi x31, x31, 1
mv x29, x30
ok79:
# check vgradmag[79] = 95
lhu x21, 158(x19)
li x22, 95
addi x30, x30, 1
beq x21, x22, ok80
addi x31, x31, 1
mv x29, x30
ok80:
# check vgradmag[80] = 104
lhu x21, 160(x19)
li x22, 104
addi x30, x30, 1
beq x21, x22, ok81
addi x31, x31, 1
mv x29, x30
ok81:
# check vgradmag[81] = 23
lhu x21, 162(x19)
li x22, 23
addi x30, x30, 1
beq x21, x22, ok82
addi x31, x31, 1
mv x29, x30
ok82:
# check vgradmag[82] = 44
lhu x21, 164(x19)
li x22, 44
addi x30, x30, 1
beq x21, x22, ok83
addi x31, x31, 1
mv x29, x30
ok83:
# check vgradmag[83] = 81
lhu x21, 166(x19)
li x22, 81
addi x30, x30, 1
beq x21, x22, ok84
addi x31, x31, 1
mv x29, x30
ok84:
# check vgradmag[84] = 87
lhu x21, 168(x19)
li x22, 87
addi x30, x30, 1
beq x21, x22, ok85
addi x31, x31, 1
mv x29, x30
ok85:
# check vgradmag[85] = 56
lhu x21, 170(x19)
li x22, 56
addi x30, x30, 1
beq x21, x22, ok86
addi x31, x31, 1
mv x29, x30
ok86:
# check vgradmag[86] = 100
lhu x21, 172(x19)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok87
addi x31, x31, 1
mv x29, x30
ok87:
# check vgradmag[87] = 100
lhu x21, 174(x19)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok88
addi x31, x31, 1
mv x29, x30
ok88:
# check vgradmag[88] = 14
lhu x21, 176(x19)
li x22, 14
addi x30, x30, 1
beq x21, x22, ok89
addi x31, x31, 1
mv x29, x30
ok89:
# check vgradmag[89] = 12
lhu x21, 178(x19)
li x22, 12
addi x30, x30, 1
beq x21, x22, ok90
addi x31, x31, 1
mv x29, x30
ok90:
# check vgradmag[90] = 50
lhu x21, 180(x19)
li x22, 50
addi x30, x30, 1
beq x21, x22, ok91
addi x31, x31, 1
mv x29, x30
ok91:
# check vgradmag[91] = 44
lhu x21, 182(x19)
li x22, 44
addi x30, x30, 1
beq x21, x22, ok92
addi x31, x31, 1
mv x29, x30
ok92:
# check vgradmag[92] = 45
lhu x21, 184(x19)
li x22, 45
addi x30, x30, 1
beq x21, x22, ok93
addi x31, x31, 1
mv x29, x30
ok93:
# check vgradmag[93] = 56
lhu x21, 186(x19)
li x22, 56
addi x30, x30, 1
beq x21, x22, ok94
addi x31, x31, 1
mv x29, x30
ok94:
# check vgradmag[94] = 12
lhu x21, 188(x19)
li x22, 12
addi x30, x30, 1
beq x21, x22, ok95
addi x31, x31, 1
mv x29, x30
ok95:
# check vgradmag[95] = 13
lhu x21, 190(x19)
li x22, 13
addi x30, x30, 1
beq x21, x22, ok96
addi x31, x31, 1
mv x29, x30
ok96:
# check vgradmag[96] = 19
lhu x21, 192(x19)
li x22, 19
addi x30, x30, 1
beq x21, x22, ok97
addi x31, x31, 1
mv x29, x30
ok97:
# check vgradmag[97] = 27
lhu x21, 194(x19)
li x22, 27
addi x30, x30, 1
beq x21, x22, ok98
addi x31, x31, 1
mv x29, x30
ok98:
# check vgradmag[98] = 53
lhu x21, 196(x19)
li x22, 53
addi x30, x30, 1
beq x21, x22, ok99
addi x31, x31, 1
mv x29, x30
ok99:
# check vgradmag[99] = 100
lhu x21, 198(x19)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok100
addi x31, x31, 1
mv x29, x30
ok100:
# check vgradmag[100] = 102
lhu x21, 200(x19)
li x22, 102
addi x30, x30, 1
beq x21, x22, ok101
addi x31, x31, 1
mv x29, x30
ok101:
# check vgradmag[101] = 66
lhu x21, 202(x19)
li x22, 66
addi x30, x30, 1
beq x21, x22, ok102
addi x31, x31, 1
mv x29, x30
ok102:
# check vgradmag[102] = 23
lhu x21, 204(x19)
li x22, 23
addi x30, x30, 1
beq x21, x22, ok103
addi x31, x31, 1
mv x29, x30
ok103:
# check vgradmag[103] = 9
lhu x21, 206(x19)
li x22, 9
addi x30, x30, 1
beq x21, x22, ok104
addi x31, x31, 1
mv x29, x30
ok104:
# check vgradmag[104] = 5
lhu x21, 208(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok105
addi x31, x31, 1
mv x29, x30
ok105:
# check vgradmag[105] = 18
lhu x21, 210(x19)
li x22, 18
addi x30, x30, 1
beq x21, x22, ok106
addi x31, x31, 1
mv x29, x30
ok106:
# check vgradmag[106] = 15
lhu x21, 212(x19)
li x22, 15
addi x30, x30, 1
beq x21, x22, ok107
addi x31, x31, 1
mv x29, x30
ok107:
# check vgradmag[107] = 64
lhu x21, 214(x19)
li x22, 64
addi x30, x30, 1
beq x21, x22, ok108
addi x31, x31, 1
mv x29, x30
ok108:
# check vgradmag[108] = 53
lhu x21, 216(x19)
li x22, 53
addi x30, x30, 1
beq x21, x22, ok109
addi x31, x31, 1
mv x29, x30
ok109:
# check vgradmag[109] = 17
lhu x21, 218(x19)
li x22, 17
addi x30, x30, 1
beq x21, x22, ok110
addi x31, x31, 1
mv x29, x30
ok110:
# check vgradmag[110] = 4
lhu x21, 220(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok111
addi x31, x31, 1
mv x29, x30
ok111:
# check vgradmag[111] = 11
lhu x21, 222(x19)
li x22, 11
addi x30, x30, 1
beq x21, x22, ok112
addi x31, x31, 1
mv x29, x30
ok112:
# check vgradmag[112] = 3
lhu x21, 224(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok113
addi x31, x31, 1
mv x29, x30
ok113:
# check vgradmag[113] = 5
lhu x21, 226(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok114
addi x31, x31, 1
mv x29, x30
ok114:
# check vgradmag[114] = 3
lhu x21, 228(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok115
addi x31, x31, 1
mv x29, x30
ok115:
# check vgradmag[115] = 13
lhu x21, 230(x19)
li x22, 13
addi x30, x30, 1
beq x21, x22, ok116
addi x31, x31, 1
mv x29, x30
ok116:
# check vgradmag[116] = 11
lhu x21, 232(x19)
li x22, 11
addi x30, x30, 1
beq x21, x22, ok117
addi x31, x31, 1
mv x29, x30
ok117:
# check vgradmag[117] = 2
lhu x21, 234(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok118
addi x31, x31, 1
mv x29, x30
ok118:
# check vgradmag[118] = 5
lhu x21, 236(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok119
addi x31, x31, 1
mv x29, x30
ok119:
# check vgradmag[119] = 5
lhu x21, 238(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok120
addi x31, x31, 1
mv x29, x30
ok120:
# check vgradmag[120] = 1
lhu x21, 240(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok121
addi x31, x31, 1
mv x29, x30
ok121:
# check vgradmag[121] = 3
lhu x21, 242(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok122
addi x31, x31, 1
mv x29, x30
ok122:
# check vgradmag[122] = 4
lhu x21, 244(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok123
addi x31, x31, 1
mv x29, x30
ok123:
# check vgradmag[123] = 9
lhu x21, 246(x19)
li x22, 9
addi x30, x30, 1
beq x21, x22, ok124
addi x31, x31, 1
mv x29, x30
ok124:
# check vgradmag[124] = 5
lhu x21, 248(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok125
addi x31, x31, 1
mv x29, x30
ok125:
# check vgradmag[125] = 6
lhu x21, 250(x19)
li x22, 6
addi x30, x30, 1
beq x21, x22, ok126
addi x31, x31, 1
mv x29, x30
ok126:
# check vgradmag[126] = 7
lhu x21, 252(x19)
li x22, 7
addi x30, x30, 1
beq x21, x22, ok127
addi x31, x31, 1
mv x29, x30
ok127:
# check vgradmag[127] = 4
lhu x21, 254(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok128
addi x31, x31, 1
mv x29, x30
ok128:
