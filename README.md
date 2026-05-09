# Verilog RTL Designs

A structured collection of digital circuits implemented using Verilog HDL.

This repository covers fundamental combinational and sequential logic circuits along with their testbenches, waveform verification, and design documentation. All circuits were simulated using Icarus Verilog and analyzed using GTKWave.

---

# Author

**Kushagra Bakshi**  
B.Tech Electronics Engineering Student
Vivekananda Institute Of Professional Studies - Technical Campus

---

# Tools Used

| Tool | Purpose |
|---|---|
| Icarus Verilog | Compilation and simulation |
| GTKWave | Waveform analysis |
| VS Code | Verilog code editing |

---

# Repository Structure

```text
verilog-rtl-designs/
│
├── README.md
├── .gitignore
│
├── combinational/
│   ├── basic_gates/
│   ├── half_adder/
│   ├── full_adder/
│   ├── half_subtractor/
│   ├── full_subtractor/
│   ├── mux/
│   ├── demux/
│   ├── encoder/
│   └── decoder/
│
└── sequential/
    ├── latches/
    │   ├── sr_latch/
    │   ├── gated_sr_latch/
    │   ├── d_latch/
    │   ├── jk_latch/
    │   └── t_latch/
    │
    ├── flip_flops/
    │   ├── d_flip_flop/
    │   ├── sr_flip_flop/
    │   ├── jk_flip_flop/
    │   └── t_flip_flop/
    │
    ├── registers/
    │   ├── four_bit_d_register/
    │   ├── siso_register/
    │   ├── sipo_register/
    │   ├── piso_register/
    │   └── universal_shift_register/
    │
    └── counters/
        ├── asynchronous_ripple_counter/
        ├── synchronous_counter/
        ├── up_counter/
        ├── down_counter/
        ├── up_down_counter/
        ├── mod_n_counter/
        ├── bcd_counter/
        ├── ring_counter/
        └── johnson_counter/
```

---

# How to Run Simulations

## Step 1 — Navigate to Circuit Folder

```bash
cd combinational/half_adder
```

## Step 2 — Compile

```bash
iverilog -o sim half_adder.v half_adder_tb.v
```

## Step 3 — Run Simulation

```bash
vvp sim
```

## Step 4 — Open Waveform

```bash
gtkwave dump.vcd
```

---

# Combinational Circuits

| Circuit | Description |
|---|---|
| Basic Gates | AND, OR, NOT, NAND, NOR, XOR, XNOR |
| Half Adder | Adds two binary inputs |
| Full Adder | Adds three binary inputs including carry |
| Half Subtractor | Performs binary subtraction |
| Full Subtractor | Performs subtraction with borrow |
| Multiplexer (MUX) | Selects one input from multiple inputs |
| DEMUX | Routes one input to multiple outputs |
| Encoder | Converts one-hot input to binary |
| Decoder | Converts binary input to one-hot output |

---

# Sequential Circuits

## Latches

| Circuit | Description |
|---|---|
| SR Latch | Basic memory storage element |
| Gated SR Latch | SR latch with enable control |
| D Latch | Data latch with transparent behavior |
| JK Latch | Improved SR latch with toggle capability |
| T Latch | Toggle latch |

---

## Flip Flops

| Circuit | Description |
|---|---|
| D Flip Flop | Captures data on clock edge |
| SR Flip Flop | Clocked SR memory element |
| JK Flip Flop | Toggle-capable flip flop |
| T Flip Flop | Toggle flip flop used in counters |

---

## Registers

| Circuit | Description |
|---|---|
| Four Bit D Register | Parallel data storage |
| SISO Register | Serial In Serial Out |
| SIPO Register | Serial In Parallel Out |
| PISO Register | Parallel In Serial Out |
| Universal Shift Register | Supports multiple shift operations |

---

## Counters

| Circuit | Description |
|---|---|
| Asynchronous Ripple Counter | Flip flops triggered sequentially |
| Synchronous Counter | Common clock for all flip flops |
| Up Counter | Counts upward |
| Down Counter | Counts downward |
| Up Down Counter | Counts in both directions |
| Mod N Counter | Counts from 0 to N-1 |
| BCD Counter | Decimal counting from 0 to 9 |
| Ring Counter | Circular shift counter |
| Johnson Counter | Twisted ring counter |

---

# Key Verilog Concepts Covered

| Concept | Usage |
|---|---|
| Dataflow Modeling | assign statements |
| Behavioral Modeling | always blocks |
| Sequential Logic | posedge clock operations |
| Testbench Development | simulation verification |
| Module Instantiation | hierarchical circuit design |
| Waveform Analysis | timing verification using GTKWave |
| Blocking Assignments | combinational logic |
| Non-blocking Assignments | sequential logic |

---

# Typical Circuit Folder Structure

Each circuit folder contains:

```text
half_adder/
├── half_adder.v
├── half_adder_tb.v
├── waveform.png
└── README.md
```

---

# Files Included

| File | Purpose |
|---|---|
| `.v` | RTL design file |
| `_tb.v` | Testbench |
| `waveform.png` | Waveform screenshot |
| `README.md` | Circuit explanation |

---

# Files Ignored

The following generated files are excluded from GitHub uploads:

```text
*.vcd
*.gtkw
*_sim
```

---

# .gitignore

Create a `.gitignore` file in the root directory containing:

```text
*.vcd
*.gtkw
*_sim
```

---

# Learning Objectives

This repository was created to improve understanding of:

- Digital logic design
- Verilog HDL
- RTL design methodology
- Sequential and combinational circuits
- Testbench development
- Functional verification
- Timing waveform analysis

---

# Future Additions

Planned future projects include:

- Finite State Machines (FSM)
- ALU Design
- FIFO Design
- UART Communication
- RAM and ROM Design
- SPI and I2C Protocols
- Traffic Light Controller
- Vending Machine FSM

---

# Notes

- All circuits are designed and simulated from scratch.
- GTKWave screenshots are included for waveform verification.
- The repository is organized for easier understanding and navigation.
- This repository focuses on building strong RTL design fundamentals.