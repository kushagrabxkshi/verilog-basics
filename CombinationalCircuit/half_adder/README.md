# Half Adder

## Description
A combinational circuit that adds two 1-bit numbers and produces a Sum and Carry output.

## Inputs & Outputs
| Port  | Direction | Width | Description           |
|-------|-----------|-------|-----------------------|
| a     | Input     | 1-bit | First operand         |
| b     | Input     | 1-bit | Second operand        |
| sum   | Output    | 1-bit | XOR of a and b        |
| carry | Output    | 1-bit | AND of a and b        |

## Truth Table
| a | b | sum | carry |
|---|---|-----|-------|
| 0 | 0 |  0  |   0   |
| 0 | 1 |  1  |   0   |
| 1 | 0 |  1  |   0   |
| 1 | 1 |  0  |   1   |

## How It Works
- sum = a XOR b
- carry = a AND b
- Called "half" adder because it cannot handle carry input from previous stage

## How to Simulate (Icarus Verilog)
From this folder:

```bash
iverilog -o ha_sim half_adder.v half_adder_tb.v
vvp ha_sim
```

## View Waveforms
The testbench writes `half_adder.vcd`.

```bash
gtkwave half_adder.vcd
```


## Key Learning Points
- XOR produces sum, AND produces carry
- Cannot add 3 bits — needs carry-in for that (use Full Adder)
- Building block for Full Adder and multi-bit adders