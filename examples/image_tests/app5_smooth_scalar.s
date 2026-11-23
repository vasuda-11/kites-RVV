# vconv3 - Noise removal (3-tap smoothing filter) [scalar]
# Grey picture with salt-and-pepper noise. Each row is smoothed with weights (1,2,1)/4. vconv3 does three loads-worth of multiply-add, shift and clamp in one instruction.
# Source picture: synthetic scene (sky, red house, door, sun, grass)
.text
li x19, 65536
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
li x20, 143
sh x20, 22(x19)
li x20, 145
sh x20, 24(x19)
li x20, 142
sh x20, 26(x19)
li x20, 138
sh x20, 28(x19)
li x20, 139
sh x20, 30(x19)
li x20, 139
sh x20, 32(x19)
li x20, 209
sh x20, 34(x19)
li x20, 209
sh x20, 36(x19)
li x20, 145
sh x20, 42(x19)
li x20, 149
sh x20, 44(x19)
li x20, 149
sh x20, 46(x19)
li x20, 151
sh x20, 48(x19)
li x20, 147
sh x20, 50(x19)
li x20, 255
sh x20, 52(x19)
li x20, 206
sh x20, 54(x19)
li x20, 210
sh x20, 56(x19)
li x20, 153
sh x20, 62(x19)
li x20, 153
sh x20, 64(x19)
li x20, 157
sh x20, 66(x19)
li x20, 149
sh x20, 70(x19)
li x20, 156
sh x20, 72(x19)
li x20, 154
sh x20, 74(x19)
li x20, 152
sh x20, 76(x19)
li x20, 161
sh x20, 82(x19)
li x20, 165
sh x20, 84(x19)
li x20, 163
sh x20, 86(x19)
li x20, 163
sh x20, 88(x19)
li x20, 157
sh x20, 90(x19)
li x20, 161
sh x20, 92(x19)
li x20, 160
sh x20, 94(x19)
li x20, 165
sh x20, 102(x19)
li x20, 169
sh x20, 104(x19)
li x20, 166
sh x20, 106(x19)
li x20, 170
sh x20, 108(x19)
li x20, 163
sh x20, 110(x19)
li x20, 164
sh x20, 112(x19)
li x20, 164
sh x20, 114(x19)
li x20, 163
sh x20, 116(x19)
li x20, 172
sh x20, 122(x19)
li x20, 86
sh x20, 124(x19)
li x20, 87
sh x20, 126(x19)
li x20, 89
sh x20, 128(x19)
li x20, 91
sh x20, 130(x19)
li x20, 84
sh x20, 132(x19)
li x20, 173
sh x20, 134(x19)
li x20, 170
sh x20, 136(x19)
li x20, 176
sh x20, 142(x19)
li x20, 90
sh x20, 144(x19)
li x20, 89
sh x20, 146(x19)
li x20, 91
sh x20, 148(x19)
li x20, 90
sh x20, 150(x19)
li x20, 85
sh x20, 152(x19)
li x20, 176
sh x20, 156(x19)
li x20, 180
sh x20, 162(x19)
li x20, 90
sh x20, 164(x19)
li x20, 84
sh x20, 166(x19)
li x20, 90
sh x20, 168(x19)
li x20, 87
sh x20, 170(x19)
li x20, 90
sh x20, 172(x19)
li x20, 187
sh x20, 174(x19)
li x20, 188
sh x20, 176(x19)
li x20, 191
sh x20, 182(x19)
li x20, 83
sh x20, 184(x19)
li x20, 255
sh x20, 186(x19)
li x20, 85
sh x20, 188(x19)
li x20, 90
sh x20, 190(x19)
li x20, 86
sh x20, 192(x19)
li x20, 193
sh x20, 194(x19)
li x20, 195
sh x20, 196(x19)
li x20, 99
sh x20, 202(x19)
li x20, 255
sh x20, 204(x19)
li x20, 83
sh x20, 206(x19)
li x20, 42
sh x20, 210(x19)
li x20, 86
sh x20, 212(x19)
li x20, 98
sh x20, 214(x19)
li x20, 95
sh x20, 216(x19)
li x20, 100
sh x20, 222(x19)
li x20, 90
sh x20, 224(x19)
li x20, 89
sh x20, 226(x19)
li x20, 45
sh x20, 228(x19)
li x20, 46
sh x20, 230(x19)
li x20, 86
sh x20, 232(x19)
li x20, 102
sh x20, 234(x19)
li x20, 98
sh x20, 236(x19)
li x20, 103
sh x20, 242(x19)
li x20, 85
sh x20, 244(x19)
li x20, 88
sh x20, 246(x19)
li x20, 42
sh x20, 248(x19)
li x20, 46
sh x20, 250(x19)
li x20, 86
sh x20, 252(x19)
li x20, 98
sh x20, 254(x19)
li x20, 255
sh x20, 256(x19)
li x20, 101
sh x20, 262(x19)
li x20, 102
sh x20, 264(x19)
li x20, 99
sh x20, 266(x19)
li x20, 103
sh x20, 268(x19)
li x20, 104
sh x20, 270(x19)
li x20, 100
sh x20, 272(x19)
li x20, 97
sh x20, 274(x19)
li x20, 101
sh x20, 276(x19)
li x20, 99
sh x20, 282(x19)
li x20, 101
sh x20, 284(x19)
li x20, 102
sh x20, 286(x19)
li x20, 101
sh x20, 288(x19)
li x20, 96
sh x20, 290(x19)
li x20, 95
sh x20, 294(x19)
li x20, 255
sh x20, 296(x19)
li x20, 100
sh x20, 302(x19)
li x20, 100
sh x20, 304(x19)
li x20, 102
sh x20, 306(x19)
li x20, 96
sh x20, 308(x19)
li x20, 98
sh x20, 310(x19)
li x20, 99
sh x20, 312(x19)
li x20, 101
sh x20, 314(x19)
li x20, 98
sh x20, 316(x19)
li x23, 65536
li x25, 81920
li x7, 1
li x8, 2
li x9, 1
li x11, 0
li x12, 16
Lr1:
mv x27, x23
li x13, 0
li x14, 8
Lc2:
lhu x15, 0(x27)
lhu x16, 2(x27)
lhu x17, 4(x27)
mul x15, x15, x7
mul x16, x16, x8
mul x17, x17, x9
add x15, x15, x16
add x15, x15, x17
srli x15, x15, 2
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
# check vconv3[0] = 100
lhu x21, 0(x19)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok1
addi x31, x31, 1
mv x29, x30
ok1:
# check vconv3[1] = 134
lhu x21, 2(x19)
li x22, 134
addi x30, x30, 1
beq x21, x22, ok2
addi x31, x31, 1
mv x29, x30
ok2:
# check vconv3[2] = 137
lhu x21, 4(x19)
li x22, 137
addi x30, x30, 1
beq x21, x22, ok3
addi x31, x31, 1
mv x29, x30
ok3:
# check vconv3[3] = 137
lhu x21, 6(x19)
li x22, 137
addi x30, x30, 1
beq x21, x22, ok4
addi x31, x31, 1
mv x29, x30
ok4:
# check vconv3[4] = 135
lhu x21, 8(x19)
li x22, 135
addi x30, x30, 1
beq x21, x22, ok5
addi x31, x31, 1
mv x29, x30
ok5:
# check vconv3[5] = 135
lhu x21, 10(x19)
li x22, 135
addi x30, x30, 1
beq x21, x22, ok6
addi x31, x31, 1
mv x29, x30
ok6:
# check vconv3[6] = 136
lhu x21, 12(x19)
li x22, 136
addi x30, x30, 1
beq x21, x22, ok7
addi x31, x31, 1
mv x29, x30
ok7:
# check vconv3[7] = 103
lhu x21, 14(x19)
li x22, 103
addi x30, x30, 1
beq x21, x22, ok8
addi x31, x31, 1
mv x29, x30
ok8:
# check vconv3[8] = 107
lhu x21, 16(x19)
li x22, 107
addi x30, x30, 1
beq x21, x22, ok9
addi x31, x31, 1
mv x29, x30
ok9:
# check vconv3[9] = 143
lhu x21, 18(x19)
li x22, 143
addi x30, x30, 1
beq x21, x22, ok10
addi x31, x31, 1
mv x29, x30
ok10:
# check vconv3[10] = 141
lhu x21, 20(x19)
li x22, 141
addi x30, x30, 1
beq x21, x22, ok11
addi x31, x31, 1
mv x29, x30
ok11:
# check vconv3[11] = 139
lhu x21, 22(x19)
li x22, 139
addi x30, x30, 1
beq x21, x22, ok12
addi x31, x31, 1
mv x29, x30
ok12:
# check vconv3[12] = 138
lhu x21, 24(x19)
li x22, 138
addi x30, x30, 1
beq x21, x22, ok13
addi x31, x31, 1
mv x29, x30
ok13:
# check vconv3[13] = 156
lhu x21, 26(x19)
li x22, 156
addi x30, x30, 1
beq x21, x22, ok14
addi x31, x31, 1
mv x29, x30
ok14:
# check vconv3[14] = 191
lhu x21, 28(x19)
li x22, 191
addi x30, x30, 1
beq x21, x22, ok15
addi x31, x31, 1
mv x29, x30
ok15:
# check vconv3[15] = 156
lhu x21, 30(x19)
li x22, 156
addi x30, x30, 1
beq x21, x22, ok16
addi x31, x31, 1
mv x29, x30
ok16:
# check vconv3[16] = 109
lhu x21, 32(x19)
li x22, 109
addi x30, x30, 1
beq x21, x22, ok17
addi x31, x31, 1
mv x29, x30
ok17:
# check vconv3[17] = 148
lhu x21, 34(x19)
li x22, 148
addi x30, x30, 1
beq x21, x22, ok18
addi x31, x31, 1
mv x29, x30
ok18:
# check vconv3[18] = 149
lhu x21, 36(x19)
li x22, 149
addi x30, x30, 1
beq x21, x22, ok19
addi x31, x31, 1
mv x29, x30
ok19:
# check vconv3[19] = 149
lhu x21, 38(x19)
li x22, 149
addi x30, x30, 1
beq x21, x22, ok20
addi x31, x31, 1
mv x29, x30
ok20:
# check vconv3[20] = 175
lhu x21, 40(x19)
li x22, 175
addi x30, x30, 1
beq x21, x22, ok21
addi x31, x31, 1
mv x29, x30
ok21:
# check vconv3[21] = 215
lhu x21, 42(x19)
li x22, 215
addi x30, x30, 1
beq x21, x22, ok22
addi x31, x31, 1
mv x29, x30
ok22:
# check vconv3[22] = 219
lhu x21, 44(x19)
li x22, 219
addi x30, x30, 1
beq x21, x22, ok23
addi x31, x31, 1
mv x29, x30
ok23:
# check vconv3[23] = 156
lhu x21, 46(x19)
li x22, 156
addi x30, x30, 1
beq x21, x22, ok24
addi x31, x31, 1
mv x29, x30
ok24:
# check vconv3[24] = 114
lhu x21, 48(x19)
li x22, 114
addi x30, x30, 1
beq x21, x22, ok25
addi x31, x31, 1
mv x29, x30
ok25:
# check vconv3[25] = 154
lhu x21, 50(x19)
li x22, 154
addi x30, x30, 1
beq x21, x22, ok26
addi x31, x31, 1
mv x29, x30
ok26:
# check vconv3[26] = 116
lhu x21, 52(x19)
li x22, 116
addi x30, x30, 1
beq x21, x22, ok27
addi x31, x31, 1
mv x29, x30
ok27:
# check vconv3[27] = 76
lhu x21, 54(x19)
li x22, 76
addi x30, x30, 1
beq x21, x22, ok28
addi x31, x31, 1
mv x29, x30
ok28:
# check vconv3[28] = 113
lhu x21, 56(x19)
li x22, 113
addi x30, x30, 1
beq x21, x22, ok29
addi x31, x31, 1
mv x29, x30
ok29:
# check vconv3[29] = 153
lhu x21, 58(x19)
li x22, 153
addi x30, x30, 1
beq x21, x22, ok30
addi x31, x31, 1
mv x29, x30
ok30:
# check vconv3[30] = 154
lhu x21, 60(x19)
li x22, 154
addi x30, x30, 1
beq x21, x22, ok31
addi x31, x31, 1
mv x29, x30
ok31:
# check vconv3[31] = 114
lhu x21, 62(x19)
li x22, 114
addi x30, x30, 1
beq x21, x22, ok32
addi x31, x31, 1
mv x29, x30
ok32:
# check vconv3[32] = 121
lhu x21, 64(x19)
li x22, 121
addi x30, x30, 1
beq x21, x22, ok33
addi x31, x31, 1
mv x29, x30
ok33:
# check vconv3[33] = 163
lhu x21, 66(x19)
li x22, 163
addi x30, x30, 1
beq x21, x22, ok34
addi x31, x31, 1
mv x29, x30
ok34:
# check vconv3[34] = 163
lhu x21, 68(x19)
li x22, 163
addi x30, x30, 1
beq x21, x22, ok35
addi x31, x31, 1
mv x29, x30
ok35:
# check vconv3[35] = 161
lhu x21, 70(x19)
li x22, 161
addi x30, x30, 1
beq x21, x22, ok36
addi x31, x31, 1
mv x29, x30
ok36:
# check vconv3[36] = 159
lhu x21, 72(x19)
li x22, 159
addi x30, x30, 1
beq x21, x22, ok37
addi x31, x31, 1
mv x29, x30
ok37:
# check vconv3[37] = 159
lhu x21, 74(x19)
li x22, 159
addi x30, x30, 1
beq x21, x22, ok38
addi x31, x31, 1
mv x29, x30
ok38:
# check vconv3[38] = 120
lhu x21, 76(x19)
li x22, 120
addi x30, x30, 1
beq x21, x22, ok39
addi x31, x31, 1
mv x29, x30
ok39:
# check vconv3[39] = 40
lhu x21, 78(x19)
li x22, 40
addi x30, x30, 1
beq x21, x22, ok40
addi x31, x31, 1
mv x29, x30
ok40:
# check vconv3[40] = 124
lhu x21, 80(x19)
li x22, 124
addi x30, x30, 1
beq x21, x22, ok41
addi x31, x31, 1
mv x29, x30
ok41:
# check vconv3[41] = 167
lhu x21, 82(x19)
li x22, 167
addi x30, x30, 1
beq x21, x22, ok42
addi x31, x31, 1
mv x29, x30
ok42:
# check vconv3[42] = 167
lhu x21, 84(x19)
li x22, 167
addi x30, x30, 1
beq x21, x22, ok43
addi x31, x31, 1
mv x29, x30
ok43:
# check vconv3[43] = 167
lhu x21, 86(x19)
li x22, 167
addi x30, x30, 1
beq x21, x22, ok44
addi x31, x31, 1
mv x29, x30
ok44:
# check vconv3[44] = 165
lhu x21, 88(x19)
li x22, 165
addi x30, x30, 1
beq x21, x22, ok45
addi x31, x31, 1
mv x29, x30
ok45:
# check vconv3[45] = 163
lhu x21, 90(x19)
li x22, 163
addi x30, x30, 1
beq x21, x22, ok46
addi x31, x31, 1
mv x29, x30
ok46:
# check vconv3[46] = 163
lhu x21, 92(x19)
li x22, 163
addi x30, x30, 1
beq x21, x22, ok47
addi x31, x31, 1
mv x29, x30
ok47:
# check vconv3[47] = 122
lhu x21, 94(x19)
li x22, 122
addi x30, x30, 1
beq x21, x22, ok48
addi x31, x31, 1
mv x29, x30
ok48:
# check vconv3[48] = 107
lhu x21, 96(x19)
li x22, 107
addi x30, x30, 1
beq x21, x22, ok49
addi x31, x31, 1
mv x29, x30
ok49:
# check vconv3[49] = 107
lhu x21, 98(x19)
li x22, 107
addi x30, x30, 1
beq x21, x22, ok50
addi x31, x31, 1
mv x29, x30
ok50:
# check vconv3[50] = 87
lhu x21, 100(x19)
li x22, 87
addi x30, x30, 1
beq x21, x22, ok51
addi x31, x31, 1
mv x29, x30
ok51:
# check vconv3[51] = 89
lhu x21, 102(x19)
li x22, 89
addi x30, x30, 1
beq x21, x22, ok52
addi x31, x31, 1
mv x29, x30
ok52:
# check vconv3[52] = 88
lhu x21, 104(x19)
li x22, 88
addi x30, x30, 1
beq x21, x22, ok53
addi x31, x31, 1
mv x29, x30
ok53:
# check vconv3[53] = 108
lhu x21, 106(x19)
li x22, 108
addi x30, x30, 1
beq x21, x22, ok54
addi x31, x31, 1
mv x29, x30
ok54:
# check vconv3[54] = 150
lhu x21, 108(x19)
li x22, 150
addi x30, x30, 1
beq x21, x22, ok55
addi x31, x31, 1
mv x29, x30
ok55:
# check vconv3[55] = 128
lhu x21, 110(x19)
li x22, 128
addi x30, x30, 1
beq x21, x22, ok56
addi x31, x31, 1
mv x29, x30
ok56:
# check vconv3[56] = 110
lhu x21, 112(x19)
li x22, 110
addi x30, x30, 1
beq x21, x22, ok57
addi x31, x31, 1
mv x29, x30
ok57:
# check vconv3[57] = 111
lhu x21, 114(x19)
li x22, 111
addi x30, x30, 1
beq x21, x22, ok58
addi x31, x31, 1
mv x29, x30
ok58:
# check vconv3[58] = 89
lhu x21, 116(x19)
li x22, 89
addi x30, x30, 1
beq x21, x22, ok59
addi x31, x31, 1
mv x29, x30
ok59:
# check vconv3[59] = 90
lhu x21, 118(x19)
li x22, 90
addi x30, x30, 1
beq x21, x22, ok60
addi x31, x31, 1
mv x29, x30
ok60:
# check vconv3[60] = 89
lhu x21, 120(x19)
li x22, 89
addi x30, x30, 1
beq x21, x22, ok61
addi x31, x31, 1
mv x29, x30
ok61:
# check vconv3[61] = 65
lhu x21, 122(x19)
li x22, 65
addi x30, x30, 1
beq x21, x22, ok62
addi x31, x31, 1
mv x29, x30
ok62:
# check vconv3[62] = 65
lhu x21, 124(x19)
li x22, 65
addi x30, x30, 1
beq x21, x22, ok63
addi x31, x31, 1
mv x29, x30
ok63:
# check vconv3[63] = 88
lhu x21, 126(x19)
li x22, 88
addi x30, x30, 1
beq x21, x22, ok64
addi x31, x31, 1
mv x29, x30
ok64:
# check vconv3[64] = 112
lhu x21, 128(x19)
li x22, 112
addi x30, x30, 1
beq x21, x22, ok65
addi x31, x31, 1
mv x29, x30
ok65:
# check vconv3[65] = 111
lhu x21, 130(x19)
li x22, 111
addi x30, x30, 1
beq x21, x22, ok66
addi x31, x31, 1
mv x29, x30
ok66:
# check vconv3[66] = 87
lhu x21, 132(x19)
li x22, 87
addi x30, x30, 1
beq x21, x22, ok67
addi x31, x31, 1
mv x29, x30
ok67:
# check vconv3[67] = 87
lhu x21, 134(x19)
li x22, 87
addi x30, x30, 1
beq x21, x22, ok68
addi x31, x31, 1
mv x29, x30
ok68:
# check vconv3[68] = 88
lhu x21, 136(x19)
li x22, 88
addi x30, x30, 1
beq x21, x22, ok69
addi x31, x31, 1
mv x29, x30
ok69:
# check vconv3[69] = 113
lhu x21, 138(x19)
li x22, 113
addi x30, x30, 1
beq x21, x22, ok70
addi x31, x31, 1
mv x29, x30
ok70:
# check vconv3[70] = 163
lhu x21, 140(x19)
li x22, 163
addi x30, x30, 1
beq x21, x22, ok71
addi x31, x31, 1
mv x29, x30
ok71:
# check vconv3[71] = 140
lhu x21, 142(x19)
li x22, 140
addi x30, x30, 1
beq x21, x22, ok72
addi x31, x31, 1
mv x29, x30
ok72:
# check vconv3[72] = 116
lhu x21, 144(x19)
li x22, 116
addi x30, x30, 1
beq x21, x22, ok73
addi x31, x31, 1
mv x29, x30
ok73:
# check vconv3[73] = 153
lhu x21, 146(x19)
li x22, 153
addi x30, x30, 1
beq x21, x22, ok74
addi x31, x31, 1
mv x29, x30
ok74:
# check vconv3[74] = 169
lhu x21, 148(x19)
li x22, 169
addi x30, x30, 1
beq x21, x22, ok75
addi x31, x31, 1
mv x29, x30
ok75:
# check vconv3[75] = 128
lhu x21, 150(x19)
li x22, 128
addi x30, x30, 1
beq x21, x22, ok76
addi x31, x31, 1
mv x29, x30
ok76:
# check vconv3[76] = 87
lhu x21, 152(x19)
li x22, 87
addi x30, x30, 1
beq x21, x22, ok77
addi x31, x31, 1
mv x29, x30
ok77:
# check vconv3[77] = 113
lhu x21, 154(x19)
li x22, 113
addi x30, x30, 1
beq x21, x22, ok78
addi x31, x31, 1
mv x29, x30
ok78:
# check vconv3[78] = 166
lhu x21, 156(x19)
li x22, 166
addi x30, x30, 1
beq x21, x22, ok79
addi x31, x31, 1
mv x29, x30
ok79:
# check vconv3[79] = 145
lhu x21, 158(x19)
li x22, 145
addi x30, x30, 1
beq x21, x22, ok80
addi x31, x31, 1
mv x29, x30
ok80:
# check vconv3[80] = 113
lhu x21, 160(x19)
li x22, 113
addi x30, x30, 1
beq x21, x22, ok81
addi x31, x31, 1
mv x29, x30
ok81:
# check vconv3[81] = 173
lhu x21, 162(x19)
li x22, 173
addi x30, x30, 1
beq x21, x22, ok82
addi x31, x31, 1
mv x29, x30
ok82:
# check vconv3[82] = 105
lhu x21, 164(x19)
li x22, 105
addi x30, x30, 1
beq x21, x22, ok83
addi x31, x31, 1
mv x29, x30
ok83:
# check vconv3[83] = 31
lhu x21, 166(x19)
li x22, 31
addi x30, x30, 1
beq x21, x22, ok84
addi x31, x31, 1
mv x29, x30
ok84:
# check vconv3[84] = 42
lhu x21, 168(x19)
li x22, 42
addi x30, x30, 1
beq x21, x22, ok85
addi x31, x31, 1
mv x29, x30
ok85:
# check vconv3[85] = 78
lhu x21, 170(x19)
li x22, 78
addi x30, x30, 1
beq x21, x22, ok86
addi x31, x31, 1
mv x29, x30
ok86:
# check vconv3[86] = 94
lhu x21, 172(x19)
li x22, 94
addi x30, x30, 1
beq x21, x22, ok87
addi x31, x31, 1
mv x29, x30
ok87:
# check vconv3[87] = 72
lhu x21, 174(x19)
li x22, 72
addi x30, x30, 1
beq x21, x22, ok88
addi x31, x31, 1
mv x29, x30
ok88:
# check vconv3[88] = 72
lhu x21, 176(x19)
li x22, 72
addi x30, x30, 1
beq x21, x22, ok89
addi x31, x31, 1
mv x29, x30
ok89:
# check vconv3[89] = 92
lhu x21, 178(x19)
li x22, 92
addi x30, x30, 1
beq x21, x22, ok90
addi x31, x31, 1
mv x29, x30
ok90:
# check vconv3[90] = 78
lhu x21, 180(x19)
li x22, 78
addi x30, x30, 1
beq x21, x22, ok91
addi x31, x31, 1
mv x29, x30
ok91:
# check vconv3[91] = 56
lhu x21, 182(x19)
li x22, 56
addi x30, x30, 1
beq x21, x22, ok92
addi x31, x31, 1
mv x29, x30
ok92:
# check vconv3[92] = 55
lhu x21, 184(x19)
li x22, 55
addi x30, x30, 1
beq x21, x22, ok93
addi x31, x31, 1
mv x29, x30
ok93:
# check vconv3[93] = 80
lhu x21, 186(x19)
li x22, 80
addi x30, x30, 1
beq x21, x22, ok94
addi x31, x31, 1
mv x29, x30
ok94:
# check vconv3[94] = 97
lhu x21, 188(x19)
li x22, 97
addi x30, x30, 1
beq x21, x22, ok95
addi x31, x31, 1
mv x29, x30
ok95:
# check vconv3[95] = 74
lhu x21, 190(x19)
li x22, 74
addi x30, x30, 1
beq x21, x22, ok96
addi x31, x31, 1
mv x29, x30
ok96:
# check vconv3[96] = 72
lhu x21, 192(x19)
li x22, 72
addi x30, x30, 1
beq x21, x22, ok97
addi x31, x31, 1
mv x29, x30
ok97:
# check vconv3[97] = 90
lhu x21, 194(x19)
li x22, 90
addi x30, x30, 1
beq x21, x22, ok98
addi x31, x31, 1
mv x29, x30
ok98:
# check vconv3[98] = 75
lhu x21, 196(x19)
li x22, 75
addi x30, x30, 1
beq x21, x22, ok99
addi x31, x31, 1
mv x29, x30
ok99:
# check vconv3[99] = 54
lhu x21, 198(x19)
li x22, 54
addi x30, x30, 1
beq x21, x22, ok100
addi x31, x31, 1
mv x29, x30
ok100:
# check vconv3[100] = 55
lhu x21, 200(x19)
li x22, 55
addi x30, x30, 1
beq x21, x22, ok101
addi x31, x31, 1
mv x29, x30
ok101:
# check vconv3[101] = 79
lhu x21, 202(x19)
li x22, 79
addi x30, x30, 1
beq x21, x22, ok102
addi x31, x31, 1
mv x29, x30
ok102:
# check vconv3[102] = 134
lhu x21, 204(x19)
li x22, 134
addi x30, x30, 1
beq x21, x22, ok103
addi x31, x31, 1
mv x29, x30
ok103:
# check vconv3[103] = 152
lhu x21, 206(x19)
li x22, 152
addi x30, x30, 1
beq x21, x22, ok104
addi x31, x31, 1
mv x29, x30
ok104:
# check vconv3[104] = 76
lhu x21, 208(x19)
li x22, 76
addi x30, x30, 1
beq x21, x22, ok105
addi x31, x31, 1
mv x29, x30
ok105:
# check vconv3[105] = 101
lhu x21, 210(x19)
li x22, 101
addi x30, x30, 1
beq x21, x22, ok106
addi x31, x31, 1
mv x29, x30
ok106:
# check vconv3[106] = 100
lhu x21, 212(x19)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok107
addi x31, x31, 1
mv x29, x30
ok107:
# check vconv3[107] = 102
lhu x21, 214(x19)
li x22, 102
addi x30, x30, 1
beq x21, x22, ok108
addi x31, x31, 1
mv x29, x30
ok108:
# check vconv3[108] = 102
lhu x21, 216(x19)
li x22, 102
addi x30, x30, 1
beq x21, x22, ok109
addi x31, x31, 1
mv x29, x30
ok109:
# check vconv3[109] = 100
lhu x21, 218(x19)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok110
addi x31, x31, 1
mv x29, x30
ok110:
# check vconv3[110] = 98
lhu x21, 220(x19)
li x22, 98
addi x30, x30, 1
beq x21, x22, ok111
addi x31, x31, 1
mv x29, x30
ok111:
# check vconv3[111] = 74
lhu x21, 222(x19)
li x22, 74
addi x30, x30, 1
beq x21, x22, ok112
addi x31, x31, 1
mv x29, x30
ok112:
# check vconv3[112] = 74
lhu x21, 224(x19)
li x22, 74
addi x30, x30, 1
beq x21, x22, ok113
addi x31, x31, 1
mv x29, x30
ok113:
# check vconv3[113] = 100
lhu x21, 226(x19)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok114
addi x31, x31, 1
mv x29, x30
ok114:
# check vconv3[114] = 101
lhu x21, 228(x19)
li x22, 101
addi x30, x30, 1
beq x21, x22, ok115
addi x31, x31, 1
mv x29, x30
ok115:
# check vconv3[115] = 100
lhu x21, 230(x19)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok116
addi x31, x31, 1
mv x29, x30
ok116:
# check vconv3[116] = 73
lhu x21, 232(x19)
li x22, 73
addi x30, x30, 1
beq x21, x22, ok117
addi x31, x31, 1
mv x29, x30
ok117:
# check vconv3[117] = 47
lhu x21, 234(x19)
li x22, 47
addi x30, x30, 1
beq x21, x22, ok118
addi x31, x31, 1
mv x29, x30
ok118:
# check vconv3[118] = 111
lhu x21, 236(x19)
li x22, 111
addi x30, x30, 1
beq x21, x22, ok119
addi x31, x31, 1
mv x29, x30
ok119:
# check vconv3[119] = 151
lhu x21, 238(x19)
li x22, 151
addi x30, x30, 1
beq x21, x22, ok120
addi x31, x31, 1
mv x29, x30
ok120:
# check vconv3[120] = 75
lhu x21, 240(x19)
li x22, 75
addi x30, x30, 1
beq x21, x22, ok121
addi x31, x31, 1
mv x29, x30
ok121:
# check vconv3[121] = 100
lhu x21, 242(x19)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok122
addi x31, x31, 1
mv x29, x30
ok122:
# check vconv3[122] = 100
lhu x21, 244(x19)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok123
addi x31, x31, 1
mv x29, x30
ok123:
# check vconv3[123] = 98
lhu x21, 246(x19)
li x22, 98
addi x30, x30, 1
beq x21, x22, ok124
addi x31, x31, 1
mv x29, x30
ok124:
# check vconv3[124] = 97
lhu x21, 248(x19)
li x22, 97
addi x30, x30, 1
beq x21, x22, ok125
addi x31, x31, 1
mv x29, x30
ok125:
# check vconv3[125] = 99
lhu x21, 250(x19)
li x22, 99
addi x30, x30, 1
beq x21, x22, ok126
addi x31, x31, 1
mv x29, x30
ok126:
# check vconv3[126] = 99
lhu x21, 252(x19)
li x22, 99
addi x30, x30, 1
beq x21, x22, ok127
addi x31, x31, 1
mv x29, x30
ok127:
# check vconv3[127] = 74
lhu x21, 254(x19)
li x22, 74
addi x30, x30, 1
beq x21, x22, ok128
addi x31, x31, 1
mv x29, x30
ok128:
