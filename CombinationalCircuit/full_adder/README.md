# Full Adder

## Description
A combinational circuit that adds three 1-bit numbers (a, b, carry-in) and produces Sum and Carry-out.

## Inputs & Outputs
| Port    | Direction | Width | Description                  |
|---------|-----------|-------|------------------------------|
| a       | Input     | 1-bit | First operand                |
| b       | Input     | 1-bit | Second operand               |
| cin     | Input     | 1-bit | Carry input from previous stage |
| sum     | Output    | 1-bit | Sum of a, b, cin             |
| cout    | Output    | 1-bit | Carry output to next stage   |

## Truth Table
| a | b | cin | sum | cout |
|---|---|-----|-----|------|
| 0 | 0 |  0  |  0  |  0   |
| 0 | 0 |  1  |  1  |  0   |
| 0 | 1 |  0  |  1  |  0   |
| 0 | 1 |  1  |  0  |  1   |
| 1 | 0 |  0  |  1  |  0   |
| 1 | 0 |  1  |  0  |  1   |
| 1 | 1 |  0  |  0  |  1   |
| 1 | 1 |  1  |  1  |  1   |

## How It Works
- sum = a XOR b XOR cin
- cout = (a AND b) OR (cin AND (a XOR b))
- Built using two Half Adders + one OR gate
- Can be chained to create multi-bit ripple carry adder

## How to Simulate (Icarus Verilog)
From this folder:

```bash
iverilog -o fa_sim full_adder.v full_adder_tb.v
vvp fa_sim
```

## View Waveforms
The testbench writes `full_adder.vcd`.

```bash
gtkwave full_adder.vcd
```


## Key Learning Points
- Difference between Half Adder and Full Adder
- Module instantiation — Full Adder reuses Half Adder modules
- Chain multiple Full Adders for 4-bit, 8-bit addition
- Foundation of ALU design in processors