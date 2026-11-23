# Image-processing application tests (RVSS)

Three small image-processing applications, each written twice: with the vector instructions
(`*_vector.s`) and as a plain scalar loop (`*_scalar.s`). Both versions must produce the same
results, which are checked against values computed independently in Python.

| App | Application | Vector instructions used |
|---|---|---|
| 1 `app1_pipeline` | RGB -> grayscale -> 3-tap smoothing -> threshold -> count bright pixels (16 px) | `vrgb2y`, `vconv3`, `vsrl.vi`, `vwredsumu.vs`, `vmv.x.s`, `vle8/vse8` |
| 2 `app2_edge` | Edge strength `|gx|+|gy|` of a pixel row (Sobel-style), plus total edge energy | `vsub.vv`, `vgradmag`, `vwredsumu.vs`, `vmv.x.s` |
| 3 `app3_sad_match` | Block matching (motion estimation): SAD of a 16-pixel template at 4 offsets, best offset | `vsad`, `vle8` |

## Correctness
Every program ends with `x30` = number of checks (49 / 17 / 6), `x31` = failed checks (**0 = PASS**),
`x29` = number of the last failing check. The expected values are in the header comments of each file.

## Performance
`bench/` holds the same programs without the check block, plus `*_init_only.s` (just the data setup).
`kernel = total - init`. RVSS counts one cycle per instruction, so instructions retired = cycles.

    bash examples/image_apps/run_image_apps.sh

Expected output (instructions retired):

| App | init | vector total | scalar total | vector kernel | scalar kernel | kernel reduction |
|---|---:|---:|---:|---:|---:|---:|
| 1 pipeline | 101 | 130 | 741 | 29 | 640 | 95% |
| 2 edge | 101 | 125 | 447 | 24 | 346 | 93% |
| 3 SAD match | 73 | 102 | 798 | 29 | 725 | 96% |

Limits to state in the report: these are dynamic instruction counts on a single-cycle model, not
hardware timing; the data setup (init) is the same in both versions and dominates the vector totals;
only 16-pixel rows are processed (VLEN = 128, e8).
