# vrgb2y - Colour to grey (first step of a vision pipeline) [standard]
# RGB 8x16 picture stored as three planes. Grey = (77R + 150G + 29B) >> 8, 8 pixels per instruction.
# Source picture: synthetic scene (sky, red house, door, sun, grass)
.text
li x19, 65536
li x20, 91
sh x20, 0(x19)
li x20, 86
sh x20, 2(x19)
li x20, 95
sh x20, 4(x19)
li x20, 93
sh x20, 6(x19)
li x20, 88
sh x20, 8(x19)
li x20, 87
sh x20, 10(x19)
li x20, 95
sh x20, 12(x19)
li x20, 90
sh x20, 14(x19)
li x20, 102
sh x20, 16(x19)
li x20, 101
sh x20, 18(x19)
li x20, 102
sh x20, 20(x19)
li x20, 94
sh x20, 22(x19)
li x20, 98
sh x20, 24(x19)
li x20, 93
sh x20, 26(x19)
li x20, 255
sh x20, 28(x19)
li x20, 255
sh x20, 30(x19)
li x20, 104
sh x20, 32(x19)
li x20, 102
sh x20, 34(x19)
li x20, 103
sh x20, 36(x19)
li x20, 105
sh x20, 38(x19)
li x20, 108
sh x20, 40(x19)
li x20, 106
sh x20, 42(x19)
li x20, 252
sh x20, 44(x19)
li x20, 253
sh x20, 46(x19)
li x20, 112
sh x20, 48(x19)
li x20, 115
sh x20, 50(x19)
li x20, 109
sh x20, 52(x19)
li x20, 112
sh x20, 54(x19)
li x20, 105
sh x20, 56(x19)
li x20, 115
sh x20, 58(x19)
li x20, 116
sh x20, 60(x19)
li x20, 107
sh x20, 62(x19)
li x20, 121
sh x20, 64(x19)
li x20, 122
sh x20, 66(x19)
li x20, 121
sh x20, 68(x19)
li x20, 117
sh x20, 70(x19)
li x20, 121
sh x20, 72(x19)
li x20, 120
sh x20, 74(x19)
li x20, 112
sh x20, 76(x19)
li x20, 118
sh x20, 78(x19)
li x20, 120
sh x20, 80(x19)
li x20, 123
sh x20, 82(x19)
li x20, 117
sh x20, 84(x19)
li x20, 129
sh x20, 86(x19)
li x20, 122
sh x20, 88(x19)
li x20, 127
sh x20, 90(x19)
li x20, 123
sh x20, 92(x19)
li x20, 124
sh x20, 94(x19)
li x20, 125
sh x20, 96(x19)
li x20, 205
sh x20, 98(x19)
li x20, 205
sh x20, 100(x19)
li x20, 196
sh x20, 102(x19)
li x20, 206
sh x20, 104(x19)
li x20, 199
sh x20, 106(x19)
li x20, 130
sh x20, 108(x19)
li x20, 129
sh x20, 110(x19)
li x20, 135
sh x20, 112(x19)
li x20, 206
sh x20, 114(x19)
li x20, 197
sh x20, 116(x19)
li x20, 199
sh x20, 118(x19)
li x20, 200
sh x20, 120(x19)
li x20, 200
sh x20, 122(x19)
li x20, 135
sh x20, 124(x19)
li x20, 139
sh x20, 126(x19)
li x20, 140
sh x20, 128(x19)
li x20, 200
sh x20, 130(x19)
li x20, 197
sh x20, 132(x19)
li x20, 197
sh x20, 134(x19)
li x20, 194
sh x20, 136(x19)
li x20, 205
sh x20, 138(x19)
li x20, 140
sh x20, 140(x19)
li x20, 149
sh x20, 142(x19)
li x20, 144
sh x20, 144(x19)
li x20, 198
sh x20, 146(x19)
li x20, 202
sh x20, 148(x19)
li x20, 199
sh x20, 150(x19)
li x20, 206
sh x20, 152(x19)
li x20, 203
sh x20, 154(x19)
li x20, 156
sh x20, 156(x19)
li x20, 155
sh x20, 158(x19)
li x20, 40
sh x20, 160(x19)
li x20, 203
sh x20, 162(x19)
li x20, 195
sh x20, 164(x19)
li x20, 59
sh x20, 166(x19)
li x20, 64
sh x20, 168(x19)
li x20, 203
sh x20, 170(x19)
li x20, 46
sh x20, 172(x19)
li x20, 37
sh x20, 174(x19)
li x20, 37
sh x20, 176(x19)
li x20, 201
sh x20, 178(x19)
li x20, 199
sh x20, 180(x19)
li x20, 56
sh x20, 182(x19)
li x20, 57
sh x20, 184(x19)
li x20, 199
sh x20, 186(x19)
li x20, 41
sh x20, 188(x19)
li x20, 43
sh x20, 190(x19)
li x20, 44
sh x20, 192(x19)
li x20, 196
sh x20, 194(x19)
li x20, 198
sh x20, 196(x19)
li x20, 60
sh x20, 198(x19)
li x20, 63
sh x20, 200(x19)
li x20, 199
sh x20, 202(x19)
li x20, 39
sh x20, 204(x19)
li x20, 45
sh x20, 206(x19)
li x20, 45
sh x20, 208(x19)
li x20, 41
sh x20, 210(x19)
li x20, 36
sh x20, 212(x19)
li x20, 44
sh x20, 214(x19)
li x20, 45
sh x20, 216(x19)
li x20, 46
sh x20, 218(x19)
li x20, 36
sh x20, 220(x19)
li x20, 39
sh x20, 222(x19)
li x20, 37
sh x20, 224(x19)
li x20, 43
sh x20, 226(x19)
li x20, 44
sh x20, 228(x19)
li x20, 35
sh x20, 230(x19)
li x20, 35
sh x20, 232(x19)
li x20, 36
sh x20, 234(x19)
li x20, 34
sh x20, 236(x19)
li x20, 36
sh x20, 238(x19)
li x20, 41
sh x20, 240(x19)
li x20, 45
sh x20, 242(x19)
li x20, 37
sh x20, 244(x19)
li x20, 39
sh x20, 246(x19)
li x20, 37
sh x20, 248(x19)
li x20, 35
sh x20, 250(x19)
li x20, 37
sh x20, 252(x19)
li x20, 46
sh x20, 254(x19)
li x19, 65792
li x20, 138
sh x20, 0(x19)
li x20, 137
sh x20, 2(x19)
li x20, 145
sh x20, 4(x19)
li x20, 141
sh x20, 6(x19)
li x20, 143
sh x20, 8(x19)
li x20, 138
sh x20, 10(x19)
li x20, 141
sh x20, 12(x19)
li x20, 142
sh x20, 14(x19)
li x20, 146
sh x20, 16(x19)
li x20, 150
sh x20, 18(x19)
li x20, 146
sh x20, 20(x19)
li x20, 143
sh x20, 22(x19)
li x20, 141
sh x20, 24(x19)
li x20, 144
sh x20, 26(x19)
li x20, 218
sh x20, 28(x19)
li x20, 218
sh x20, 30(x19)
li x20, 149
sh x20, 32(x19)
li x20, 156
sh x20, 34(x19)
li x20, 157
sh x20, 36(x19)
li x20, 158
sh x20, 38(x19)
li x20, 151
sh x20, 40(x19)
li x20, 155
sh x20, 42(x19)
li x20, 215
sh x20, 44(x19)
li x20, 221
sh x20, 46(x19)
li x20, 157
sh x20, 48(x19)
li x20, 157
sh x20, 50(x19)
li x20, 166
sh x20, 52(x19)
li x20, 160
sh x20, 54(x19)
li x20, 156
sh x20, 56(x19)
li x20, 162
sh x20, 58(x19)
li x20, 157
sh x20, 60(x19)
li x20, 159
sh x20, 62(x19)
li x20, 165
sh x20, 64(x19)
li x20, 172
sh x20, 66(x19)
li x20, 171
sh x20, 68(x19)
li x20, 172
sh x20, 70(x19)
li x20, 160
sh x20, 72(x19)
li x20, 169
sh x20, 74(x19)
li x20, 170
sh x20, 76(x19)
li x20, 168
sh x20, 78(x19)
li x20, 173
sh x20, 80(x19)
li x20, 178
sh x20, 82(x19)
li x20, 178
sh x20, 84(x19)
li x20, 177
sh x20, 86(x19)
li x20, 168
sh x20, 88(x19)
li x20, 168
sh x20, 90(x19)
li x20, 170
sh x20, 92(x19)
li x20, 167
sh x20, 94(x19)
li x20, 182
sh x20, 96(x19)
li x20, 36
sh x20, 98(x19)
li x20, 37
sh x20, 100(x19)
li x20, 44
sh x20, 102(x19)
li x20, 43
sh x20, 104(x19)
li x20, 35
sh x20, 106(x19)
li x20, 182
sh x20, 108(x19)
li x20, 176
sh x20, 110(x19)
li x20, 183
sh x20, 112(x19)
li x20, 41
sh x20, 114(x19)
li x20, 43
sh x20, 116(x19)
li x20, 46
sh x20, 118(x19)
li x20, 45
sh x20, 120(x19)
li x20, 36
sh x20, 122(x19)
li x20, 182
sh x20, 124(x19)
li x20, 181
sh x20, 126(x19)
li x20, 189
sh x20, 128(x19)
li x20, 43
sh x20, 130(x19)
li x20, 35
sh x20, 132(x19)
li x20, 46
sh x20, 134(x19)
li x20, 43
sh x20, 136(x19)
li x20, 42
sh x20, 138(x19)
li x20, 199
sh x20, 140(x19)
li x20, 196
sh x20, 142(x19)
li x20, 204
sh x20, 144(x19)
li x20, 34
sh x20, 146(x19)
li x20, 43
sh x20, 148(x19)
li x20, 35
sh x20, 150(x19)
li x20, 42
sh x20, 152(x19)
li x20, 36
sh x20, 154(x19)
li x20, 202
sh x20, 156(x19)
li x20, 205
sh x20, 158(x19)
li x20, 139
sh x20, 160(x19)
li x20, 34
sh x20, 162(x19)
li x20, 35
sh x20, 164(x19)
li x20, 38
sh x20, 166(x19)
li x20, 34
sh x20, 168(x19)
li x20, 36
sh x20, 170(x19)
li x20, 134
sh x20, 172(x19)
li x20, 135
sh x20, 174(x19)
li x20, 144
sh x20, 176(x19)
li x20, 43
sh x20, 178(x19)
li x20, 44
sh x20, 180(x19)
li x20, 43
sh x20, 182(x19)
li x20, 45
sh x20, 184(x19)
li x20, 37
sh x20, 186(x19)
li x20, 143
sh x20, 188(x19)
li x20, 137
sh x20, 190(x19)
li x20, 144
sh x20, 192(x19)
li x20, 37
sh x20, 194(x19)
li x20, 41
sh x20, 196(x19)
li x20, 36
sh x20, 198(x19)
li x20, 41
sh x20, 200(x19)
li x20, 39
sh x20, 202(x19)
li x20, 138
sh x20, 204(x19)
li x20, 145
sh x20, 206(x19)
li x20, 141
sh x20, 208(x19)
li x20, 144
sh x20, 210(x19)
li x20, 141
sh x20, 212(x19)
li x20, 145
sh x20, 214(x19)
li x20, 146
sh x20, 216(x19)
li x20, 137
sh x20, 218(x19)
li x20, 140
sh x20, 220(x19)
li x20, 143
sh x20, 222(x19)
li x20, 141
sh x20, 224(x19)
li x20, 140
sh x20, 226(x19)
li x20, 143
sh x20, 228(x19)
li x20, 145
sh x20, 230(x19)
li x20, 136
sh x20, 232(x19)
li x20, 137
sh x20, 234(x19)
li x20, 136
sh x20, 236(x19)
li x20, 138
sh x20, 238(x19)
li x20, 140
sh x20, 240(x19)
li x20, 137
sh x20, 242(x19)
li x20, 146
sh x20, 244(x19)
li x20, 136
sh x20, 246(x19)
li x20, 139
sh x20, 248(x19)
li x20, 141
sh x20, 250(x19)
li x20, 144
sh x20, 252(x19)
li x20, 134
sh x20, 254(x19)
li x19, 66048
li x20, 230
sh x20, 0(x19)
li x20, 234
sh x20, 2(x19)
li x20, 239
sh x20, 4(x19)
li x20, 229
sh x20, 6(x19)
li x20, 241
sh x20, 8(x19)
li x20, 232
sh x20, 10(x19)
li x20, 241
sh x20, 12(x19)
li x20, 237
sh x20, 14(x19)
li x20, 237
sh x20, 16(x19)
li x20, 241
sh x20, 18(x19)
li x20, 231
sh x20, 20(x19)
li x20, 234
sh x20, 22(x19)
li x20, 240
sh x20, 24(x19)
li x20, 238
sh x20, 26(x19)
li x20, 42
sh x20, 28(x19)
li x20, 41
sh x20, 30(x19)
li x20, 241
sh x20, 32(x19)
li x20, 245
sh x20, 34(x19)
li x20, 233
sh x20, 36(x19)
li x20, 239
sh x20, 38(x19)
li x20, 238
sh x20, 40(x19)
li x20, 233
sh x20, 42(x19)
li x20, 42
sh x20, 44(x19)
li x20, 39
sh x20, 46(x19)
li x20, 243
sh x20, 48(x19)
li x20, 239
sh x20, 50(x19)
li x20, 245
sh x20, 52(x19)
li x20, 246
sh x20, 54(x19)
li x20, 237
sh x20, 56(x19)
li x20, 238
sh x20, 58(x19)
li x20, 244
sh x20, 60(x19)
li x20, 236
sh x20, 62(x19)
li x20, 249
sh x20, 64(x19)
li x20, 243
sh x20, 66(x19)
li x20, 238
sh x20, 68(x19)
li x20, 239
sh x20, 70(x19)
li x20, 239
sh x20, 72(x19)
li x20, 237
sh x20, 74(x19)
li x20, 242
sh x20, 76(x19)
li x20, 241
sh x20, 78(x19)
li x20, 244
sh x20, 80(x19)
li x20, 247
sh x20, 82(x19)
li x20, 242
sh x20, 84(x19)
li x20, 245
sh x20, 86(x19)
li x20, 247
sh x20, 88(x19)
li x20, 246
sh x20, 90(x19)
li x20, 247
sh x20, 92(x19)
li x20, 249
sh x20, 94(x19)
li x20, 247
sh x20, 96(x19)
li x20, 36
sh x20, 98(x19)
li x20, 34
sh x20, 100(x19)
li x20, 46
sh x20, 102(x19)
li x20, 35
sh x20, 104(x19)
li x20, 35
sh x20, 106(x19)
li x20, 247
sh x20, 108(x19)
li x20, 248
sh x20, 110(x19)
li x20, 254
sh x20, 112(x19)
li x20, 36
sh x20, 114(x19)
li x20, 42
sh x20, 116(x19)
li x20, 45
sh x20, 118(x19)
li x20, 35
sh x20, 120(x19)
li x20, 34
sh x20, 122(x19)
li x20, 254
sh x20, 124(x19)
li x20, 250
sh x20, 126(x19)
li x20, 246
sh x20, 128(x19)
li x20, 46
sh x20, 130(x19)
li x20, 38
sh x20, 132(x19)
li x20, 37
sh x20, 134(x19)
li x20, 35
sh x20, 136(x19)
li x20, 39
sh x20, 138(x19)
li x20, 254
sh x20, 140(x19)
li x20, 255
sh x20, 142(x19)
li x20, 251
sh x20, 144(x19)
li x20, 37
sh x20, 146(x19)
li x20, 43
sh x20, 148(x19)
li x20, 43
sh x20, 150(x19)
li x20, 35
sh x20, 152(x19)
li x20, 40
sh x20, 154(x19)
li x20, 250
sh x20, 156(x19)
li x20, 255
sh x20, 158(x19)
li x20, 55
sh x20, 160(x19)
li x20, 45
sh x20, 162(x19)
li x20, 38
sh x20, 164(x19)
li x20, 30
sh x20, 166(x19)
li x20, 32
sh x20, 168(x19)
li x20, 36
sh x20, 170(x19)
li x20, 56
sh x20, 172(x19)
li x20, 47
sh x20, 174(x19)
li x20, 44
sh x20, 176(x19)
li x20, 42
sh x20, 178(x19)
li x20, 35
sh x20, 180(x19)
li x20, 27
sh x20, 182(x19)
li x20, 30
sh x20, 184(x19)
li x20, 42
sh x20, 186(x19)
li x20, 53
sh x20, 188(x19)
li x20, 50
sh x20, 190(x19)
li x20, 51
sh x20, 192(x19)
li x20, 43
sh x20, 194(x19)
li x20, 46
sh x20, 196(x19)
li x20, 26
sh x20, 198(x19)
li x20, 34
sh x20, 200(x19)
li x20, 37
sh x20, 202(x19)
li x20, 52
sh x20, 204(x19)
li x20, 56
sh x20, 206(x19)
li x20, 48
sh x20, 208(x19)
li x20, 48
sh x20, 210(x19)
li x20, 53
sh x20, 212(x19)
li x20, 49
sh x20, 214(x19)
li x20, 51
sh x20, 216(x19)
li x20, 54
sh x20, 218(x19)
li x20, 45
sh x20, 220(x19)
li x20, 50
sh x20, 222(x19)
li x20, 50
sh x20, 224(x19)
li x20, 56
sh x20, 226(x19)
li x20, 48
sh x20, 228(x19)
li x20, 49
sh x20, 230(x19)
li x20, 52
sh x20, 232(x19)
li x20, 52
sh x20, 234(x19)
li x20, 47
sh x20, 236(x19)
li x20, 47
sh x20, 238(x19)
li x20, 56
sh x20, 240(x19)
li x20, 56
sh x20, 242(x19)
li x20, 49
sh x20, 244(x19)
li x20, 47
sh x20, 246(x19)
li x20, 50
sh x20, 248(x19)
li x20, 56
sh x20, 250(x19)
li x20, 51
sh x20, 252(x19)
li x20, 53
sh x20, 254(x19)
li x23, 65536
li x24, 65792
li x26, 66048
li x25, 81920
li x5, 8
vsetvli x6, x5, e16, m1
li x7, 77
li x8, 150
li x9, 29
li x11, 0
li x12, 16
L1:
vle16.v v2, (x23)
vle16.v v3, (x24)
vle16.v v4, (x26)
vmul.vx v6, v2, x7
vmul.vx v7, v3, x8
vmul.vx v8, v4, x9
vadd.vv v6, v6, v7
vadd.vv v6, v6, v8
vsrl.vi v6, v6, 8
vse16.v v6, (x25)
addi x23, x23, 16
addi x24, x24, 16
addi x26, x26, 16
addi x25, x25, 16
addi x11, x11, 1
blt x11, x12, L1
li x30, 0
li x31, 0
li x29, 0
li x19, 81920
# check vrgb2y[0] = 134
lhu x21, 0(x19)
li x22, 134
addi x30, x30, 1
beq x21, x22, ok1
addi x31, x31, 1
mv x29, x30
ok1:
# check vrgb2y[1] = 132
lhu x21, 2(x19)
li x22, 132
addi x30, x30, 1
beq x21, x22, ok2
addi x31, x31, 1
mv x29, x30
ok2:
# check vrgb2y[2] = 140
lhu x21, 4(x19)
li x22, 140
addi x30, x30, 1
beq x21, x22, ok3
addi x31, x31, 1
mv x29, x30
ok3:
# check vrgb2y[3] = 136
lhu x21, 6(x19)
li x22, 136
addi x30, x30, 1
beq x21, x22, ok4
addi x31, x31, 1
mv x29, x30
ok4:
# check vrgb2y[4] = 137
lhu x21, 8(x19)
li x22, 137
addi x30, x30, 1
beq x21, x22, ok5
addi x31, x31, 1
mv x29, x30
ok5:
# check vrgb2y[5] = 133
lhu x21, 10(x19)
li x22, 133
addi x30, x30, 1
beq x21, x22, ok6
addi x31, x31, 1
mv x29, x30
ok6:
# check vrgb2y[6] = 138
lhu x21, 12(x19)
li x22, 138
addi x30, x30, 1
beq x21, x22, ok7
addi x31, x31, 1
mv x29, x30
ok7:
# check vrgb2y[7] = 137
lhu x21, 14(x19)
li x22, 137
addi x30, x30, 1
beq x21, x22, ok8
addi x31, x31, 1
mv x29, x30
ok8:
# check vrgb2y[8] = 143
lhu x21, 16(x19)
li x22, 143
addi x30, x30, 1
beq x21, x22, ok9
addi x31, x31, 1
mv x29, x30
ok9:
# check vrgb2y[9] = 145
lhu x21, 18(x19)
li x22, 145
addi x30, x30, 1
beq x21, x22, ok10
addi x31, x31, 1
mv x29, x30
ok10:
# check vrgb2y[10] = 142
lhu x21, 20(x19)
li x22, 142
addi x30, x30, 1
beq x21, x22, ok11
addi x31, x31, 1
mv x29, x30
ok11:
# check vrgb2y[11] = 138
lhu x21, 22(x19)
li x22, 138
addi x30, x30, 1
beq x21, x22, ok12
addi x31, x31, 1
mv x29, x30
ok12:
# check vrgb2y[12] = 139
lhu x21, 24(x19)
li x22, 139
addi x30, x30, 1
beq x21, x22, ok13
addi x31, x31, 1
mv x29, x30
ok13:
# check vrgb2y[13] = 139
lhu x21, 26(x19)
li x22, 139
addi x30, x30, 1
beq x21, x22, ok14
addi x31, x31, 1
mv x29, x30
ok14:
# check vrgb2y[14] = 209
lhu x21, 28(x19)
li x22, 209
addi x30, x30, 1
beq x21, x22, ok15
addi x31, x31, 1
mv x29, x30
ok15:
# check vrgb2y[15] = 209
lhu x21, 30(x19)
li x22, 209
addi x30, x30, 1
beq x21, x22, ok16
addi x31, x31, 1
mv x29, x30
ok16:
# check vrgb2y[16] = 145
lhu x21, 32(x19)
li x22, 145
addi x30, x30, 1
beq x21, x22, ok17
addi x31, x31, 1
mv x29, x30
ok17:
# check vrgb2y[17] = 149
lhu x21, 34(x19)
li x22, 149
addi x30, x30, 1
beq x21, x22, ok18
addi x31, x31, 1
mv x29, x30
ok18:
# check vrgb2y[18] = 149
lhu x21, 36(x19)
li x22, 149
addi x30, x30, 1
beq x21, x22, ok19
addi x31, x31, 1
mv x29, x30
ok19:
# check vrgb2y[19] = 151
lhu x21, 38(x19)
li x22, 151
addi x30, x30, 1
beq x21, x22, ok20
addi x31, x31, 1
mv x29, x30
ok20:
# check vrgb2y[20] = 147
lhu x21, 40(x19)
li x22, 147
addi x30, x30, 1
beq x21, x22, ok21
addi x31, x31, 1
mv x29, x30
ok21:
# check vrgb2y[21] = 149
lhu x21, 42(x19)
li x22, 149
addi x30, x30, 1
beq x21, x22, ok22
addi x31, x31, 1
mv x29, x30
ok22:
# check vrgb2y[22] = 206
lhu x21, 44(x19)
li x22, 206
addi x30, x30, 1
beq x21, x22, ok23
addi x31, x31, 1
mv x29, x30
ok23:
# check vrgb2y[23] = 210
lhu x21, 46(x19)
li x22, 210
addi x30, x30, 1
beq x21, x22, ok24
addi x31, x31, 1
mv x29, x30
ok24:
# check vrgb2y[24] = 153
lhu x21, 48(x19)
li x22, 153
addi x30, x30, 1
beq x21, x22, ok25
addi x31, x31, 1
mv x29, x30
ok25:
# check vrgb2y[25] = 153
lhu x21, 50(x19)
li x22, 153
addi x30, x30, 1
beq x21, x22, ok26
addi x31, x31, 1
mv x29, x30
ok26:
# check vrgb2y[26] = 157
lhu x21, 52(x19)
li x22, 157
addi x30, x30, 1
beq x21, x22, ok27
addi x31, x31, 1
mv x29, x30
ok27:
# check vrgb2y[27] = 155
lhu x21, 54(x19)
li x22, 155
addi x30, x30, 1
beq x21, x22, ok28
addi x31, x31, 1
mv x29, x30
ok28:
# check vrgb2y[28] = 149
lhu x21, 56(x19)
li x22, 149
addi x30, x30, 1
beq x21, x22, ok29
addi x31, x31, 1
mv x29, x30
ok29:
# check vrgb2y[29] = 156
lhu x21, 58(x19)
li x22, 156
addi x30, x30, 1
beq x21, x22, ok30
addi x31, x31, 1
mv x29, x30
ok30:
# check vrgb2y[30] = 154
lhu x21, 60(x19)
li x22, 154
addi x30, x30, 1
beq x21, x22, ok31
addi x31, x31, 1
mv x29, x30
ok31:
# check vrgb2y[31] = 152
lhu x21, 62(x19)
li x22, 152
addi x30, x30, 1
beq x21, x22, ok32
addi x31, x31, 1
mv x29, x30
ok32:
# check vrgb2y[32] = 161
lhu x21, 64(x19)
li x22, 161
addi x30, x30, 1
beq x21, x22, ok33
addi x31, x31, 1
mv x29, x30
ok33:
# check vrgb2y[33] = 165
lhu x21, 66(x19)
li x22, 165
addi x30, x30, 1
beq x21, x22, ok34
addi x31, x31, 1
mv x29, x30
ok34:
# check vrgb2y[34] = 163
lhu x21, 68(x19)
li x22, 163
addi x30, x30, 1
beq x21, x22, ok35
addi x31, x31, 1
mv x29, x30
ok35:
# check vrgb2y[35] = 163
lhu x21, 70(x19)
li x22, 163
addi x30, x30, 1
beq x21, x22, ok36
addi x31, x31, 1
mv x29, x30
ok36:
# check vrgb2y[36] = 157
lhu x21, 72(x19)
li x22, 157
addi x30, x30, 1
beq x21, x22, ok37
addi x31, x31, 1
mv x29, x30
ok37:
# check vrgb2y[37] = 161
lhu x21, 74(x19)
li x22, 161
addi x30, x30, 1
beq x21, x22, ok38
addi x31, x31, 1
mv x29, x30
ok38:
# check vrgb2y[38] = 160
lhu x21, 76(x19)
li x22, 160
addi x30, x30, 1
beq x21, x22, ok39
addi x31, x31, 1
mv x29, x30
ok39:
# check vrgb2y[39] = 161
lhu x21, 78(x19)
li x22, 161
addi x30, x30, 1
beq x21, x22, ok40
addi x31, x31, 1
mv x29, x30
ok40:
# check vrgb2y[40] = 165
lhu x21, 80(x19)
li x22, 165
addi x30, x30, 1
beq x21, x22, ok41
addi x31, x31, 1
mv x29, x30
ok41:
# check vrgb2y[41] = 169
lhu x21, 82(x19)
li x22, 169
addi x30, x30, 1
beq x21, x22, ok42
addi x31, x31, 1
mv x29, x30
ok42:
# check vrgb2y[42] = 166
lhu x21, 84(x19)
li x22, 166
addi x30, x30, 1
beq x21, x22, ok43
addi x31, x31, 1
mv x29, x30
ok43:
# check vrgb2y[43] = 170
lhu x21, 86(x19)
li x22, 170
addi x30, x30, 1
beq x21, x22, ok44
addi x31, x31, 1
mv x29, x30
ok44:
# check vrgb2y[44] = 163
lhu x21, 88(x19)
li x22, 163
addi x30, x30, 1
beq x21, x22, ok45
addi x31, x31, 1
mv x29, x30
ok45:
# check vrgb2y[45] = 164
lhu x21, 90(x19)
li x22, 164
addi x30, x30, 1
beq x21, x22, ok46
addi x31, x31, 1
mv x29, x30
ok46:
# check vrgb2y[46] = 164
lhu x21, 92(x19)
li x22, 164
addi x30, x30, 1
beq x21, x22, ok47
addi x31, x31, 1
mv x29, x30
ok47:
# check vrgb2y[47] = 163
lhu x21, 94(x19)
li x22, 163
addi x30, x30, 1
beq x21, x22, ok48
addi x31, x31, 1
mv x29, x30
ok48:
# check vrgb2y[48] = 172
lhu x21, 96(x19)
li x22, 172
addi x30, x30, 1
beq x21, x22, ok49
addi x31, x31, 1
mv x29, x30
ok49:
# check vrgb2y[49] = 86
lhu x21, 98(x19)
li x22, 86
addi x30, x30, 1
beq x21, x22, ok50
addi x31, x31, 1
mv x29, x30
ok50:
# check vrgb2y[50] = 87
lhu x21, 100(x19)
li x22, 87
addi x30, x30, 1
beq x21, x22, ok51
addi x31, x31, 1
mv x29, x30
ok51:
# check vrgb2y[51] = 89
lhu x21, 102(x19)
li x22, 89
addi x30, x30, 1
beq x21, x22, ok52
addi x31, x31, 1
mv x29, x30
ok52:
# check vrgb2y[52] = 91
lhu x21, 104(x19)
li x22, 91
addi x30, x30, 1
beq x21, x22, ok53
addi x31, x31, 1
mv x29, x30
ok53:
# check vrgb2y[53] = 84
lhu x21, 106(x19)
li x22, 84
addi x30, x30, 1
beq x21, x22, ok54
addi x31, x31, 1
mv x29, x30
ok54:
# check vrgb2y[54] = 173
lhu x21, 108(x19)
li x22, 173
addi x30, x30, 1
beq x21, x22, ok55
addi x31, x31, 1
mv x29, x30
ok55:
# check vrgb2y[55] = 170
lhu x21, 110(x19)
li x22, 170
addi x30, x30, 1
beq x21, x22, ok56
addi x31, x31, 1
mv x29, x30
ok56:
# check vrgb2y[56] = 176
lhu x21, 112(x19)
li x22, 176
addi x30, x30, 1
beq x21, x22, ok57
addi x31, x31, 1
mv x29, x30
ok57:
# check vrgb2y[57] = 90
lhu x21, 114(x19)
li x22, 90
addi x30, x30, 1
beq x21, x22, ok58
addi x31, x31, 1
mv x29, x30
ok58:
# check vrgb2y[58] = 89
lhu x21, 116(x19)
li x22, 89
addi x30, x30, 1
beq x21, x22, ok59
addi x31, x31, 1
mv x29, x30
ok59:
# check vrgb2y[59] = 91
lhu x21, 118(x19)
li x22, 91
addi x30, x30, 1
beq x21, x22, ok60
addi x31, x31, 1
mv x29, x30
ok60:
# check vrgb2y[60] = 90
lhu x21, 120(x19)
li x22, 90
addi x30, x30, 1
beq x21, x22, ok61
addi x31, x31, 1
mv x29, x30
ok61:
# check vrgb2y[61] = 85
lhu x21, 122(x19)
li x22, 85
addi x30, x30, 1
beq x21, x22, ok62
addi x31, x31, 1
mv x29, x30
ok62:
# check vrgb2y[62] = 176
lhu x21, 124(x19)
li x22, 176
addi x30, x30, 1
beq x21, x22, ok63
addi x31, x31, 1
mv x29, x30
ok63:
# check vrgb2y[63] = 176
lhu x21, 126(x19)
li x22, 176
addi x30, x30, 1
beq x21, x22, ok64
addi x31, x31, 1
mv x29, x30
ok64:
# check vrgb2y[64] = 180
lhu x21, 128(x19)
li x22, 180
addi x30, x30, 1
beq x21, x22, ok65
addi x31, x31, 1
mv x29, x30
ok65:
# check vrgb2y[65] = 90
lhu x21, 130(x19)
li x22, 90
addi x30, x30, 1
beq x21, x22, ok66
addi x31, x31, 1
mv x29, x30
ok66:
# check vrgb2y[66] = 84
lhu x21, 132(x19)
li x22, 84
addi x30, x30, 1
beq x21, x22, ok67
addi x31, x31, 1
mv x29, x30
ok67:
# check vrgb2y[67] = 90
lhu x21, 134(x19)
li x22, 90
addi x30, x30, 1
beq x21, x22, ok68
addi x31, x31, 1
mv x29, x30
ok68:
# check vrgb2y[68] = 87
lhu x21, 136(x19)
li x22, 87
addi x30, x30, 1
beq x21, x22, ok69
addi x31, x31, 1
mv x29, x30
ok69:
# check vrgb2y[69] = 90
lhu x21, 138(x19)
li x22, 90
addi x30, x30, 1
beq x21, x22, ok70
addi x31, x31, 1
mv x29, x30
ok70:
# check vrgb2y[70] = 187
lhu x21, 140(x19)
li x22, 187
addi x30, x30, 1
beq x21, x22, ok71
addi x31, x31, 1
mv x29, x30
ok71:
# check vrgb2y[71] = 188
lhu x21, 142(x19)
li x22, 188
addi x30, x30, 1
beq x21, x22, ok72
addi x31, x31, 1
mv x29, x30
ok72:
# check vrgb2y[72] = 191
lhu x21, 144(x19)
li x22, 191
addi x30, x30, 1
beq x21, x22, ok73
addi x31, x31, 1
mv x29, x30
ok73:
# check vrgb2y[73] = 83
lhu x21, 146(x19)
li x22, 83
addi x30, x30, 1
beq x21, x22, ok74
addi x31, x31, 1
mv x29, x30
ok74:
# check vrgb2y[74] = 90
lhu x21, 148(x19)
li x22, 90
addi x30, x30, 1
beq x21, x22, ok75
addi x31, x31, 1
mv x29, x30
ok75:
# check vrgb2y[75] = 85
lhu x21, 150(x19)
li x22, 85
addi x30, x30, 1
beq x21, x22, ok76
addi x31, x31, 1
mv x29, x30
ok76:
# check vrgb2y[76] = 90
lhu x21, 152(x19)
li x22, 90
addi x30, x30, 1
beq x21, x22, ok77
addi x31, x31, 1
mv x29, x30
ok77:
# check vrgb2y[77] = 86
lhu x21, 154(x19)
li x22, 86
addi x30, x30, 1
beq x21, x22, ok78
addi x31, x31, 1
mv x29, x30
ok78:
# check vrgb2y[78] = 193
lhu x21, 156(x19)
li x22, 193
addi x30, x30, 1
beq x21, x22, ok79
addi x31, x31, 1
mv x29, x30
ok79:
# check vrgb2y[79] = 195
lhu x21, 158(x19)
li x22, 195
addi x30, x30, 1
beq x21, x22, ok80
addi x31, x31, 1
mv x29, x30
ok80:
# check vrgb2y[80] = 99
lhu x21, 160(x19)
li x22, 99
addi x30, x30, 1
beq x21, x22, ok81
addi x31, x31, 1
mv x29, x30
ok81:
# check vrgb2y[81] = 86
lhu x21, 162(x19)
li x22, 86
addi x30, x30, 1
beq x21, x22, ok82
addi x31, x31, 1
mv x29, x30
ok82:
# check vrgb2y[82] = 83
lhu x21, 164(x19)
li x22, 83
addi x30, x30, 1
beq x21, x22, ok83
addi x31, x31, 1
mv x29, x30
ok83:
# check vrgb2y[83] = 43
lhu x21, 166(x19)
li x22, 43
addi x30, x30, 1
beq x21, x22, ok84
addi x31, x31, 1
mv x29, x30
ok84:
# check vrgb2y[84] = 42
lhu x21, 168(x19)
li x22, 42
addi x30, x30, 1
beq x21, x22, ok85
addi x31, x31, 1
mv x29, x30
ok85:
# check vrgb2y[85] = 86
lhu x21, 170(x19)
li x22, 86
addi x30, x30, 1
beq x21, x22, ok86
addi x31, x31, 1
mv x29, x30
ok86:
# check vrgb2y[86] = 98
lhu x21, 172(x19)
li x22, 98
addi x30, x30, 1
beq x21, x22, ok87
addi x31, x31, 1
mv x29, x30
ok87:
# check vrgb2y[87] = 95
lhu x21, 174(x19)
li x22, 95
addi x30, x30, 1
beq x21, x22, ok88
addi x31, x31, 1
mv x29, x30
ok88:
# check vrgb2y[88] = 100
lhu x21, 176(x19)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok89
addi x31, x31, 1
mv x29, x30
ok89:
# check vrgb2y[89] = 90
lhu x21, 178(x19)
li x22, 90
addi x30, x30, 1
beq x21, x22, ok90
addi x31, x31, 1
mv x29, x30
ok90:
# check vrgb2y[90] = 89
lhu x21, 180(x19)
li x22, 89
addi x30, x30, 1
beq x21, x22, ok91
addi x31, x31, 1
mv x29, x30
ok91:
# check vrgb2y[91] = 45
lhu x21, 182(x19)
li x22, 45
addi x30, x30, 1
beq x21, x22, ok92
addi x31, x31, 1
mv x29, x30
ok92:
# check vrgb2y[92] = 46
lhu x21, 184(x19)
li x22, 46
addi x30, x30, 1
beq x21, x22, ok93
addi x31, x31, 1
mv x29, x30
ok93:
# check vrgb2y[93] = 86
lhu x21, 186(x19)
li x22, 86
addi x30, x30, 1
beq x21, x22, ok94
addi x31, x31, 1
mv x29, x30
ok94:
# check vrgb2y[94] = 102
lhu x21, 188(x19)
li x22, 102
addi x30, x30, 1
beq x21, x22, ok95
addi x31, x31, 1
mv x29, x30
ok95:
# check vrgb2y[95] = 98
lhu x21, 190(x19)
li x22, 98
addi x30, x30, 1
beq x21, x22, ok96
addi x31, x31, 1
mv x29, x30
ok96:
# check vrgb2y[96] = 103
lhu x21, 192(x19)
li x22, 103
addi x30, x30, 1
beq x21, x22, ok97
addi x31, x31, 1
mv x29, x30
ok97:
# check vrgb2y[97] = 85
lhu x21, 194(x19)
li x22, 85
addi x30, x30, 1
beq x21, x22, ok98
addi x31, x31, 1
mv x29, x30
ok98:
# check vrgb2y[98] = 88
lhu x21, 196(x19)
li x22, 88
addi x30, x30, 1
beq x21, x22, ok99
addi x31, x31, 1
mv x29, x30
ok99:
# check vrgb2y[99] = 42
lhu x21, 198(x19)
li x22, 42
addi x30, x30, 1
beq x21, x22, ok100
addi x31, x31, 1
mv x29, x30
ok100:
# check vrgb2y[100] = 46
lhu x21, 200(x19)
li x22, 46
addi x30, x30, 1
beq x21, x22, ok101
addi x31, x31, 1
mv x29, x30
ok101:
# check vrgb2y[101] = 86
lhu x21, 202(x19)
li x22, 86
addi x30, x30, 1
beq x21, x22, ok102
addi x31, x31, 1
mv x29, x30
ok102:
# check vrgb2y[102] = 98
lhu x21, 204(x19)
li x22, 98
addi x30, x30, 1
beq x21, x22, ok103
addi x31, x31, 1
mv x29, x30
ok103:
# check vrgb2y[103] = 104
lhu x21, 206(x19)
li x22, 104
addi x30, x30, 1
beq x21, x22, ok104
addi x31, x31, 1
mv x29, x30
ok104:
# check vrgb2y[104] = 101
lhu x21, 208(x19)
li x22, 101
addi x30, x30, 1
beq x21, x22, ok105
addi x31, x31, 1
mv x29, x30
ok105:
# check vrgb2y[105] = 102
lhu x21, 210(x19)
li x22, 102
addi x30, x30, 1
beq x21, x22, ok106
addi x31, x31, 1
mv x29, x30
ok106:
# check vrgb2y[106] = 99
lhu x21, 212(x19)
li x22, 99
addi x30, x30, 1
beq x21, x22, ok107
addi x31, x31, 1
mv x29, x30
ok107:
# check vrgb2y[107] = 103
lhu x21, 214(x19)
li x22, 103
addi x30, x30, 1
beq x21, x22, ok108
addi x31, x31, 1
mv x29, x30
ok108:
# check vrgb2y[108] = 104
lhu x21, 216(x19)
li x22, 104
addi x30, x30, 1
beq x21, x22, ok109
addi x31, x31, 1
mv x29, x30
ok109:
# check vrgb2y[109] = 100
lhu x21, 218(x19)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok110
addi x31, x31, 1
mv x29, x30
ok110:
# check vrgb2y[110] = 97
lhu x21, 220(x19)
li x22, 97
addi x30, x30, 1
beq x21, x22, ok111
addi x31, x31, 1
mv x29, x30
ok111:
# check vrgb2y[111] = 101
lhu x21, 222(x19)
li x22, 101
addi x30, x30, 1
beq x21, x22, ok112
addi x31, x31, 1
mv x29, x30
ok112:
# check vrgb2y[112] = 99
lhu x21, 224(x19)
li x22, 99
addi x30, x30, 1
beq x21, x22, ok113
addi x31, x31, 1
mv x29, x30
ok113:
# check vrgb2y[113] = 101
lhu x21, 226(x19)
li x22, 101
addi x30, x30, 1
beq x21, x22, ok114
addi x31, x31, 1
mv x29, x30
ok114:
# check vrgb2y[114] = 102
lhu x21, 228(x19)
li x22, 102
addi x30, x30, 1
beq x21, x22, ok115
addi x31, x31, 1
mv x29, x30
ok115:
# check vrgb2y[115] = 101
lhu x21, 230(x19)
li x22, 101
addi x30, x30, 1
beq x21, x22, ok116
addi x31, x31, 1
mv x29, x30
ok116:
# check vrgb2y[116] = 96
lhu x21, 232(x19)
li x22, 96
addi x30, x30, 1
beq x21, x22, ok117
addi x31, x31, 1
mv x29, x30
ok117:
# check vrgb2y[117] = 96
lhu x21, 234(x19)
li x22, 96
addi x30, x30, 1
beq x21, x22, ok118
addi x31, x31, 1
mv x29, x30
ok118:
# check vrgb2y[118] = 95
lhu x21, 236(x19)
li x22, 95
addi x30, x30, 1
beq x21, x22, ok119
addi x31, x31, 1
mv x29, x30
ok119:
# check vrgb2y[119] = 97
lhu x21, 238(x19)
li x22, 97
addi x30, x30, 1
beq x21, x22, ok120
addi x31, x31, 1
mv x29, x30
ok120:
# check vrgb2y[120] = 100
lhu x21, 240(x19)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok121
addi x31, x31, 1
mv x29, x30
ok121:
# check vrgb2y[121] = 100
lhu x21, 242(x19)
li x22, 100
addi x30, x30, 1
beq x21, x22, ok122
addi x31, x31, 1
mv x29, x30
ok122:
# check vrgb2y[122] = 102
lhu x21, 244(x19)
li x22, 102
addi x30, x30, 1
beq x21, x22, ok123
addi x31, x31, 1
mv x29, x30
ok123:
# check vrgb2y[123] = 96
lhu x21, 246(x19)
li x22, 96
addi x30, x30, 1
beq x21, x22, ok124
addi x31, x31, 1
mv x29, x30
ok124:
# check vrgb2y[124] = 98
lhu x21, 248(x19)
li x22, 98
addi x30, x30, 1
beq x21, x22, ok125
addi x31, x31, 1
mv x29, x30
ok125:
# check vrgb2y[125] = 99
lhu x21, 250(x19)
li x22, 99
addi x30, x30, 1
beq x21, x22, ok126
addi x31, x31, 1
mv x29, x30
ok126:
# check vrgb2y[126] = 101
lhu x21, 252(x19)
li x22, 101
addi x30, x30, 1
beq x21, x22, ok127
addi x31, x31, 1
mv x29, x30
ok127:
# check vrgb2y[127] = 98
lhu x21, 254(x19)
li x22, 98
addi x30, x30, 1
beq x21, x22, ok128
addi x31, x31, 1
mv x29, x30
ok128:
