# Half Subtractor

## Description
A combinational circuit that subtracts two 1-bit numbers and produces a Difference and Borrow output.

## Inputs & Outputs
| Port       | Direction | Width | Description              |
|------------|-----------|-------|--------------------------|
| a          | Input     | 1-bit | Minuend (number to subtract from) |
| b          | Input     | 1-bit | Subtrahend (number being subtracted) |
| difference | Output    | 1-bit | Result of a minus b      |
| borrow     | Output    | 1-bit | 1 if b > a               |

## Truth Table
| a | b | difference | borrow |
|---|---|------------|--------|
| 0 | 0 |     0      |   0    |
| 0 | 1 |     1      |   1    |
| 1 | 0 |     1      |   0    |
| 1 | 1 |     0      |   0    |

## How It Works
- difference = a XOR b
- borrow = (NOT a) AND b
- Called "half" because it cannot handle borrow input from previous stage

## How to Simulate (Icarus Verilog)
From this folder:

```bash
iverilog -o hs_sim half_subtractor.v half_subtractor_tb.v
vvp hs_sim
```

## View Waveforms
The testbench writes `half_subtractor.vcd`.

```bash
gtkwave half_subtractor.vcd
```


## Key Learning Points
- Subtraction uses XOR for difference (same as addition sum)
- Borrow uses NOT a AND b — different from carry in adder
- Cannot subtract with borrow-in — need Full Subtractor for that