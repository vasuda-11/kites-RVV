# KITES Simulator Extension: RISC-V Vector Support and Image Processing

## 1. Project Overview

This project extends the KITES RISC-V simulator with vector-register support,
a subset of vector operations, and custom vector instructions for image-processing
workloads.

The implementation focuses on:
- Vector register state and vector configuration.
- Selected standard RISC-V vector instructions.
- Custom vector instructions for image-processing operations.
- Scalar/vector interaction and regression testing.
- Performance comparison using execution counters available in KITES.

The implementation and tests documented here were performed using the RVSS
(single-cycle) processor model.

## 2. Vector Architecture

### 2.1 Vector Register File

The implementation provides 32 vector registers:
v0 through v31.

The configured vector length used in the tests is:
- VLEN = 128 bits
- VLEN = 16 bytes
- LMUL = 1

### 2.2 Vector CSRs

The vector state includes the following control and status registers:

- VSTART
- VXSAT
- VXRM
- VCSR
- VL
- VTYPE
- VLENB

### 2.3 Vector Configuration

The tested configuration supports e8, e16 and e32 element widths with LMUL=1.

For VLEN=128 and LMUL=1, the maximum number of active elements is:
- e8: 16 elements
- e16: 8 elements
- e32: 4 elements

The vsetvli configuration tests verified the corresponding VL values.

## 3. Standard Vector Instruction Support

The tested standard vector instruction subset includes:

- Configuration: vsetvli
- Vector loads and stores: vle8.v, vle32.v, vse8.v, vse32.v
- Arithmetic: vadd.vv, vsub.vv
- Minimum and maximum: vmin.vv, vmax.vv, vmaxu.vv
- Scalar-vector operations: vrsub.vx, vmul.vx, vmacc.vx
- Immediate operation: vsrl.vi
- Move operations: vmv.v.i, vmv.x.s
- Reduction: vwredsumu.vs

These instructions were exercised through assembly test programs on RVSS.
This list describes the tested subset, not complete ratified RVV compliance.

## 4. Custom Image-Processing Instructions

Five custom instructions were implemented and tested on RVSS.

### 4.1 vabd

Computes the unsigned absolute difference between corresponding vector elements:

    vd[i] = abs(vs2[i] - vs1[i])

### 4.2 vsad

Computes the sum of unsigned absolute differences across active vector elements
and writes the scalar result to a general-purpose register.

### 4.3 vrgb2y

Converts planar RGB vector data into grayscale values:

    Y = (77*R + 150*G + 29*B) >> 8

The instruction reads the R, G and B vectors from consecutive vector registers.

### 4.4 vgradmag

Computes the sum of absolute horizontal and vertical gradients:

    magnitude = abs(gx) + abs(gy)

The result is saturated to the maximum unsigned value representable by the
selected element width.

### 4.5 vconv3

Performs a three-tap one-dimensional convolution using packed signed
coefficients and a shift amount. The result is clamped to the unsigned
range representable by the selected element width.

Detailed instruction behavior is documented in:
docs/CUSTOM_VECTOR_INSTRUCTIONS.md

These are custom instructions and are not claimed to be standard RVV instructions.

## 5. Testing and Validation

### 5.1 Vector Configuration and Arithmetic

The assembly tests exercised vector configuration, vector loads and stores,
arithmetic, scalar-vector operations, moves and reductions.

The tested vector arithmetic program completed with the expected register
and memory values.

### 5.2 Custom Instruction Tests

Individual assembly tests were created for:
- vabd
- vsad
- vrgb2y
- vgradmag
- vconv3

The tests include representative edge cases such as zero vector length,
maximum unsigned differences, gradient saturation, and convolution clamping.

### 5.3 Combined Image-Processing Test

A combined assembly program exercised the custom image-processing instructions
in one execution.

The program completed without errors in the recorded RVSS run.

### 5.4 Mixed Scalar/Vector Regression

The mixed scalar/vector regression test exercised scalar arithmetic,
vector loads, standard vector arithmetic, custom vector operations, and
vector stores in one program.

Expected results included:

- Scalar x23 = 30
- Scalar x24 = 10
- Scalar x25 = 200
- Scalar x26 = 40
- Scalar x27 = 400
- Scalar x28 = 99
- Vector addition result = {5, 28, 24, 116}
- Vector absolute-difference result = {3, 12, 0, 84}

The recorded register and memory dumps matched these expected results.
The error dump reported no execution errors.

### 5.5 Existing Regression Suite

The existing KITES test suite previously completed with 158 tests passing
and zero failures.

These are existing project regression tests and should not be interpreted
as 158 RVV-specific tests.

## 6. Performance Evaluation

### 6.1 Workload

Two workloads were evaluated: four-pixel RGB-to-grayscale conversion and four-element unsigned absolute difference.

    Y = (77*R + 150*G + 29*B) >> 8

The scalar and vector programs use the same input arrays and output address.

### 6.2 Correctness

Both implementations produced the output:

    {76, 149, 28, 255}

The memory word recorded at address 0x1300 was:

    0x00000000ff1c954c

The bytes match in little-endian order.

### 6.3 Execution Counters

| Metric | Scalar | Vector |
|---|---:|---:|
| Instructions retired | 81 | 36 |
| Cycles | 81 | 36 |
| Stall cycles | 0 | 0 |

Dynamic instruction-count reduction:

    ((81 - 36) / 81) * 100 = 55.56%

The vector implementation retired 45 fewer instructions for this workload.

### 6.4 Unsigned Absolute-Difference Workload

The second workload computes element-wise unsigned absolute differences
for four 8-bit elements.

Input A = {10, 20, 30, 40}
Input B = {3, 5, 7, 9}
Expected output = {7, 15, 23, 31}

Three implementations were compared:

| Implementation | Instructions retired | Cycles |
|---|---:|---:|
| Scalar | 45 | 45 |
| Standard RVV | 29 | 29 |
| Custom vabd | 27 | 27 |

All three implementations produced the same output:
{7, 15, 23, 31}, represented by the memory word
0x000000001f170f07. All completed with VM_PROGRAM_END and zero
reported errors.

Instruction-count reductions relative to scalar:

- Standard RVV: 35.6%
- Custom vabd: 40.0%
- Custom vabd relative to standard RVV: 6.9%

These counts include initialization, loads, stores and computation,
rather than measuring only the instruction kernel.

Detailed evidence is stored in:
presentation_evidence/performance/

### 6.5 Interpretation

The performance measurements were collected using the KITES RVSS processor.
In this model, the cycle counter increments once per executed instruction.
Consequently, cycle count and instructions retired are equal.

The result demonstrates a reduction in dynamic instruction count for the
tested four-pixel workload. It does not establish a 55.56% reduction in
real execution time or hardware latency.

CPI and IPC were reported as zero in the state dumps and were not used
as performance metrics.

The detailed benchmark evidence is stored in:

    presentation_evidence/performance/rgb_grayscale/

## 7. Build and Test Instructions

Configure the project:

    cmake -S . -B build \
      -DENABLE_TESTS=ON \
      -DDISABLE_GUI=ON \
      -DCMAKE_PREFIX_PATH="$HOME/Qt/6.9.3/macos"

Build:

    cmake --build build -j4

Run the existing regression suite:

    ctest --test-dir build --output-on-failure

Run an example assembly program:

    ./build/kites-cli examples/vector_arith_rvss_test.s --vm rvss

## 8. Limitations

- The tested vector configuration uses VLEN=128 bits and LMUL=1.
- Testing covers selected element widths and a subset of vector instructions.
- The implementation is not claimed to provide complete RVV specification
  compliance.
- The custom image-processing instructions use custom encodings and are
  not standard RVV instructions.
- The custom image-processing instruction tests documented here use RVSS.
- The performance evaluation covers two small four-element workloads. The results should not be generalized to larger images or other workloads without further testing.
- RVSS cycle counts do not model real hardware execution latency, memory
  hierarchy effects, or parallel execution of vector lanes.
- Additional testing is required for broader vector configurations,
  processor models, and workloads.

## 9. Conclusion

The project adds vector state, selected standard vector operations, and
five custom image-processing instructions to KITES.

Assembly tests validate the implemented operations, including edge cases
and mixed scalar/vector execution. The RGB-to-grayscale benchmark shows
that the vector implementation uses fewer dynamic instructions than the
scalar implementation for the tested workload.

The documented results provide a reproducible record of the implementation,
testing, and current limitations.
