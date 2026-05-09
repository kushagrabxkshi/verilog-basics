# Full Subtractor

Implements a 1-bit full subtractor. Computes `diff = a - b - bin` and outputs a borrow `bout`.

## Files
- `full_subtractor.v` — DUT
- `full_subtractor_tb.v` — testbench (generates `full_subtractor.vcd`)
- `full_subtractor.gtkw` — saved GTKWave view
- `full_subtractor.PNG` — circuit snapshot

## Module: `full_subtractor`
### Ports
| Name | Dir | Width | Description |
|---|---|---:|---|
| `a` | in | 1 | Minuend |
| `b` | in | 1 | Subtrahend |
| `bin` | in | 1 | Borrow-in |
| `diff` | out | 1 | `a ^ b ^ bin` |
| `bout` | out | 1 | `(~a & bin) | (~a & b) | (b & bin)` |

## Truth Table
| a | b | bin | diff | bout |
|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 0 | 0 |
| 1 | 1 | 1 | 1 | 1 |

## Simulate (Icarus Verilog)
From this folder:

```bash
iverilog -o fs_sim full_subtractor.v full_subtractor_tb.v
vvp fs_sim
```

## View Waveforms
The testbench writes `full_subtractor.vcd`.

```bash
gtkwave full_subtractor.vcd
```


## Key Learning Points
- Direct parallel to Full Adder but for subtraction
- Module reuse: Full Subtractor uses two Half Subtractors
- Understanding borrow propagation in multi-bit subtraction
- Used inside ALU alongside Full Adder