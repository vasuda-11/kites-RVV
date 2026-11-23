# RGB-to-Grayscale Performance Comparison

## Workload
Convert four planar RGB pixels into grayscale using:

Y = (77*R + 150*G + 29*B) >> 8

## Implementations
- Scalar: individual loads, multiplications, additions, shifts and stores.
- Vector: three vector loads, one custom vrgb2y instruction and one vector store.

## Correctness
Both implementations produced:
[76, 149, 28, 255]

Memory word at 0x1300:
0x00000000ff1c954c

## Performance measurements

| Metric | Scalar | Vector |
|---|---:|---:|
| Instructions retired | 81 | 36 |
| Cycles | 81 | 36 |
| Stall cycles | 0 | 0 |

Dynamic instruction reduction:
((81 - 36) / 81) * 100 = 55.56%

The vector implementation retired 45 fewer instructions.

## Interpretation and limitation
The measurements were collected using the KITES RVSS processor.
RVSS increments its cycle counter once per executed instruction.
Therefore, the cycle counts mirror the instruction counts.

The result demonstrates reduced dynamic instruction count for this
four-pixel workload. It does not establish an equivalent reduction
in real execution time or hardware latency.

CPI and IPC were reported as zero in the state dumps and are not
used for this comparison.
