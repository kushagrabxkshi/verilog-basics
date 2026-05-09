# 4-to-1 Multiplexer (Verilog)

Implements a 4→1 multiplexer. Output `y` equals one of the inputs `i0..i3` selected by `s1:s0`.

## Files
- `mux4to1.v` — DUT
- `mux4to1_tb.v` — testbench (generates `mux4to1.vcd`)
- `mux4to1.gtkw` — saved GTKWave view
- `mux4to1.PNG` — circuit snapshot

## Module: `mux4to1`
### Ports
| Name | Dir | Width | Description |
|---|---|---:|---|
| `i0` | in | 1-bit | Data input 0 |
| `i1` | in | 1-bit | Data input 1 |
| `i2` | in | 1-bit | Data input 2 |
| `i3` | in | 1-bit | Data input 3 |
| `s0` | in | 1-bit | Select (LSB) |
| `s1` | in | 1-bit | Select (MSB) |
| `y`  | out | 1-bit | Selected output |

### Select Table
| s1 | s0 | y |
|---:|---:|---|
| 0 | 0 | i0 |
| 0 | 1 | i1 |
| 1 | 0 | i2 |
| 1 | 1 | i3 |

## Simulate (Icarus Verilog)
From this folder:

```bash
iverilog -o mux_sim mux4to1.v mux4to1_tb.v
vvp mux_sim
```

## View Waveforms
The testbench writes `mux4to1.vcd`.

```bash
gtkwave mux4to1.vcd
```


## Key Learning Points
- MUX is one of the most used circuits in digital design
- `case` statement modeling in Verilog
- MUX can implement any Boolean function
- Used in ALUs, data buses, memory addressing