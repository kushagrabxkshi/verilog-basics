# Logic Gates

## Description
Implementation of all 7 basic logic gates in Verilog using dataflow modeling.

## Gates Implemented
| Gate | Symbol | Operation |
|------|--------|-----------|
| AND  | &      | Output is 1 only when ALL inputs are 1 |
| OR   | \|     | Output is 1 when ANY input is 1 |
| NOT  | ~      | Inverts the input |
| NAND | ~&     | AND followed by NOT |
| NOR  | ~\|    | OR followed by NOT |
| XOR  | ^      | Output is 1 when inputs are DIFFERENT |
| XNOR | ~^     | Output is 1 when inputs are SAME |

## Inputs & Outputs
| Port | Direction | Width | Description |
|------|-----------|-------|-------------|
| a    | Input     | 1-bit | First input |
| b    | Input     | 1-bit | Second input (not used for NOT) |
| out  | Output    | 1-bit | Gate output |

## How It Works
- All gates use `assign` statement (dataflow modeling)
- NOT gate uses only one input
- NAND = NOT(AND), NOR = NOT(OR), XNOR = NOT(XOR)

## Simulate (Icarus Verilog)
From this folder:

```bash
iverilog -o gates_sim gates.v gates_tb.v
vvp gates_sim
```

## View Waveforms
The testbench writes `gates.vcd`.

```bash
gtkwave gates.vcd
```
