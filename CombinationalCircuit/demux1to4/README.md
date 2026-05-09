# 1-to-4 Demultiplexer (Verilog)

## Description
A combinational circuit that takes one input and routes it to one of four outputs based on 2-bit select lines. Opposite of MUX.

Implements a 1→4 demultiplexer. The input `d` is routed to exactly one output (`y0..y3`) based on select lines `s1:s0`.

## Files
- `demux1to4.v` — DUT
- `demux1to4_tb.v` — testbench (generates `demux1to4.vcd`)
- `demux1to4.gtkw` — saved GTKWave view
- `demux1to4.PNG` — circuit snapshot

## Module: `demux1to4`
### Ports
| Name | Dir | Width | Description |
|---|---|---:|---|
| `d` | in | 1 | Data input |
| `s0` | in | 1 | Select (LSB) |
| `s1` | in | 1 | Select (MSB) |
| `y0` | out | 1 | `d & ~s1 & ~s0` |
| `y1` | out | 1 | `d & ~s1 &  s0` |
| `y2` | out | 1 | `d &  s1 & ~s0` |
| `y3` | out | 1 | `d &  s1 &  s0` |

## Behavior
- If `d=0`, all outputs are `0`.
- If `d=1`, the selected output is `1` and the others are `0`.

## Select Table (for `d=1`)
| s1 | s0 | y0 | y1 | y2 | y3 |
|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 | 0 |
| 1 | 0 | 0 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 | 0 | 1 |

## How It Works
- Uses `case` statement on sel
- Routes input only to selected output, all other outputs = 0
- Reverse operation of MUX

## Simulate (Icarus Verilog)
From this folder:

```bash
iverilog -o demux_sim demux1to4.v demux1to4_tb.v
vvp demux_sim
```

## View Waveforms
The testbench writes `demux1to4.vcd`.

```bash
gtkwave demux1to4.vcd
```


## Key Learning Points
- DEMUX = data distributor, MUX = data selector
- Used in memory decoding, data routing, communication systems
- Understanding sel lines and output routing