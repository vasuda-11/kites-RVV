# vabd - Motion detection (frame difference) [standard]
# Two 8x16 camera frames; a bright 3x3 object moves between them. |frame2 - frame1| lights up where it was and where it is now.
# Source picture: synthetic scene (sky, red house, door, sun, grass)
.text
li x19, 65536
li x20, 66
sh x20, 0(x19)
li x20, 65
sh x20, 2(x19)
li x20, 72
sh x20, 4(x19)
li x20, 70
sh x20, 6(x19)
li x20, 66
sh x20, 8(x19)
li x20, 66
sh x20, 10(x19)
li x20, 71
sh x20, 12(x19)
li x20, 69
sh x20, 14(x19)
li x20, 68
sh x20, 16(x19)
li x20, 71
sh x20, 18(x19)
li x20, 71
sh x20, 20(x19)
li x20, 72
sh x20, 22(x19)
li x20, 71
sh x20, 24(x19)
li x20, 67
sh x20, 26(x19)
li x20, 103
sh x20, 28(x19)
li x20, 104
sh x20, 30(x19)
li x20, 73
sh x20, 32(x19)
li x20, 72
sh x20, 34(x19)
li x20, 76
sh x20, 36(x19)
li x20, 74
sh x20, 38(x19)
li x20, 72
sh x20, 40(x19)
li x20, 76
sh x20, 42(x19)
li x20, 104
sh x20, 44(x19)
li x20, 108
sh x20, 46(x19)
li x20, 74
sh x20, 48(x19)
li x20, 248
sh x20, 50(x19)
li x20, 244
sh x20, 52(x19)
li x20, 243
sh x20, 54(x19)
li x20, 72
sh x20, 56(x19)
li x20, 78
sh x20, 58(x19)
li x20, 78
sh x20, 60(x19)
li x20, 75
sh x20, 62(x19)
li x20, 79
sh x20, 64(x19)
li x20, 246
sh x20, 66(x19)
li x20, 243
sh x20, 68(x19)
li x20, 247
sh x20, 70(x19)
li x20, 78
sh x20, 72(x19)
li x20, 82
sh x20, 74(x19)
li x20, 79
sh x20, 76(x19)
li x20, 78
sh x20, 78(x19)
li x20, 82
sh x20, 80(x19)
li x20, 245
sh x20, 82(x19)
li x20, 247
sh x20, 84(x19)
li x20, 246
sh x20, 86(x19)
li x20, 82
sh x20, 88(x19)
li x20, 84
sh x20, 90(x19)
li x20, 82
sh x20, 92(x19)
li x20, 83
sh x20, 94(x19)
li x20, 83
sh x20, 96(x19)
li x20, 46
sh x20, 98(x19)
li x20, 45
sh x20, 100(x19)
li x20, 42
sh x20, 102(x19)
li x20, 42
sh x20, 104(x19)
li x20, 42
sh x20, 106(x19)
li x20, 87
sh x20, 108(x19)
li x20, 84
sh x20, 110(x19)
li x20, 86
sh x20, 112(x19)
li x20, 48
sh x20, 114(x19)
li x20, 41
sh x20, 116(x19)
li x20, 48
sh x20, 118(x19)
li x20, 46
sh x20, 120(x19)
li x20, 41
sh x20, 122(x19)
li x20, 85
sh x20, 124(x19)
li x20, 91
sh x20, 126(x19)
li x20, 92
sh x20, 128(x19)
li x20, 48
sh x20, 130(x19)
li x20, 41
sh x20, 132(x19)
li x20, 47
sh x20, 134(x19)
li x20, 46
sh x20, 136(x19)
li x20, 46
sh x20, 138(x19)
li x20, 91
sh x20, 140(x19)
li x20, 97
sh x20, 142(x19)
li x20, 98
sh x20, 144(x19)
li x20, 41
sh x20, 146(x19)
li x20, 43
sh x20, 148(x19)
li x20, 40
sh x20, 150(x19)
li x20, 47
sh x20, 152(x19)
li x20, 43
sh x20, 154(x19)
li x20, 99
sh x20, 156(x19)
li x20, 96
sh x20, 158(x19)
li x20, 46
sh x20, 160(x19)
li x20, 43
sh x20, 162(x19)
li x20, 38
sh x20, 164(x19)
li x20, 18
sh x20, 166(x19)
li x20, 22
sh x20, 168(x19)
li x20, 42
sh x20, 170(x19)
li x20, 47
sh x20, 172(x19)
li x20, 49
sh x20, 174(x19)
li x20, 50
sh x20, 176(x19)
li x20, 48
sh x20, 178(x19)
li x20, 45
sh x20, 180(x19)
li x20, 25
sh x20, 182(x19)
li x20, 25
sh x20, 184(x19)
li x20, 40
sh x20, 186(x19)
li x20, 49
sh x20, 188(x19)
li x20, 52
sh x20, 190(x19)
li x20, 52
sh x20, 192(x19)
li x20, 40
sh x20, 194(x19)
li x20, 42
sh x20, 196(x19)
li x20, 20
sh x20, 198(x19)
li x20, 25
sh x20, 200(x19)
li x20, 41
sh x20, 202(x19)
li x20, 52
sh x20, 204(x19)
li x20, 54
sh x20, 206(x19)
li x20, 53
sh x20, 208(x19)
li x20, 51
sh x20, 210(x19)
li x20, 51
sh x20, 212(x19)
li x20, 48
sh x20, 214(x19)
li x20, 50
sh x20, 216(x19)
li x20, 49
sh x20, 218(x19)
li x20, 48
sh x20, 220(x19)
li x20, 49
sh x20, 222(x19)
li x20, 51
sh x20, 224(x19)
li x20, 52
sh x20, 226(x19)
li x20, 50
sh x20, 228(x19)
li x20, 51
sh x20, 230(x19)
li x20, 51
sh x20, 232(x19)
li x20, 51
sh x20, 234(x19)
li x20, 45
sh x20, 236(x19)
li x20, 45
sh x20, 238(x19)
li x20, 51
sh x20, 240(x19)
li x20, 49
sh x20, 242(x19)
li x20, 51
sh x20, 244(x19)
li x20, 46
sh x20, 246(x19)
li x20, 50
sh x20, 248(x19)
li x20, 48
sh x20, 250(x19)
li x20, 48
sh x20, 252(x19)
li x20, 50
sh x20, 254(x19)
li x19, 69632
li x20, 65
sh x20, 0(x19)
li x20, 64
sh x20, 2(x19)
li x20, 73
sh x20, 4(x19)
li x20, 66
sh x20, 6(x19)
li x20, 70
sh x20, 8(x19)
li x20, 68
sh x20, 10(x19)
li x20, 67
sh x20, 12(x19)
li x20, 67
sh x20, 14(x19)
li x20, 68
sh x20, 16(x19)
li x20, 74
sh x20, 18(x19)
li x20, 72
sh x20, 20(x19)
li x20, 71
sh x20, 22(x19)
li x20, 66
sh x20, 24(x19)
li x20, 69
sh x20, 26(x19)
li x20, 105
sh x20, 28(x19)
li x20, 104
sh x20, 30(x19)
li x20, 69
sh x20, 32(x19)
li x20, 74
sh x20, 34(x19)
li x20, 72
sh x20, 36(x19)
li x20, 74
sh x20, 38(x19)
li x20, 75
sh x20, 40(x19)
li x20, 73
sh x20, 42(x19)
li x20, 103
sh x20, 44(x19)
li x20, 104
sh x20, 46(x19)
li x20, 75
sh x20, 48(x19)
li x20, 76
sh x20, 50(x19)
li x20, 80
sh x20, 52(x19)
li x20, 78
sh x20, 54(x19)
li x20, 74
sh x20, 56(x19)
li x20, 79
sh x20, 58(x19)
li x20, 79
sh x20, 60(x19)
li x20, 73
sh x20, 62(x19)
li x20, 82
sh x20, 64(x19)
li x20, 81
sh x20, 66(x19)
li x20, 79
sh x20, 68(x19)
li x20, 81
sh x20, 70(x19)
li x20, 80
sh x20, 72(x19)
li x20, 80
sh x20, 74(x19)
li x20, 82
sh x20, 76(x19)
li x20, 79
sh x20, 78(x19)
li x20, 83
sh x20, 80(x19)
li x20, 84
sh x20, 82(x19)
li x20, 82
sh x20, 84(x19)
li x20, 83
sh x20, 86(x19)
li x20, 78
sh x20, 88(x19)
li x20, 83
sh x20, 90(x19)
li x20, 84
sh x20, 92(x19)
li x20, 82
sh x20, 94(x19)
li x20, 85
sh x20, 96(x19)
li x20, 41
sh x20, 98(x19)
li x20, 41
sh x20, 100(x19)
li x20, 44
sh x20, 102(x19)
li x20, 45
sh x20, 104(x19)
li x20, 41
sh x20, 106(x19)
li x20, 87
sh x20, 108(x19)
li x20, 82
sh x20, 110(x19)
li x20, 86
sh x20, 112(x19)
li x20, 47
sh x20, 114(x19)
li x20, 41
sh x20, 116(x19)
li x20, 45
sh x20, 118(x19)
li x20, 42
sh x20, 120(x19)
li x20, 41
sh x20, 122(x19)
li x20, 91
sh x20, 124(x19)
li x20, 90
sh x20, 126(x19)
li x20, 92
sh x20, 128(x19)
li x20, 42
sh x20, 130(x19)
li x20, 44
sh x20, 132(x19)
li x20, 42
sh x20, 134(x19)
li x20, 45
sh x20, 136(x19)
li x20, 45
sh x20, 138(x19)
li x20, 93
sh x20, 140(x19)
li x20, 92
sh x20, 142(x19)
li x20, 96
sh x20, 144(x19)
li x20, 42
sh x20, 146(x19)
li x20, 47
sh x20, 148(x19)
li x20, 44
sh x20, 150(x19)
li x20, 242
sh x20, 152(x19)
li x20, 248
sh x20, 154(x19)
li x20, 245
sh x20, 156(x19)
li x20, 99
sh x20, 158(x19)
li x20, 51
sh x20, 160(x19)
li x20, 42
sh x20, 162(x19)
li x20, 43
sh x20, 164(x19)
li x20, 22
sh x20, 166(x19)
li x20, 247
sh x20, 168(x19)
li x20, 244
sh x20, 170(x19)
li x20, 245
sh x20, 172(x19)
li x20, 46
sh x20, 174(x19)
li x20, 51
sh x20, 176(x19)
li x20, 42
sh x20, 178(x19)
li x20, 46
sh x20, 180(x19)
li x20, 20
sh x20, 182(x19)
li x20, 242
sh x20, 184(x19)
li x20, 245
sh x20, 186(x19)
li x20, 243
sh x20, 188(x19)
li x20, 49
sh x20, 190(x19)
li x20, 53
sh x20, 192(x19)
li x20, 40
sh x20, 194(x19)
li x20, 43
sh x20, 196(x19)
li x20, 23
sh x20, 198(x19)
li x20, 22
sh x20, 200(x19)
li x20, 42
sh x20, 202(x19)
li x20, 48
sh x20, 204(x19)
li x20, 49
sh x20, 206(x19)
li x20, 48
sh x20, 208(x19)
li x20, 52
sh x20, 210(x19)
li x20, 50
sh x20, 212(x19)
li x20, 54
sh x20, 214(x19)
li x20, 53
sh x20, 216(x19)
li x20, 49
sh x20, 218(x19)
li x20, 47
sh x20, 220(x19)
li x20, 49
sh x20, 222(x19)
li x20, 47
sh x20, 224(x19)
li x20, 47
sh x20, 226(x19)
li x20, 50
sh x20, 228(x19)
li x20, 47
sh x20, 230(x19)
li x20, 49
sh x20, 232(x19)
li x20, 47
sh x20, 234(x19)
li x20, 50
sh x20, 236(x19)
li x20, 47
sh x20, 238(x19)
li x20, 48
sh x20, 240(x19)
li x20, 48
sh x20, 242(x19)
li x20, 50
sh x20, 244(x19)
li x20, 51
sh x20, 246(x19)
li x20, 49
sh x20, 248(x19)
li x20, 50
sh x20, 250(x19)
li x20, 47
sh x20, 252(x19)
li x20, 47
sh x20, 254(x19)
li x23, 65536
li x24, 69632
li x25, 81920
li x5, 8
vsetvli x6, x5, e16, m1
li x11, 0
li x12, 16
L1:
vle16.v v1, (x23)
vle16.v v2, (x24)
vsub.vv v3, v1, v2
vrsub.vx v4, v3, x0
vmax.vv v5, v3, v4
vse16.v v5, (x25)
addi x23, x23, 16
addi x24, x24, 16
addi x25, x25, 16
addi x11, x11, 1
blt x11, x12, L1
li x30, 0
li x31, 0
li x29, 0
li x19, 81920
# check vabd[0] = 1
lhu x21, 0(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok1
addi x31, x31, 1
mv x29, x30
ok1:
# check vabd[1] = 1
lhu x21, 2(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok2
addi x31, x31, 1
mv x29, x30
ok2:
# check vabd[2] = 1
lhu x21, 4(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok3
addi x31, x31, 1
mv x29, x30
ok3:
# check vabd[3] = 4
lhu x21, 6(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok4
addi x31, x31, 1
mv x29, x30
ok4:
# check vabd[4] = 4
lhu x21, 8(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok5
addi x31, x31, 1
mv x29, x30
ok5:
# check vabd[5] = 2
lhu x21, 10(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok6
addi x31, x31, 1
mv x29, x30
ok6:
# check vabd[6] = 4
lhu x21, 12(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok7
addi x31, x31, 1
mv x29, x30
ok7:
# check vabd[7] = 2
lhu x21, 14(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok8
addi x31, x31, 1
mv x29, x30
ok8:
# check vabd[8] = 0
lhu x21, 16(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok9
addi x31, x31, 1
mv x29, x30
ok9:
# check vabd[9] = 3
lhu x21, 18(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok10
addi x31, x31, 1
mv x29, x30
ok10:
# check vabd[10] = 1
lhu x21, 20(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok11
addi x31, x31, 1
mv x29, x30
ok11:
# check vabd[11] = 1
lhu x21, 22(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok12
addi x31, x31, 1
mv x29, x30
ok12:
# check vabd[12] = 5
lhu x21, 24(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok13
addi x31, x31, 1
mv x29, x30
ok13:
# check vabd[13] = 2
lhu x21, 26(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok14
addi x31, x31, 1
mv x29, x30
ok14:
# check vabd[14] = 2
lhu x21, 28(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok15
addi x31, x31, 1
mv x29, x30
ok15:
# check vabd[15] = 0
lhu x21, 30(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok16
addi x31, x31, 1
mv x29, x30
ok16:
# check vabd[16] = 4
lhu x21, 32(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok17
addi x31, x31, 1
mv x29, x30
ok17:
# check vabd[17] = 2
lhu x21, 34(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok18
addi x31, x31, 1
mv x29, x30
ok18:
# check vabd[18] = 4
lhu x21, 36(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok19
addi x31, x31, 1
mv x29, x30
ok19:
# check vabd[19] = 0
lhu x21, 38(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok20
addi x31, x31, 1
mv x29, x30
ok20:
# check vabd[20] = 3
lhu x21, 40(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok21
addi x31, x31, 1
mv x29, x30
ok21:
# check vabd[21] = 3
lhu x21, 42(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok22
addi x31, x31, 1
mv x29, x30
ok22:
# check vabd[22] = 1
lhu x21, 44(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok23
addi x31, x31, 1
mv x29, x30
ok23:
# check vabd[23] = 4
lhu x21, 46(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok24
addi x31, x31, 1
mv x29, x30
ok24:
# check vabd[24] = 1
lhu x21, 48(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok25
addi x31, x31, 1
mv x29, x30
ok25:
# check vabd[25] = 172
lhu x21, 50(x19)
li x22, 172
addi x30, x30, 1
beq x21, x22, ok26
addi x31, x31, 1
mv x29, x30
ok26:
# check vabd[26] = 164
lhu x21, 52(x19)
li x22, 164
addi x30, x30, 1
beq x21, x22, ok27
addi x31, x31, 1
mv x29, x30
ok27:
# check vabd[27] = 165
lhu x21, 54(x19)
li x22, 165
addi x30, x30, 1
beq x21, x22, ok28
addi x31, x31, 1
mv x29, x30
ok28:
# check vabd[28] = 2
lhu x21, 56(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok29
addi x31, x31, 1
mv x29, x30
ok29:
# check vabd[29] = 1
lhu x21, 58(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok30
addi x31, x31, 1
mv x29, x30
ok30:
# check vabd[30] = 1
lhu x21, 60(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok31
addi x31, x31, 1
mv x29, x30
ok31:
# check vabd[31] = 2
lhu x21, 62(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok32
addi x31, x31, 1
mv x29, x30
ok32:
# check vabd[32] = 3
lhu x21, 64(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok33
addi x31, x31, 1
mv x29, x30
ok33:
# check vabd[33] = 165
lhu x21, 66(x19)
li x22, 165
addi x30, x30, 1
beq x21, x22, ok34
addi x31, x31, 1
mv x29, x30
ok34:
# check vabd[34] = 164
lhu x21, 68(x19)
li x22, 164
addi x30, x30, 1
beq x21, x22, ok35
addi x31, x31, 1
mv x29, x30
ok35:
# check vabd[35] = 166
lhu x21, 70(x19)
li x22, 166
addi x30, x30, 1
beq x21, x22, ok36
addi x31, x31, 1
mv x29, x30
ok36:
# check vabd[36] = 2
lhu x21, 72(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok37
addi x31, x31, 1
mv x29, x30
ok37:
# check vabd[37] = 2
lhu x21, 74(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok38
addi x31, x31, 1
mv x29, x30
ok38:
# check vabd[38] = 3
lhu x21, 76(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok39
addi x31, x31, 1
mv x29, x30
ok39:
# check vabd[39] = 1
lhu x21, 78(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok40
addi x31, x31, 1
mv x29, x30
ok40:
# check vabd[40] = 1
lhu x21, 80(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok41
addi x31, x31, 1
mv x29, x30
ok41:
# check vabd[41] = 161
lhu x21, 82(x19)
li x22, 161
addi x30, x30, 1
beq x21, x22, ok42
addi x31, x31, 1
mv x29, x30
ok42:
# check vabd[42] = 165
lhu x21, 84(x19)
li x22, 165
addi x30, x30, 1
beq x21, x22, ok43
addi x31, x31, 1
mv x29, x30
ok43:
# check vabd[43] = 163
lhu x21, 86(x19)
li x22, 163
addi x30, x30, 1
beq x21, x22, ok44
addi x31, x31, 1
mv x29, x30
ok44:
# check vabd[44] = 4
lhu x21, 88(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok45
addi x31, x31, 1
mv x29, x30
ok45:
# check vabd[45] = 1
lhu x21, 90(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok46
addi x31, x31, 1
mv x29, x30
ok46:
# check vabd[46] = 2
lhu x21, 92(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok47
addi x31, x31, 1
mv x29, x30
ok47:
# check vabd[47] = 1
lhu x21, 94(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok48
addi x31, x31, 1
mv x29, x30
ok48:
# check vabd[48] = 2
lhu x21, 96(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok49
addi x31, x31, 1
mv x29, x30
ok49:
# check vabd[49] = 5
lhu x21, 98(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok50
addi x31, x31, 1
mv x29, x30
ok50:
# check vabd[50] = 4
lhu x21, 100(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok51
addi x31, x31, 1
mv x29, x30
ok51:
# check vabd[51] = 2
lhu x21, 102(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok52
addi x31, x31, 1
mv x29, x30
ok52:
# check vabd[52] = 3
lhu x21, 104(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok53
addi x31, x31, 1
mv x29, x30
ok53:
# check vabd[53] = 1
lhu x21, 106(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok54
addi x31, x31, 1
mv x29, x30
ok54:
# check vabd[54] = 0
lhu x21, 108(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok55
addi x31, x31, 1
mv x29, x30
ok55:
# check vabd[55] = 2
lhu x21, 110(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok56
addi x31, x31, 1
mv x29, x30
ok56:
# check vabd[56] = 0
lhu x21, 112(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok57
addi x31, x31, 1
mv x29, x30
ok57:
# check vabd[57] = 1
lhu x21, 114(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok58
addi x31, x31, 1
mv x29, x30
ok58:
# check vabd[58] = 0
lhu x21, 116(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok59
addi x31, x31, 1
mv x29, x30
ok59:
# check vabd[59] = 3
lhu x21, 118(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok60
addi x31, x31, 1
mv x29, x30
ok60:
# check vabd[60] = 4
lhu x21, 120(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok61
addi x31, x31, 1
mv x29, x30
ok61:
# check vabd[61] = 0
lhu x21, 122(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok62
addi x31, x31, 1
mv x29, x30
ok62:
# check vabd[62] = 6
lhu x21, 124(x19)
li x22, 6
addi x30, x30, 1
beq x21, x22, ok63
addi x31, x31, 1
mv x29, x30
ok63:
# check vabd[63] = 1
lhu x21, 126(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok64
addi x31, x31, 1
mv x29, x30
ok64:
# check vabd[64] = 0
lhu x21, 128(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok65
addi x31, x31, 1
mv x29, x30
ok65:
# check vabd[65] = 6
lhu x21, 130(x19)
li x22, 6
addi x30, x30, 1
beq x21, x22, ok66
addi x31, x31, 1
mv x29, x30
ok66:
# check vabd[66] = 3
lhu x21, 132(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok67
addi x31, x31, 1
mv x29, x30
ok67:
# check vabd[67] = 5
lhu x21, 134(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok68
addi x31, x31, 1
mv x29, x30
ok68:
# check vabd[68] = 1
lhu x21, 136(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok69
addi x31, x31, 1
mv x29, x30
ok69:
# check vabd[69] = 1
lhu x21, 138(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok70
addi x31, x31, 1
mv x29, x30
ok70:
# check vabd[70] = 2
lhu x21, 140(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok71
addi x31, x31, 1
mv x29, x30
ok71:
# check vabd[71] = 5
lhu x21, 142(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok72
addi x31, x31, 1
mv x29, x30
ok72:
# check vabd[72] = 2
lhu x21, 144(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok73
addi x31, x31, 1
mv x29, x30
ok73:
# check vabd[73] = 1
lhu x21, 146(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok74
addi x31, x31, 1
mv x29, x30
ok74:
# check vabd[74] = 4
lhu x21, 148(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok75
addi x31, x31, 1
mv x29, x30
ok75:
# check vabd[75] = 4
lhu x21, 150(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok76
addi x31, x31, 1
mv x29, x30
ok76:
# check vabd[76] = 195
lhu x21, 152(x19)
li x22, 195
addi x30, x30, 1
beq x21, x22, ok77
addi x31, x31, 1
mv x29, x30
ok77:
# check vabd[77] = 205
lhu x21, 154(x19)
li x22, 205
addi x30, x30, 1
beq x21, x22, ok78
addi x31, x31, 1
mv x29, x30
ok78:
# check vabd[78] = 146
lhu x21, 156(x19)
li x22, 146
addi x30, x30, 1
beq x21, x22, ok79
addi x31, x31, 1
mv x29, x30
ok79:
# check vabd[79] = 3
lhu x21, 158(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok80
addi x31, x31, 1
mv x29, x30
ok80:
# check vabd[80] = 5
lhu x21, 160(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok81
addi x31, x31, 1
mv x29, x30
ok81:
# check vabd[81] = 1
lhu x21, 162(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok82
addi x31, x31, 1
mv x29, x30
ok82:
# check vabd[82] = 5
lhu x21, 164(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok83
addi x31, x31, 1
mv x29, x30
ok83:
# check vabd[83] = 4
lhu x21, 166(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok84
addi x31, x31, 1
mv x29, x30
ok84:
# check vabd[84] = 225
lhu x21, 168(x19)
li x22, 225
addi x30, x30, 1
beq x21, x22, ok85
addi x31, x31, 1
mv x29, x30
ok85:
# check vabd[85] = 202
lhu x21, 170(x19)
li x22, 202
addi x30, x30, 1
beq x21, x22, ok86
addi x31, x31, 1
mv x29, x30
ok86:
# check vabd[86] = 198
lhu x21, 172(x19)
li x22, 198
addi x30, x30, 1
beq x21, x22, ok87
addi x31, x31, 1
mv x29, x30
ok87:
# check vabd[87] = 3
lhu x21, 174(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok88
addi x31, x31, 1
mv x29, x30
ok88:
# check vabd[88] = 1
lhu x21, 176(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok89
addi x31, x31, 1
mv x29, x30
ok89:
# check vabd[89] = 6
lhu x21, 178(x19)
li x22, 6
addi x30, x30, 1
beq x21, x22, ok90
addi x31, x31, 1
mv x29, x30
ok90:
# check vabd[90] = 1
lhu x21, 180(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok91
addi x31, x31, 1
mv x29, x30
ok91:
# check vabd[91] = 5
lhu x21, 182(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok92
addi x31, x31, 1
mv x29, x30
ok92:
# check vabd[92] = 217
lhu x21, 184(x19)
li x22, 217
addi x30, x30, 1
beq x21, x22, ok93
addi x31, x31, 1
mv x29, x30
ok93:
# check vabd[93] = 205
lhu x21, 186(x19)
li x22, 205
addi x30, x30, 1
beq x21, x22, ok94
addi x31, x31, 1
mv x29, x30
ok94:
# check vabd[94] = 194
lhu x21, 188(x19)
li x22, 194
addi x30, x30, 1
beq x21, x22, ok95
addi x31, x31, 1
mv x29, x30
ok95:
# check vabd[95] = 3
lhu x21, 190(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok96
addi x31, x31, 1
mv x29, x30
ok96:
# check vabd[96] = 1
lhu x21, 192(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok97
addi x31, x31, 1
mv x29, x30
ok97:
# check vabd[97] = 0
lhu x21, 194(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok98
addi x31, x31, 1
mv x29, x30
ok98:
# check vabd[98] = 1
lhu x21, 196(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok99
addi x31, x31, 1
mv x29, x30
ok99:
# check vabd[99] = 3
lhu x21, 198(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok100
addi x31, x31, 1
mv x29, x30
ok100:
# check vabd[100] = 3
lhu x21, 200(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok101
addi x31, x31, 1
mv x29, x30
ok101:
# check vabd[101] = 1
lhu x21, 202(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok102
addi x31, x31, 1
mv x29, x30
ok102:
# check vabd[102] = 4
lhu x21, 204(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok103
addi x31, x31, 1
mv x29, x30
ok103:
# check vabd[103] = 5
lhu x21, 206(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok104
addi x31, x31, 1
mv x29, x30
ok104:
# check vabd[104] = 5
lhu x21, 208(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok105
addi x31, x31, 1
mv x29, x30
ok105:
# check vabd[105] = 1
lhu x21, 210(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok106
addi x31, x31, 1
mv x29, x30
ok106:
# check vabd[106] = 1
lhu x21, 212(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok107
addi x31, x31, 1
mv x29, x30
ok107:
# check vabd[107] = 6
lhu x21, 214(x19)
li x22, 6
addi x30, x30, 1
beq x21, x22, ok108
addi x31, x31, 1
mv x29, x30
ok108:
# check vabd[108] = 3
lhu x21, 216(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok109
addi x31, x31, 1
mv x29, x30
ok109:
# check vabd[109] = 0
lhu x21, 218(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok110
addi x31, x31, 1
mv x29, x30
ok110:
# check vabd[110] = 1
lhu x21, 220(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok111
addi x31, x31, 1
mv x29, x30
ok111:
# check vabd[111] = 0
lhu x21, 222(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok112
addi x31, x31, 1
mv x29, x30
ok112:
# check vabd[112] = 4
lhu x21, 224(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok113
addi x31, x31, 1
mv x29, x30
ok113:
# check vabd[113] = 5
lhu x21, 226(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok114
addi x31, x31, 1
mv x29, x30
ok114:
# check vabd[114] = 0
lhu x21, 228(x19)
li x22, 0
addi x30, x30, 1
beq x21, x22, ok115
addi x31, x31, 1
mv x29, x30
ok115:
# check vabd[115] = 4
lhu x21, 230(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok116
addi x31, x31, 1
mv x29, x30
ok116:
# check vabd[116] = 2
lhu x21, 232(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok117
addi x31, x31, 1
mv x29, x30
ok117:
# check vabd[117] = 4
lhu x21, 234(x19)
li x22, 4
addi x30, x30, 1
beq x21, x22, ok118
addi x31, x31, 1
mv x29, x30
ok118:
# check vabd[118] = 5
lhu x21, 236(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok119
addi x31, x31, 1
mv x29, x30
ok119:
# check vabd[119] = 2
lhu x21, 238(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok120
addi x31, x31, 1
mv x29, x30
ok120:
# check vabd[120] = 3
lhu x21, 240(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok121
addi x31, x31, 1
mv x29, x30
ok121:
# check vabd[121] = 1
lhu x21, 242(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok122
addi x31, x31, 1
mv x29, x30
ok122:
# check vabd[122] = 1
lhu x21, 244(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok123
addi x31, x31, 1
mv x29, x30
ok123:
# check vabd[123] = 5
lhu x21, 246(x19)
li x22, 5
addi x30, x30, 1
beq x21, x22, ok124
addi x31, x31, 1
mv x29, x30
ok124:
# check vabd[124] = 1
lhu x21, 248(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok125
addi x31, x31, 1
mv x29, x30
ok125:
# check vabd[125] = 2
lhu x21, 250(x19)
li x22, 2
addi x30, x30, 1
beq x21, x22, ok126
addi x31, x31, 1
mv x29, x30
ok126:
# check vabd[126] = 1
lhu x21, 252(x19)
li x22, 1
addi x30, x30, 1
beq x21, x22, ok127
addi x31, x31, 1
mv x29, x30
ok127:
# check vabd[127] = 3
lhu x21, 254(x19)
li x22, 3
addi x30, x30, 1
beq x21, x22, ok128
addi x31, x31, 1
mv x29, x30
ok128:
