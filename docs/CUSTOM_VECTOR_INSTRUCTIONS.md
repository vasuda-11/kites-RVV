# Custom image-processing vector instructions (RVSS)

Five custom instructions on top of the RVV subset (VLEN = 128, LMUL = 1, SEW = 8 / 16 / 32,
unmasked, tail undisturbed). They use the RISC-V **custom-0** major opcode (`0b0001011`, `0x0B`),
which the specification reserves for custom extensions, so they never clash with real RVV opcodes.

All instructions work on the first `vl` elements (`vsetvli` sets `vl` and SEW). Elements beyond
`vl` in the destination keep their old value. Implemented for the **RVSS** processor only.

Encoding (same shape as OP-V):

```
31      26 25 24    20 19    15 14  12 11    7 6      0
| funct6  |vm|  vs2   |  vs1   |funct3|  vd   | opcode |      vm is always 1 (unmasked)
```

| Instruction | Syntax | funct6 | funct3 | opcode |
|---|---|---|---|---|
| `vabd`     | `vabd vd, vs2, vs1`      | 000000 | 000 | 0001011 |
| `vsad`     | `vsad rd, vs2, vs1`      | 000001 | 000 | 0001011 |
| `vgradmag` | `vgradmag vd, vs2, vs1`  | 000010 | 000 | 0001011 |
| `vrgb2y`   | `vrgb2y vd, vs2`         | 000000 | 001 | 0001011 (bits 19:15 = 0) |
| `vconv3`   | `vconv3 vd, vs2, rs1`    | 000000 | 100 | 0001011 |

## vabd - element-wise absolute difference
`vd[i] = |vs2[i] - vs1[i]|` on **unsigned** elements (pixels). The result always fits in SEW bits.

## vsad - sum of absolute differences
`x[rd] = sum over i < vl of |vs2[i] - vs1[i]|` (unsigned elements).
Destination convention: a **scalar register**, written as an unsigned 64-bit value
(zero-extended). 64 bits are enough for every SEW (at most 4 x 2^32 - 4), so it cannot overflow.
`vl = 0` gives 0.

## vrgb2y - RGB to grayscale
`vd[i] = (77*R[i] + 150*G[i] + 29*B[i]) >> 8` on unsigned elements.
Input is **planar**: R = `vs2`, G = `vs2+1`, B = `vs2+2` (three consecutive registers, so
`vs2` must be v0..v29; the assembler rejects v30 and v31). The weights sum to 256, so the result
never exceeds the largest SEW-bit value (255 for e8 with 255/255/255). Typical use is e8.

## vgradmag - gradient magnitude
`vd[i] = |gx[i]| + |gy[i]|` with `gx = vs2`, `gy = vs1` as **signed** SEW-bit elements.
The result is **unsigned** SEW bits wide and **saturates** at 2^SEW - 1
(e.g. 255 for e8) instead of wrapping.

## vconv3 - 3-tap sliding convolution
`y[i] = c0*x[i-1] + c1*x[i] + c2*x[i+1]`, with `x = vs2` (unsigned elements).

* Boundary policy: **zero padding** at both ends of the active block, so `x[-1] = 0` and
  `x[vl] = 0` (elements at or beyond `vl` are not read).
* Coefficients are packed in the scalar register `rs1`:

  | bits | meaning |
  |---|---|
  | 7:0   | `c0`, signed 8-bit |
  | 15:8  | `c1`, signed 8-bit |
  | 23:16 | `c2`, signed 8-bit |
  | 28:24 | `shift`, 0..31 |

* Output scaling: the 64-bit signed sum is shifted right **arithmetically** by `shift`, then
  **clamped** to `[0, 2^SEW - 1]` (negative results become 0).
  Example: a smoothing filter {1, 2, 1} with `shift = 2` -> `li x13, 0x02010201`.

## Example

```
li x13, 0x02010201      # c0 = 1, c1 = 2, c2 = 1, shift = 2
vsetvli x11, x5, e8, m1
vle8.v  v1, (x6)
vle8.v  v2, (x7)
vabd    v3, v1, v2
vsad    x12, v1, v2
vconv3  v4, v1, x13
```

See `examples/image_vector_rvss_test.s` for a program with all five and the expected results.
