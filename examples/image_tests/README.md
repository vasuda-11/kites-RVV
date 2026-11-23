# Picture-based tests: one application per custom instruction

Each application takes a small picture (8 pixels wide, 16 rows tall), turns it into pixel numbers in memory,
and processes it three ways on the Kites RVSS simulator: **scalar loop**, **standard RVV**, and the **custom instruction**.
All three must produce the same output picture; the table shows how many instructions each needed.

| Application | Custom instruction | Picture | What the result shows |
|---|---|---|---|
| app1_motion | `vabd` | two frames, a bright object moves | where the object was and where it is now |
| app2_block_match | `vsad` | picture + a patch cut from it | the position with the lowest score is where the patch came from |
| app3_edges | `vgradmag` | grey picture | edge strength per pixel |
| app4_rgb_to_gray | `vrgb2y` | colour picture (R, G, B planes) | grey picture |
| app5_smooth | `vconv3` | grey picture with salt-and-pepper noise | smoothed picture (weights 1,2,1) |

Pictures (before / after) are in `images/`. The source picture is a synthetic scene (sky, red house, door, sun, grass) with a little noise,
so the data is reproducible. To use your own picture see "Use your own picture" below.

## Results measured on the simulator (instructions retired by the image kernel, data setup subtracted)

| Application | Scalar | Standard RVV | Custom | Custom vs standard | Custom vs scalar |
|---|---:|---:|---:|---:|---:|
| app1_motion (`vabd`) | 1541 | 183 | **151** | 17% fewer | 90% fewer |
| app2_block_match (`vsad`) | 4918 | 392 | **261** | 33% fewer | 94% fewer |
| app3_edges (`vgradmag`) | 2405 | 311 | **247** | 20% fewer | 89% fewer |
| app4_rgb_to_gray (`vrgb2y`) | 1799 | 269 | **186** | 30% fewer | 89% fewer |
| app5_smooth (`vconv3`) | 1895 | 265 | **136** | 48% fewer | 92% fewer |

RVSS retires one instruction per cycle, so these are also cycle counts. They are dynamic instruction counts (loop control, pointer updates and
loads included), not hardware timing, and the extra hardware of the custom unit is not modelled.

Fairness notes: the scalar loops use pointer increments (no wasted address maths); the standard-RVV versions keep their constants
(`li`) and the zero vector outside the loop, and use the fewest instructions we found (3 for an absolute value, 3 vmul + 2 vadd + 1 vsrl for a weighted sum).
All pictures use 16-bit elements so the standard sequences are exact (standard RVV has no unsigned min or widening multiply).

## Run them (from the Kites root, after building `kites-cli`)

    bash examples/image_tests/run_image_tests.sh

First table: failed checks per program (0 = PASS). Second table: the instruction counts above.
Each `.s` file is self-checking: `x30` = checks run, `x31` = failed checks, `x29` = first failing check.
Single program: `./build/kites-cli examples/image_tests/app1_motion_custom.s --vm rvss`, then read `vm_state/vm_state_dump.json`.

## GoogleTest (25 tests, group RvssImageApps)

Add `test/rvss_image_apps_test.cpp` next to the other `rvss_*` tests, rebuild and run:

    cmake -S . -B build-test > /dev/null && cmake --build build-test -j4 --target kites_test
    (cd test && ../build-test/test/kites_test --gtest_filter='RvssImageApps*')

Per application: scalar, standard and custom outputs equal the Python reference pixel for pixel (3 tests); the exact instruction counts and the
order custom < standard < scalar (1 test); one meaning-level test (1 test):
- motion: identical frames give a black picture, and swapping the frames gives the same picture
- block match: lowest score at the row the patch was cut from; an exact copy scores exactly 0 there
- edges: a flat picture has no edges; a vertical step gives 200 at the two columns next to it
- rgb to gray: pure red/green/blue/white/black give 76/149/28/255/0
- smooth: a flat picture stays flat (edges 75, because of the zero border); a 200 spike spreads to 50/100/50

## Use your own picture

    pip install pillow matplotlib
    python3 examples/image_tests/genimg.py --photo my_picture.jpg --out .

The picture is shrunk to 8x16 and every program, picture and test is regenerated in place (the exact counts in the tests are
then recomputed only if you also pass `--tprog <driver>`, which needs a simulator driver; without it the count tests keep the old numbers
and will fail, which is expected, so for your own pictures run the `.s` files and the correctness tests only).

## Why data sits at 0x10000

The simulator loads the program text at address 0 in the same memory as data. These programs (with their long check sections) are larger than 4 KB,
so the pictures are placed at 0x10000 and above to stay clear of the program image.
