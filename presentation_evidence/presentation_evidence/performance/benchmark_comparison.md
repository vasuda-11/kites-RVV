# Absolute Difference Benchmark Comparison

## Objective
Compare three implementations of unsigned 8-bit element-wise
absolute difference using the KITES RVSS simulator:

1. Scalar RISC-V implementation
2. Standard RVV implementation
3. Custom KITES `vabd` instruction

## Test configuration
- Input A: {10, 20, 30, 40}
- Input B: {3, 5, 7, 9}
- Element width: 8 bits
- Active vector length: 4
- Expected output: {7, 15, 23, 31}
- Output memory address: 0x1200
- Simulator: RVSS

## Results

| Implementation | Instructions retired | Simulated cycles |
|---|---:|---:|
| Scalar | 45 | 45 |
| Standard RVV | 29 | 29 |
| Custom vabd | 27 | 27 |

All three implementations produced the same output:
0x000000001f170f07

All three completed with VM_PROGRAM_END and zero reported errors.

## Instruction-count comparison

- Standard RVV uses 35.6% fewer retired instructions than scalar.
- Custom vabd uses 40.0% fewer retired instructions than scalar.
- Custom vabd uses 6.9% fewer retired instructions than standard RVV.

## Interpretation and limitations

These counts represent complete benchmark programs, including input
initialization, loads, stores, and computation. They are not isolated
kernel instruction counts.

The RVSS simulator reports one simulated cycle per retired instruction
in these runs. Therefore, the cycle counts match the instruction counts.

CPI and IPC are reported as zero by the current simulator output.
They are not treated as meaningful performance measurements here.

This experiment demonstrates reduced dynamic instruction count for
the custom instruction in this test workload. It does not establish
real hardware speedup, latency improvement, or throughput improvement.

## Evidence files

- scalar_absdiff_benchmark.s
- scalar_output.json
- scalar_metrics.json
- scalar_errors.json
- standard_rvv_absdiff_benchmark.s
- standard_rvv_output.json
- standard_rvv_metrics.json
- standard_rvv_errors.json
- custom_vabd_absdiff_benchmark.s
- custom_vabd_output.json
- custom_vabd_metrics.json
- custom_vabd_errors.json
