# Custom instructions vs. standard RVV vs. scalar (RVSS)

For each custom instruction the same job is written three ways and must give identical results:

* `<k>_scalar.s`   - plain RV64 loop over 8 pixels
* `<k>_standard.s` - the best sequence of *standard* RVV instructions from the supported subset
* `<k>_custom.s`   - the custom instruction

All use 16-bit pixels (`e16`, `vl = 8`), because the standard subset has no unsigned min and no
widening multiply, so a correct standard version needs room above 8 bits.
Each program ends with `x31` = failed checks (**0 = PASS**), `x30` = number of checks, `x29` = last failure.

| Kernel | What it computes | Standard sequence | Custom |
|---|---|---|---|
| vabd | `|a-b|` per pixel | `vsub.vv`, `vrsub.vx`, `vmax.vv` (3) | `vabd` (1) |
| vsad | `sum |a-b|` into a scalar | abs-diff (3) + `vmv.v.i`, `vwredsumu.vs`, `vsetvli`, `vmv.x.s` (7 + `li`) | `vsad` (1) |
| vrgb2y | `(77R+150G+29B)>>8` | 3 x (`li`,`vmul.vx`), 2 x `vadd.vv`, `vsrl.vi` (9) | `vrgb2y` (1) |
| vgradmag | `|gx|+|gy|` | 2 x (`vrsub.vx`,`vmax.vv`), `vadd.vv` (5) | `vgradmag` (1) |
| vconv3 | 3-tap smoothing (3,5,2)>>3 with zero padding | 2 extra shifted loads, 3 x (`li`,`vmul.vx`), 2 x `vadd.vv`, `vsrl.vi` | `li` + `vconv3` (2) |

## Results (instructions retired = cycles on RVSS; kernel = total - data setup)

| Kernel | Scalar | Standard RVV | Custom | Custom vs standard | Custom vs scalar |
|---|---:|---:|---:|---:|---:|
| vabd | 111 | 13 | 11 | 15% fewer | 90% fewer |
| vsad | 102 | 15 | 8 | 47% fewer | 92% fewer |
| vrgb2y | 169 | 22 | 14 | 36% fewer | 92% fewer |
| vgradmag | 135 | 15 | 11 | 27% fewer | 92% fewer |
| vconv3 | 129 | 23 | 11 | 52% fewer | 91% fewer |

Run everything (correctness table + counts):

    bash examples/custom_vs_standard/run_custom_vs_standard.sh

## Limits to state honestly
* One custom instruction is one retired instruction on RVSS; the extra hardware (adders, multipliers,
  saturation logic) it would need is not modelled, so this is an instruction-count result, not a timing result.
* The standard sequences are written for correctness at e16/e32. A standard e8 absolute difference built from
  `vmaxu` and the signed `vmin` (as in `examples/standard_rvv_absdiff_benchmark.s`) is only correct for
  pixels below 128.
* `vconv3` in the custom version loads the input once; the standard version needs three overlapping loads.
