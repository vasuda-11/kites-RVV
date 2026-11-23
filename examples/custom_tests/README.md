# Vector instruction tests (RVSS)

Two kinds of tests, all for the single-cycle processor (`--vm rvss`).

## 1. Self-checking tests: `c01_*.s` ... `c13_*.s`

Each program computes its results, compares every one with the expected value, and finishes with

| Register | Meaning |
|---|---|
| `x30` | number of checks that ran (fixed per file, see the table) |
| `x31` | number of failed checks. **0 = PASS** |
| `x29` | number of the last failing check (0 if none; the comment above each check says what it tests) |

Run one:

    ./build/kites-cli examples/custom_tests/c04_vrsub_vsrl_vmul_vmacc.s --vm rvss
    grep -E '"x(29|30|31)"' examples/custom_tests/vm_state/registers_dump.json

(values are written in hex, so `x30 = 0x0000000000000024` means 36 checks). In the GUI just press Run and
read x30 / x31 in the register panel.

Run all of them and print a summary:

    for f in examples/custom_tests/c*.s; do
      ./build/kites-cli "$f" --vm rvss > /dev/null
      echo "$(basename $f): $(grep -E '"x(30|31)"' examples/custom_tests/vm_state/registers_dump.json | tr -d ' \n')"
    done

| File | Covers | x30 (checks) |
|---|---|---|
| c01_vsetvli.s | `vl = min(request, 128/SEW)` for e8, e16, e32 | 12 |
| c02_vadd_vsub.s | `vadd.vv`, `vsub.vv` (wrap at SEW), old spelling `vadd.v` | 28 |
| c03_vmin_vmax_vmaxu.s | signed and unsigned compares, e8 and e32 | 24 |
| c04_vrsub_vsrl_vmul_vmacc.s | `vrsub.vx`, `vsrl.vi` (shift mod SEW), `vmul.vx`, `vmacc.vx` | 36 |
| c05_vmv.s | `vmv.v.i` (sign-extended immediate), `vmv.x.s` (sign-extended, ignores `vl`), tail undisturbed | 52 |
| c06_vwredsumu.s | `vwredsumu.vs` at e8, e16, e32, partial `vl`, `vl = 0` | 6 |
| c07_vle_vse.s | `vle/vse` 8, 16, 32 round trip, only `vl` elements stored | 32 |
| c08_vabd.s | `vabd` e8, e32 | 12 |
| c09_vsad.s | `vsad` full, partial, `vl = 0`, 64-bit sum | 5 |
| c10_vgradmag.s | `vgradmag` signed inputs, saturation e8 and e32 | 12 |
| c11_vrgb2y.s | `vrgb2y` eight colours | 8 |
| c12_vconv3.s | `vconv3` five coefficient sets, `vl` boundary, e8 and e32 | 40 |
| c13_negative_immediates.s | scalar `addi`/`li`/`lw` with negative values, a loop | 5 |

Each file was checked two ways: it must report `x31 = 0`, and when one expected value is deliberately
made wrong, `x31` must become non-zero (so the checks really check). `c13` also fails (and never
finishes its checks) if the `ImmGenerator()` sign-extension fix is missing.

Note: the assembler's `li` pseudo-instruction gives a wrong value for numbers from 2147481600 to
2147483647 (0x7FFFF800..0x7FFFFFFF) on the 64-bit registers. The tests avoid that range.

## 2. Look-and-compare tests: `t0_*.s` ... `t7_*.s`

Programs whose expected results are written in `# EXPECT` comments, meant for reading the vector
registers in the GUI (Display Type = Decimal/Float shows the active elements as signed numbers).

| File | Instruction |
|---|---|
| t0_all_five_basic.s | all five custom instructions, small example |
| t1_vabd_e8.s, t2_vabd_e32.s | vabd |
| t3_vsad_e8.s, t4_vsad_e32_large.s | vsad |
| t5_vgradmag_e8.s | vgradmag |
| t6_vrgb2y.s | vrgb2y |
| t7_vconv3_e8.s | vconv3 |

## Assembler rejection tests

Each of these lines on its own must fail to assemble:

    vrgb2y v6, v30     # reads v30, v31, v32: vs2 must be v0..v29  (v29 is accepted)
    vsad v1, v2, v3    # destination must be a scalar register
    vabd x1, v2, v3    # destination must be a vector register
    vconv3 v1, x5, v2  # operand order is vd, vs2, rs1
    vgradmag v1, v2    # needs three operands
    vmv.v.i v1, 16     # immediate must be -16..15
    vsrl.vi v1, v2, 32 # immediate must be 0..31
