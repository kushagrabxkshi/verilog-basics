# 2-to-4 Decoder (Verilog)

## Description
A combinational circuit that takes a 2-bit binary input and activates exactly one of four output lines.
Implements an active-high enable 2→4 decoder. When `en=1`, exactly one output goes high based on inputs `a` and `b`.

## Files
- `decoder2to4.v` — DUT
- `decoder2to4_tb.v` — testbench (generates `decoder2to4.vcd`)
- `decoder2to4.gtkw` — saved GTKWave view
- `decoder2to4.PNG` — circuit snapshot

## Module: `decoder2to4`
### Ports
| Name | Dir | Width | Description |
|---|---|---:|---|
| `a` | in | 1 | Input bit (MSB in comments/truth table) |
| `b` | in | 1 | Input bit (LSB in comments/truth table) |
| `en` | in | 1 | Enable (active HIGH) |
| `y0` | out | 1 | High when `en & ~a & ~b` |
| `y1` | out | 1 | High when `en & ~a &  b` |
| `y2` | out | 1 | High when `en &  a & ~b` |
| `y3` | out | 1 | High when `en &  a &  b` |

## Truth Table (when `en=1`)
| a | b | y0 | y1 | y2 | y3 |
|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 | 0 |
| 1 | 0 | 0 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 | 0 | 1 |

When `en=0`, all outputs are `0`.

## How It Works
- When enable=0 → all outputs are 0
- When enable=1 → exactly one output goes HIGH based on input
- Uses `case` statement on input to set one-hot output

## Simulate (Icarus Verilog)
From this folder:

```bash
iverilog -o dec_sim decoder2to4.v decoder2to4_tb.v
vvp dec_sim
```

## View Waveforms
The testbench writes `decoder2to4.vcd`.

```bash
gtkwave decoder2to4.vcd
```


## Key Learning Points
- Decoder is inverse of encoder
- Enable pin — important concept used in memory chip selection
- One-hot encoding concept
- Used in memory address decoding, display drivers, instruction decoders in CPUs