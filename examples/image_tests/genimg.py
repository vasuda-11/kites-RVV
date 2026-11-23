#!/usr/bin/env python3
"""
Picture -> pixel data -> scalar / standard-RVV / custom-instruction programs, for each of the five
custom instructions.  Writes:
    examples/image_tests/*.s            (self-checking programs, x31 = failed checks, 0 = PASS)
    examples/image_tests/bench/*.s      (same programs without the check section + init-only)
    examples/image_tests/images/*.png   (before / after pictures)
    test/rvss_image_apps_test.cpp       (GoogleTest, group RvssImageApps)
Usage:  python3 genimg.py [--photo my_picture.jpg] [--out DIR]
Pictures are 8 pixels wide and 16 rows tall (one 16-bit vector of 8 pixels per row, VLEN = 128).
"""
import os, sys, random, argparse
from PIL import Image

ap = argparse.ArgumentParser()
ap.add_argument('--photo', default=None, help='optional picture; it is resized to 8x16 and used for every app')
ap.add_argument('--out', default='out')
ap.add_argument('--tprog', default=None, help='(sandbox only) simulator driver used to verify and count')
args = ap.parse_args()
random.seed(2024)
W, H = 8, 16
OUT = args.out
EX = os.path.join(OUT, 'examples', 'image_tests')
os.makedirs(EX + '/bench', exist_ok=True); os.makedirs(EX + '/images', exist_ok=True)
os.makedirs(os.path.join(OUT, 'test'), exist_ok=True)

def clip(v, lo=0, hi=255): return max(lo, min(hi, v))
def gray(r, g, b): return (77 * r + 150 * g + 29 * b) >> 8

# ------------------------------------------------------------------ the source picture
def synth_scene():
    img = Image.new('RGB', (W, H)); px = img.load()
    for y in range(H):
        for x in range(W):
            if y < 10:
                t = y / 9
                px[x, y] = (int(90 + 60 * t), int(140 + 60 * t), int(235 + 20 * t))   # sky
            else:
                px[x, y] = (40, 140, 50)                                                # grass
    for y in range(6, 13):
        for x in range(1, 6): px[x, y] = (200, 40, 40)                                  # red house
    for y in range(10, 13):
        for x in (3, 4): px[x, y] = (60, 40, 30)                                        # door
    for y in (1, 2):
        for x in (6, 7): px[x, y] = (255, 220, 40)                                      # sun
    return img
if args.photo:
    scene = Image.open(args.photo).convert('RGB').resize((W, H), Image.BOX)
    SRC = 'photo ' + os.path.basename(args.photo)
else:
    scene = synth_scene(); SRC = 'synthetic scene (sky, red house, door, sun, grass)'
sp = scene.load()
R = [[clip(sp[x, y][0] + random.randint(-6, 6)) for x in range(W)] for y in range(H)]
G = [[clip(sp[x, y][1] + random.randint(-6, 6)) for x in range(W)] for y in range(H)]
Bl = [[clip(sp[x, y][2] + random.randint(-6, 6)) for x in range(W)] for y in range(H)]
GR = [[gray(R[y][x], G[y][x], Bl[y][x]) for x in range(W)] for y in range(H)]
flat = lambda m: [v for row in m for v in row]

# ------------------------------------------------------------------ small assembler helper
class P:
    def __init__(s): s.l = []; s.n = 0
    def a(s, *x): s.l += list(x)
    def lab(s, p='L'): s.n += 1; return f'{p}{s.n}'
IN_A, IN_B, IN_C, OUTB = 0x10000, 0x11000, 0x12000, 0x14000   # well above the program image (code is loaded at address 0)
def init_h(base, vals):
    L = [f'li x19, {base}']
    for i, v in enumerate(vals):
        if v: L += [f'li x20, {v}', f'sh x20, {2*i}(x19)']
    return L
def check(base, vals, what, word=False):
    A = P(); A.a('li x30, 0', 'li x31, 0', 'li x29, 0', f'li x19, {base}')
    for i, v in enumerate(vals):
        ok = A.lab('ok')
        A.a(f'# check {what}[{i}] = {v}', (f'lw x21, {4*i}(x19)' if word else f'lhu x21, {2*i}(x19)'), f'li x22, {v}',
            'addi x30, x30, 1', f'beq x21, x22, {ok}', 'addi x31, x31, 1', 'mv x29, x30', f'{ok}:')
    return A.l
VS = ['li x5, 8', 'vsetvli x6, x5, e16, m1']
ABS = lambda r, t: [f'srai {t}, {r}, 63', f'xor {r}, {r}, {t}', f'sub {r}, {r}, {t}']

apps = []   # each: dict(key,title,instr,what,pics,init,kern{sca,std,cus},out_base,ref,word,sem)

# ================================================================== APP 1  vabd : motion detection
def make_app1():
    def frame(top, left):
        f = [[clip(GR[y][x] // 2 + random.randint(-3, 3)) for x in range(W)] for y in range(H)]
        for y in range(top, top + 3):
            for x in range(left, left + 3): f[y][x] = clip(245 + random.randint(-3, 3))
        return f
    F1 = frame(3, 1); F2 = frame(9, 4)
    ref = [abs(a - b) for a, b in zip(flat(F1), flat(F2))]
    init = init_h(IN_A, flat(F1)) + init_h(IN_B, flat(F2))
    k = {}
    A = P(); L = A.lab()
    A.a(f'li x23, {IN_A}', f'li x24, {IN_B}', f'li x25, {OUTB}', 'li x11, 0', 'li x12, 128', f'{L}:', 'lhu x15, 0(x23)', 'lhu x16, 0(x24)', 'sub x15, x15, x16', *ABS('x15', 'x17'),
        'sh x15, 0(x25)', 'addi x23, x23, 2', 'addi x24, x24, 2', 'addi x25, x25, 2', 'addi x11, x11, 1', f'blt x11, x12, {L}')
    k['sca'] = A.l
    def vec(comp):
        A = P(); L = A.lab()
        A.a(f'li x23, {IN_A}', f'li x24, {IN_B}', f'li x25, {OUTB}', *VS, 'li x11, 0', 'li x12, 16', f'{L}:', 'vle16.v v1, (x23)', 'vle16.v v2, (x24)', *comp,
            'vse16.v v5, (x25)', 'addi x23, x23, 16', 'addi x24, x24, 16', 'addi x25, x25, 16', 'addi x11, x11, 1', f'blt x11, x12, {L}')
        return A.l
    k['std'] = vec(['vsub.vv v3, v1, v2', 'vrsub.vx v4, v3, x0', 'vmax.vv v5, v3, v4'])
    k['cus'] = vec(['vabd v5, v1, v2'])
    changed = sum(1 for v in ref if v > 100)
    return dict(key='app1_motion', title='Motion detection (frame difference)', instr='vabd', pics=dict(f1=F1, f2=F2, out=[ref[i*W:(i+1)*W] for i in range(H)]),
        what='Two 8x16 camera frames; a bright 3x3 object moves between them. |frame2 - frame1| lights up where it was and where it is now.',
        init=init, kern=k, out_base=OUTB, ref=ref, word=False, data=dict(F1=flat(F1), F2=flat(F2)), extra=dict(changed=changed))
apps.append(make_app1())

# ================================================================== APP 2  vsad : block matching
def make_app2():
    S = [[clip(GR[y][x] + random.randint(-2, 2)) for x in range(W)] for y in range(H)]
    T0 = 6
    T = [[clip(S[T0 + k][x] + random.randint(-3, 3)) for x in range(W)] for k in range(4)]
    NP = H - 4 + 1   # 13 positions
    ref = [sum(abs(S[p + k][c] - T[k][c]) for k in range(4) for c in range(W)) for p in range(NP)]
    best = ref.index(min(ref)); assert best == T0 and ref.count(min(ref)) == 1, ref
    init = init_h(IN_A, flat(S)) + init_h(IN_B, flat(T))
    k = {}
    A = P(); Lp, Lk, Lc = A.lab('Lp'), A.lab('Lk'), A.lab('Lc')
    A.a(f'li x23, {IN_A}', f'li x25, {OUTB}', 'li x11, 0', f'li x12, {NP}', f'{Lp}:', 'li x10, 0', 'mv x26, x23', f'li x24, {IN_B}', 'li x13, 0', 'li x14, 4',
        f'{Lk}:', 'li x15, 0', 'li x16, 8', f'{Lc}:', 'lhu x17, 0(x26)', 'lhu x18, 0(x24)', 'sub x17, x17, x18', *ABS('x17', 'x18'), 'add x10, x10, x17',
        'addi x26, x26, 2', 'addi x24, x24, 2', 'addi x15, x15, 1', f'blt x15, x16, {Lc}', 'addi x13, x13, 1', f'blt x13, x14, {Lk}',
        'sw x10, 0(x25)', 'addi x25, x25, 4', 'addi x23, x23, 16', 'addi x11, x11, 1', f'blt x11, x12, {Lp}')
    k['sca'] = A.l
    def vec(comp, pre):
        A = P(); L = A.lab()
        A.a(f'li x23, {IN_A}', f'li x24, {IN_B}', f'li x25, {OUTB}', *VS, 'vle16.v v10, (x24)', 'addi x24, x24, 16', 'vle16.v v11, (x24)', 'addi x24, x24, 16', 'vle16.v v12, (x24)',
            'addi x24, x24, 16', 'vle16.v v13, (x24)', *pre, 'li x11, 0', f'li x12, {NP}', f'{L}:',
            'vle16.v v1, (x23)', 'addi x23, x23, 16', 'vle16.v v2, (x23)', 'addi x23, x23, 16', 'vle16.v v3, (x23)', 'addi x23, x23, 16', 'vle16.v v4, (x23)', 'addi x23, x23, -32',
            *comp, 'sw x10, 0(x25)', 'addi x25, x25, 4', 'addi x11, x11, 1', f'blt x11, x12, {L}')
        return A.l
    comp_std = []
    for kk in range(4): comp_std += [f'vsub.vv v5, v{1+kk}, v{10+kk}', 'vrsub.vx v6, v5, x0', f'vmax.vv v{14+kk}, v5, v6']
    comp_std += ['vadd.vv v14, v14, v15', 'vadd.vv v14, v14, v16', 'vadd.vv v14, v14, v17', 'vwredsumu.vs v21, v14, v20', 'vmv.x.s x10, v21']
    k['std'] = vec(comp_std, ['vmv.v.i v20, 0'])
    k['cus'] = vec(['vsad x10, v1, v10', 'vsad x15, v2, v11', 'vsad x16, v3, v12', 'vsad x17, v4, v13', 'add x10, x10, x15', 'add x10, x10, x16', 'add x10, x10, x17'], [])
    Tex = flat(S[T0:T0 + 4]); exact = [sum(abs(S[p + kk][c] - S[T0 + kk][c]) for kk in range(4) for c in range(W)) for p in range(NP)]
    assert exact[T0] == 0 and exact.count(0) == 1, exact
    return dict(key='app2_block_match', title='Block matching (find a patch in a picture)', instr='vsad', pics=dict(scene=S, tmpl=T, sad=ref, best=best),
        what=f'A 8x4 patch (cut from rows {T0}-{T0+3} and slightly noised) is slid down the 8x16 picture; one vsad scores each row, four rows per position. Lowest score = best match.',
        init=init, kern=k, out_base=OUTB, ref=ref, word=True, data=dict(S=flat(S), T=flat(T)), extra=dict(best=best, T0=T0, NP=NP, Texact=Tex, exactRef=exact))
apps.append(make_app2())

# ================================================================== APP 3  vgradmag : edge detection
def make_app3():
    P_ = [[GR[min(max(y, 0), H - 1)][min(max(x, 0), W - 1)] for x in range(-1, W + 1)] for y in range(-1, H + 1)]   # replicate padding, 18 x 10
    def edge(Pd):
        out = []
        for y in range(H):
            for x in range(W):
                gx = Pd[y + 1][x + 2] - Pd[y + 1][x]; gy = Pd[y + 2][x + 1] - Pd[y][x + 1]
                out.append(abs(gx) + abs(gy))
        return out
    ref = edge(P_)
    init = init_h(IN_A, flat(P_))
    k = {}
    A = P(); Lr, Lc = A.lab('Lr'), A.lab('Lc')
    A.a(f'li x23, {IN_A+20}', f'li x25, {OUTB}', 'li x11, 0', 'li x12, 16', f'{Lr}:', 'mv x27, x23', 'li x13, 0', 'li x14, 8', f'{Lc}:',
        'lhu x15, 4(x27)', 'lhu x16, 0(x27)', 'sub x15, x15, x16', 'lhu x16, -18(x27)', 'lhu x17, 22(x27)', 'sub x16, x17, x16', *ABS('x15', 'x17'), *ABS('x16', 'x17'),
        'add x15, x15, x16', 'sh x15, 0(x25)', 'addi x27, x27, 2', 'addi x25, x25, 2', 'addi x13, x13, 1', f'blt x13, x14, {Lc}',
        'addi x23, x23, 20', 'addi x11, x11, 1', f'blt x11, x12, {Lr}')
    k['sca'] = A.l
    def vec(mag):
        A = P(); L = A.lab()
        A.a(f'li x23, {IN_A+20}', f'li x25, {OUTB}', *VS, 'li x11, 0', 'li x12, 16', f'{L}:', 'vle16.v v1, (x23)', 'addi x26, x23, 4', 'vle16.v v2, (x26)', 'addi x26, x23, -18', 'vle16.v v3, (x26)',
            'addi x26, x23, 22', 'vle16.v v4, (x26)', 'vsub.vv v5, v2, v1', 'vsub.vv v6, v4, v3', *mag, 'vse16.v v9, (x25)', 'addi x23, x23, 20', 'addi x25, x25, 16', 'addi x11, x11, 1', f'blt x11, x12, {L}')
        return A.l
    k['std'] = vec(['vrsub.vx v7, v5, x0', 'vmax.vv v7, v5, v7', 'vrsub.vx v8, v6, x0', 'vmax.vv v8, v6, v8', 'vadd.vv v9, v7, v8'])
    k['cus'] = vec(['vgradmag v9, v5, v6'])
    # semantic data: flat image, vertical step image
    flatP = [[100] * (W + 2) for _ in range(H + 2)]
    stepRow = [0, 0, 0, 0, 200, 200, 200, 200]
    stepP = [[stepRow[min(max(x, 0), W - 1)] for x in range(-1, W + 1)] for y in range(-1, H + 1)]
    return dict(key='app3_edges', title='Edge detection (gradient magnitude)', instr='vgradmag', pics=dict(gray=GR, out=[ref[i*W:(i+1)*W] for i in range(H)]),
        what='Grey 8x16 picture. gx = right - left neighbour, gy = below - above (edge pixels repeated at the border). vgradmag returns |gx|+|gy| in one instruction.',
        init=init, kern=k, out_base=OUTB, ref=ref, word=False, data=dict(P=flat(P_)),
        extra=dict(flatP=flat(flatP), flatRef=edge(flatP), stepP=flat(stepP), stepRef=edge(stepP)))
apps.append(make_app3())

# ================================================================== APP 4  vrgb2y : colour -> grey
def make_app4():
    ref = [gray(r, g, b) for r, g, b in zip(flat(R), flat(G), flat(Bl))]
    init = init_h(IN_A, flat(R)) + init_h(IN_A + 256, flat(G)) + init_h(IN_A + 512, flat(Bl))
    k = {}
    A = P(); L = A.lab()
    A.a(f'li x23, {IN_A}', f'li x25, {OUTB}', 'li x7, 77', 'li x8, 150', 'li x9, 29', 'li x11, 0', 'li x12, 128', f'{L}:', 'lhu x15, 0(x23)', 'lhu x16, 256(x23)', 'lhu x17, 512(x23)',
        'mul x15, x15, x7', 'mul x16, x16, x8', 'mul x17, x17, x9', 'add x15, x15, x16', 'add x15, x15, x17', 'srli x15, x15, 8', 'sh x15, 0(x25)',
        'addi x23, x23, 2', 'addi x25, x25, 2', 'addi x11, x11, 1', f'blt x11, x12, {L}')
    k['sca'] = A.l
    def vec(comp, pre):
        A = P(); L = A.lab()
        A.a(f'li x23, {IN_A}', f'li x24, {IN_A+256}', f'li x26, {IN_A+512}', f'li x25, {OUTB}', *VS, *pre, 'li x11, 0', 'li x12, 16', f'{L}:', 'vle16.v v2, (x23)', 'vle16.v v3, (x24)', 'vle16.v v4, (x26)', *comp,
            'vse16.v v6, (x25)', 'addi x23, x23, 16', 'addi x24, x24, 16', 'addi x26, x26, 16', 'addi x25, x25, 16', 'addi x11, x11, 1', f'blt x11, x12, {L}')
        return A.l
    k['std'] = vec(['vmul.vx v6, v2, x7', 'vmul.vx v7, v3, x8', 'vmul.vx v8, v4, x9', 'vadd.vv v6, v6, v7', 'vadd.vv v6, v6, v8', 'vsrl.vi v6, v6, 8'], ['li x7, 77', 'li x8, 150', 'li x9, 29'])
    k['cus'] = vec(['vrgb2y v6, v2'], [])
    # semantic data: pure colours repeated
    cols = [(255, 0, 0), (0, 255, 0), (0, 0, 255), (255, 255, 255), (0, 0, 0), (128, 128, 128), (255, 255, 0), (10, 20, 30)]
    sr = [c[0] for c in cols] * H; sg = [c[1] for c in cols] * H; sb = [c[2] for c in cols] * H
    return dict(key='app4_rgb_to_gray', title='Colour to grey (first step of a vision pipeline)', instr='vrgb2y', pics=dict(rgb=(R, G, Bl), out=[ref[i*W:(i+1)*W] for i in range(H)]),
        what='RGB 8x16 picture stored as three planes. Grey = (77R + 150G + 29B) >> 8, 8 pixels per instruction.',
        init=init, kern=k, out_base=OUTB, ref=ref, word=False, data=dict(R=flat(R), G=flat(G), B=flat(Bl)),
        extra=dict(sr=sr, sg=sg, sb=sb, sref=[gray(a, b, c) for a, b, c in zip(sr, sg, sb)]))
apps.append(make_app4())

# ================================================================== APP 5  vconv3 : smoothing
def make_app5():
    N = [row[:] for row in GR]
    for _ in range(10):
        y, x = random.randrange(H), random.randrange(W); N[y][x] = random.choice([0, 255])    # salt and pepper noise
    c0, c1, c2, sh = 1, 2, 1, 2
    def blur(M):
        out = []
        for y in range(H):
            row = [0] + M[y] + [0]
            out += [clip((c0 * row[x] + c1 * row[x + 1] + c2 * row[x + 2]) >> sh) for x in range(W)]
        return out
    pad = lambda M: [v for row in M for v in ([0] + row + [0])]
    ref = blur(N)
    init = init_h(IN_A, pad(N))
    packed = (c0 & 255) | ((c1 & 255) << 8) | ((c2 & 255) << 16) | (sh << 24)
    k = {}
    A = P(); Lr, Lc = A.lab('Lr'), A.lab('Lc')
    A.a(f'li x23, {IN_A}', f'li x25, {OUTB}', f'li x7, {c0}', f'li x8, {c1}', f'li x9, {c2}', 'li x11, 0', 'li x12, 16', f'{Lr}:', 'mv x27, x23', 'li x13, 0', 'li x14, 8', f'{Lc}:',
        'lhu x15, 0(x27)', 'lhu x16, 2(x27)', 'lhu x17, 4(x27)', 'mul x15, x15, x7', 'mul x16, x16, x8', 'mul x17, x17, x9', 'add x15, x15, x16', 'add x15, x15, x17', f'srli x15, x15, {sh}',
        'sh x15, 0(x25)', 'addi x27, x27, 2', 'addi x25, x25, 2', 'addi x13, x13, 1', f'blt x13, x14, {Lc}', 'addi x23, x23, 20', 'addi x11, x11, 1', f'blt x11, x12, {Lr}')
    k['sca'] = A.l
    def vec(load, comp, pre):
        A = P(); L = A.lab()
        A.a(f'li x23, {IN_A}', f'li x25, {OUTB}', *VS, *pre, 'li x11, 0', 'li x12, 16', f'{L}:', *load, *comp, 'vse16.v v4, (x25)', 'addi x23, x23, 20', 'addi x25, x25, 16', 'addi x11, x11, 1', f'blt x11, x12, {L}')
        return A.l
    k['std'] = vec(['vle16.v v1, (x23)', 'addi x26, x23, 2', 'vle16.v v2, (x26)', 'addi x26, x23, 4', 'vle16.v v3, (x26)'],
                   ['vmul.vx v4, v1, x7', 'vmul.vx v5, v2, x8', 'vmul.vx v6, v3, x9', 'vadd.vv v4, v4, v5', 'vadd.vv v4, v4, v6', f'vsrl.vi v4, v4, {sh}'], [f'li x7, {c0}', f'li x8, {c1}', f'li x9, {c2}'])
    k['cus'] = vec(['addi x26, x23, 2', 'vle16.v v2, (x26)'], ['vconv3 v4, v2, x7'], [f'li x7, {packed}'])
    impulse = [[0] * W for _ in range(H)]
    for y in range(H): impulse[y][3] = 200
    constM = [[100] * W for _ in range(H)]
    return dict(key='app5_smooth', title='Noise removal (3-tap smoothing filter)', instr='vconv3', pics=dict(noisy=N, out=[ref[i*W:(i+1)*W] for i in range(H)]),
        what='Grey picture with salt-and-pepper noise. Each row is smoothed with weights (1,2,1)/4. vconv3 does three loads-worth of multiply-add, shift and clamp in one instruction.',
        init=init, kern=k, out_base=OUTB, ref=ref, word=False, data=dict(N=pad(N)),
        extra=dict(impP=pad(impulse), impRef=blur(impulse), constP=pad(constM), constRef=blur(constM), packed=packed))
apps.append(make_app5())

# ------------------------------------------------------------------ write the .s files
names = {'sca': 'scalar', 'std': 'standard', 'cus': 'custom'}
def program(app, kind, with_check):
    hdr = [f"# {app['instr']} - {app['title']} [{names.get(kind, 'data only')}]", f"# {app['what']}", f"# Source picture: {SRC}", '.text']
    body = list(app['init']) + (app['kern'][kind] if kind else [])
    if with_check: body += check(app['out_base'], app['ref'], app['instr'], app['word'])
    return '\n'.join(hdr + body) + '\n'
for app in apps:
    for kind, nm in names.items():
        open(f"{EX}/{app['key']}_{nm}.s", 'w').write(program(app, kind, True))
        open(f"{EX}/bench/{app['key']}_{nm}_bench.s", 'w').write(program(app, kind, False))
    open(f"{EX}/bench/{app['key']}_init_only.s", 'w').write(program(app, None, False))

# ------------------------------------------------------------------ verify + count on the simulator build (sandbox only)
counts = {}
if args.tprog:
    import subprocess, re
    def sim(path, mem=None):
        cmd = [args.tprog, path] + ([f'{mem[0]:x}', str(mem[1])] if mem else [])
        out = subprocess.run(cmd, capture_output=True, text=True).stdout
        steps = int(re.search(r'steps=(\d+)', out).group(1)); x31 = int(re.search(r'x31=(\d+)', out).group(1))
        m = re.search(r'mem:(.*)', out); memv = [int(t) for t in m.group(1).split()] if m else None
        return steps, x31, memv
    for app in apps:
        n = len(app['ref']); w = 4 if app['word'] else 2
        init_steps = sim(f"{EX}/bench/{app['key']}_init_only.s")[0]
        for kind, nm in names.items():
            steps, x31, memv = sim(f"{EX}/{app['key']}_{nm}.s", (app['out_base'], n * w))
            vals = [int.from_bytes(bytes(memv[i*w:(i+1)*w]), 'little') for i in range(n)]
            bsteps = sim(f"{EX}/bench/{app['key']}_{nm}_bench.s")[0]
            assert x31 == 0 and vals == app['ref'], (app['key'], nm, x31)
            counts[(app['key'], nm)] = bsteps - init_steps
        counts[(app['key'], 'init')] = init_steps
        print(app['key'], {nm: counts[(app['key'], nm)] for nm in names.values()}, 'init', init_steps)

# ------------------------------------------------------------------ pictures
import matplotlib; matplotlib.use('Agg')
import matplotlib.pyplot as plt
def show(ax, M, title, cmap='gray', vmax=255, rgb=False):
    ax.imshow(M, cmap=cmap, vmin=0, vmax=vmax, interpolation='nearest'); ax.set_title(title, fontsize=9); ax.set_xticks([]); ax.set_yticks([])
for app in apps:
    p = app['pics']; k = app['key']
    if k == 'app1_motion':
        fig, ax = plt.subplots(1, 3, figsize=(6.6, 4.2)); show(ax[0], p['f1'], 'frame 1'); show(ax[1], p['f2'], 'frame 2'); show(ax[2], p['out'], 'vabd: |f2 - f1|')
    elif k == 'app2_block_match':
        fig, ax = plt.subplots(1, 3, figsize=(8.2, 4.2), gridspec_kw={'width_ratios': [1, 1, 2]}); show(ax[0], p['scene'], 'picture'); show(ax[1], p['tmpl'], 'patch (8x4)')
        ax[0].add_patch(plt.Rectangle((-0.5, p['best'] - 0.5), W, 4, fill=False, ec='orange', lw=2))
        ax[2].bar(range(len(p['sad'])), p['sad'], color=['#F2A541' if i == p['best'] else '#7A8890' for i in range(len(p['sad']))]); ax[2].set_title(f"vsad score per position (best = {p['best']})", fontsize=9)
        ax[2].set_xlabel('row position');
    elif k == 'app3_edges':
        fig, ax = plt.subplots(1, 2, figsize=(4.8, 4.2)); show(ax[0], p['gray'], 'grey picture'); show(ax[1], p['out'], 'vgradmag: edges', vmax=max(max(r) for r in p['out']))
    elif k == 'app4_rgb_to_gray':
        import numpy as np
        rgb = np.dstack([np.array(p['rgb'][0]), np.array(p['rgb'][1]), np.array(p['rgb'][2])]).astype('uint8')
        fig, ax = plt.subplots(1, 2, figsize=(4.8, 4.2)); ax[0].imshow(rgb, interpolation='nearest'); ax[0].set_title('RGB picture', fontsize=9); ax[0].set_xticks([]); ax[0].set_yticks([]); show(ax[1], p['out'], 'vrgb2y: grey')
    else:
        fig, ax = plt.subplots(1, 2, figsize=(4.8, 4.2)); show(ax[0], p['noisy'], 'noisy picture'); show(ax[1], p['out'], 'vconv3: smoothed')
    fig.suptitle(f"{app['instr']}: {app['title']}", fontsize=10); fig.tight_layout(); fig.savefig(f"{EX}/images/{k}.png", dpi=160); plt.close(fig)

# ------------------------------------------------------------------ GoogleTest file
def arr(name, vals): return f"const std::vector<uint64_t> {name} = {{" + ', '.join(str(v) for v in vals) + "};\n"
def raw(name, lines): return f'const char *{name} = R"ASM(\n' + '\n'.join(lines) + '\n)ASM";\n'
cpp = ['''// GoogleTest for the five image applications (scalar vs standard RVV vs custom instruction).
// Group: RvssImageApps.  Generated by examples/image_tests/genimg.py - do not edit by hand.
//
// Every application is run three times on the single-cycle processor (scalar loop, standard RVV,
// custom instruction) on the same picture data.  For each application the tests check
//   * each version's output picture equals an independent Python reference, pixel for pixel,
//   * the number of instructions retired by each version (exact, the simulator is deterministic),
//   * one meaning-level property of the picture result (e.g. the best match is where the patch was cut).
#include <gtest/gtest.h>

#include <cstdint>
#include <memory>
#include <sstream>
#include <string>
#include <vector>

#include "assembler/assembler.h"
#include "processor/rvss/rvss_processor.h"
#include "utils/utils.h"

namespace
{
using Vals = std::vector<uint64_t>;

std::unique_ptr<Kites::RVSSProcessor> runSource(const std::string &source)
{
    Kites::setupVmStateDirectory();
    auto vm = std::make_unique<Kites::RVSSProcessor>();
    std::istringstream stream(source);
    Kites::AssembledProgram program = Kites::assemble(stream);
    vm->LoadProgram(program);
    vm->DebugRun();
    return vm;
}

// Assembly that stores `values` as 16-bit halfwords starting at `base`.
std::string storeHalves(uint64_t base, const Vals &values)
{
    std::ostringstream out;
    out << "li x19, " << base << "\\n";
    for (size_t i = 0; i < values.size(); ++i)
        if (values[i] != 0) out << "li x20, " << values[i] << "\\nsh x20, " << i * 2 << "(x19)\\n";
    return out.str();
}

struct Result { Vals out; unsigned retired; };

Result runApp(const std::string &init, const std::string &kernel, uint64_t outBase, size_t count, bool words)
{
    auto vm = runSource(init + kernel);
    Result r; r.retired = vm->instructions_retired_;
    for (size_t i = 0; i < count; ++i)
        r.out.push_back(words ? vm->memory_controller_.readWord(outBase + 4 * i) : vm->memory_controller_.readHalfWord(outBase + 2 * i));
    return r;
}

unsigned initOnly(const std::string &init) { return runSource(init)->instructions_retired_; }

size_t mismatches(const Vals &a, const Vals &b)
{
    size_t bad = a.size() > b.size() ? a.size() - b.size() : b.size() - a.size();
    for (size_t i = 0; i < a.size() && i < b.size(); ++i) bad += (a[i] != b[i]);
    return bad;
}

const uint64_t IN_A = 65536, IN_B = 69632, OUTB = 81920;   // data lives well above the program image
''']
for app in apps:
    cpp.append(f"\n// ---------------------------------------------------------------- {app['instr']}: {app['title']}\n")
    cpp.append(f"namespace {app['key']}_data\n{{\n")
    for nm, v in app['data'].items(): cpp.append(arr('k' + nm, v))
    cpp.append(arr('kRef', app['ref']))
    for nm, v in app['extra'].items():
        if isinstance(v, list) and v and isinstance(v[0], int): cpp.append(arr('k' + nm, v))
    for kind, nm in names.items(): cpp.append(raw('k' + nm.capitalize(), app['kern'][kind]))
    cpp.append("} // namespace " + app['key'] + "_data\n")
cpp.append("} // namespace\n\n")

def cname(app): return ''.join(w.capitalize() for w in app['key'].split('_')[1:])
inits = {}
for app in apps:
    key = app['key']; n = len(app['ref']); wd = 'true' if app['word'] else 'false'; C = cname(app); ns = key + '_data'
    # init string expression
    if key == 'app1_motion': initx = f"storeHalves(IN_A, {ns}::kF1) + storeHalves(IN_B, {ns}::kF2)"
    elif key == 'app2_block_match': initx = f"storeHalves(IN_A, {ns}::kS) + storeHalves(IN_B, {ns}::kT)"
    elif key == 'app3_edges': initx = f"storeHalves(IN_A, {ns}::kP)"
    elif key == 'app4_rgb_to_gray': initx = f"storeHalves(IN_A, {ns}::kR) + storeHalves(IN_A + 256, {ns}::kG) + storeHalves(IN_A + 512, {ns}::kB)"
    else: initx = f"storeHalves(IN_A, {ns}::kN)"
    for kind, nm in names.items():
        cpp.append(f'''TEST(RvssImageApps, {C}_{nm.capitalize()}MatchesReference)
{{
    Result r = runApp({initx}, {ns}::k{nm.capitalize()}, OUTB, {n}, {wd});
    EXPECT_EQ(mismatches(r.out, {ns}::kRef), 0u);
}}

''')
    cs, cstd, ccus = [counts.get((key, nm)) for nm in ('scalar', 'standard', 'custom')] if counts else (0, 0, 0)
    cpp.append(f'''TEST(RvssImageApps, {C}_InstructionCounts)
{{
    const std::string init = {initx};
    const unsigned base = initOnly(init);
    const unsigned scalar = runApp(init, {ns}::kScalar, OUTB, 1, {wd}).retired - base;
    const unsigned standard = runApp(init, {ns}::kStandard, OUTB, 1, {wd}).retired - base;
    const unsigned custom = runApp(init, {ns}::kCustom, OUTB, 1, {wd}).retired - base;
    // Measured on the simulator (deterministic): scalar {cs}, standard RVV {cstd}, custom {ccus}.
    EXPECT_EQ(scalar, {cs}u);
    EXPECT_EQ(standard, {cstd}u);
    EXPECT_EQ(custom, {ccus}u);
    EXPECT_EQ(custom < standard, true);
    EXPECT_EQ(standard < scalar, true);
}}

''')
    # semantic tests
    if key == 'app1_motion':
        cpp.append(f'''TEST(RvssImageApps, {C}_SemanticsIdenticalFramesGiveBlackAndOrderDoesNotMatter)
{{
    const std::string same = storeHalves(IN_A, {ns}::kF1) + storeHalves(IN_B, {ns}::kF1);
    Result z = runApp(same, {ns}::kCustom, OUTB, 128, false);
    Vals zeros(128, 0);
    EXPECT_EQ(mismatches(z.out, zeros), 0u);
    const std::string swapped = storeHalves(IN_A, {ns}::kF2) + storeHalves(IN_B, {ns}::kF1);
    Result s = runApp(swapped, {ns}::kCustom, OUTB, 128, false);
    EXPECT_EQ(mismatches(s.out, {ns}::kRef), 0u);
}}

''')
    elif key == 'app2_block_match':
        cpp.append(f'''TEST(RvssImageApps, {C}_SemanticsBestMatchIsWherePatchWasCut)
{{
    // the noisy patch: the lowest score must be at the row it was cut from
    Result r = runApp({initx}, {ns}::kCustom, OUTB, {n}, true);
    size_t best = 0;
    for (size_t i = 1; i < r.out.size(); ++i) if (r.out[i] < r.out[best]) best = i;
    EXPECT_EQ(best, (size_t){app['extra']['best']});
    // an exact, noise-free copy of rows {app['extra']['T0']}..{app['extra']['T0']+3} must score exactly 0 at that row
    const std::string exactInit = storeHalves(IN_A, {ns}::kS) + storeHalves(IN_B, {ns}::kTexact);
    Result e = runApp(exactInit, {ns}::kCustom, OUTB, {n}, true);
    EXPECT_EQ(mismatches(e.out, {ns}::kexactRef), 0u);
    EXPECT_EQ(e.out[{app['extra']['best']}], 0u);
}}

''')
    elif key == 'app3_edges':
        cpp.append(f'''TEST(RvssImageApps, {C}_SemanticsFlatPictureHasNoEdgesAndStepHasOne)
{{
    Result f = runApp(storeHalves(IN_A, {ns}::kflatP), {ns}::kCustom, OUTB, 128, false);
    EXPECT_EQ(mismatches(f.out, {ns}::kflatRef), 0u);
    Vals zeros(128, 0);
    EXPECT_EQ(mismatches(f.out, zeros), 0u);
    Result s = runApp(storeHalves(IN_A, {ns}::kstepP), {ns}::kCustom, OUTB, 128, false);
    EXPECT_EQ(mismatches(s.out, {ns}::kstepRef), 0u);
    EXPECT_EQ(s.out[3], 200u);   // column 3 sits next to the step
    EXPECT_EQ(s.out[4], 200u);   // column 4 too
    EXPECT_EQ(s.out[0], 0u);     // far from the step: no edge
}}

''')
    elif key == 'app4_rgb_to_gray':
        cpp.append(f'''TEST(RvssImageApps, {C}_SemanticsPureColoursGiveKnownGreys)
{{
    const std::string init = storeHalves(IN_A, {ns}::ksr) + storeHalves(IN_A + 256, {ns}::ksg) + storeHalves(IN_A + 512, {ns}::ksb);
    Result r = runApp(init, {ns}::kCustom, OUTB, 128, false);
    EXPECT_EQ(mismatches(r.out, {ns}::ksref), 0u);
    EXPECT_EQ(r.out[0], 76u);    // pure red
    EXPECT_EQ(r.out[1], 149u);   // pure green
    EXPECT_EQ(r.out[2], 28u);    // pure blue
    EXPECT_EQ(r.out[3], 255u);   // white
    EXPECT_EQ(r.out[4], 0u);     // black
}}

''')
    else:
        cpp.append(f'''TEST(RvssImageApps, {C}_SemanticsFlatStaysFlatAndImpulseSpreads)
{{
    Result c = runApp(storeHalves(IN_A, {ns}::kconstP), {ns}::kCustom, OUTB, 128, false);
    EXPECT_EQ(mismatches(c.out, {ns}::kconstRef), 0u);
    EXPECT_EQ(c.out[3], 100u);   // flat interior unchanged
    EXPECT_EQ(c.out[0], 75u);    // left edge sees a zero neighbour: (2+1)*100 >> 2
    Result i = runApp(storeHalves(IN_A, {ns}::kimpP), {ns}::kCustom, OUTB, 128, false);
    EXPECT_EQ(mismatches(i.out, {ns}::kimpRef), 0u);
    EXPECT_EQ(i.out[2], 50u);    // weights 1,2,1 spread a 200 spike into 50, 100, 50
    EXPECT_EQ(i.out[3], 100u);
    EXPECT_EQ(i.out[4], 50u);
}}

''')
# app2 semantic test: replace placeholder with a real exact-copy test using the generated data
body = ''.join(cpp)
open('/tmp/_cpp_tmp.txt', 'w').write(body)
open(os.path.join(OUT, 'test', 'rvss_image_apps_test.cpp'), 'w').write(body)
print('wrote', len(apps), 'apps; counts:', bool(counts))
import json
json.dump({f'{k[0]}|{k[1]}': v for k, v in counts.items()}, open(os.path.join(OUT, 'counts.json'), 'w'))
