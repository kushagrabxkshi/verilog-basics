# 4-to-2 Encoder (Verilog)

## Description
A combinational circuit that converts 4 active-high input lines into a 2-bit binary code representing which input is active.

## Files
- `encoder4to2.v` — DUT
- `encoder4to2_tb.v` — testbench (generates `encoder4to2.vcd`)
- `encoder4to2.gtkw` — saved GTKWave view
- `encoder4to2.PNG` — circuit snapshot

## Module: `encoder4to2`
### Ports
| Name | Dir | Width | Description |
|---|---|---:|---|
| `i0` | in | 1 | One-hot input 0 |
| `i1` | in | 1 | One-hot input 1 |
| `i2` | in | 1 | One-hot input 2 |
| `i3` | in | 1 | One-hot input 3 |
| `y0` | out | 1 | LSB: `i1 | i3` |
| `y1` | out | 1 | MSB: `i2 | i3` |

## Truth Table (one-hot)
| Active input | y1 | y0 |
|---|---:|---:|
| `i0=1` | 0 | 0 |
| `i1=1` | 0 | 1 |
| `i2=1` | 1 | 0 |
| `i3=1` | 1 | 1 |

Note: If multiple inputs are HIGH simultaneously, outputs follow the OR equations above (not a priority encoder).


## How It Works
- Checks which input line is HIGH using `casez` or `if-else`
- Outputs the binary index of that line
- Valid signal indicates at least one input is active

## Simulate (Icarus Verilog)
From this folder:

```bash
iverilog -o enc_sim encoder4to2.v encoder4to2_tb.v
vvp enc_sim
```

## View Waveforms
The testbench writes `encoder4to2.vcd`.

```bash
gtkwave encoder4to2.vcd
```


## Key Learning Points
- Encoder is the inverse of decoder
- Priority encoder handles multiple simultaneous inputs
- Used in interrupt controllers and keyboards
- `casez` allows don't-care conditions in Verilog