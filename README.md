# 8×8 FIFO Design using Verilog HDL

## 📌 Project Title
Design and Verification of 8×8 Asynchronous FIFO using Half-Adder Based Pointer Logic

---

## 📖 Introduction
A FIFO (First-In First-Out) buffer is a fundamental digital design block widely used in
communication systems, processor pipelines, data streaming, and clock-domain crossing (CDC)
applications. This project implements an **8-depth, 8-bit wide FIFO** using **Verilog HDL**.

The design includes:
- **Asynchronous FIFO** (separate read and write clocks)
- **Synchronous FIFO** (single clock)
- **Half-adder based pointer increment logic**
- **Testbench and simulation automation**

---

## 🎯 Objectives
- To understand FIFO memory architecture
- To implement asynchronous FIFO using dual clocks
- To design pointer increment logic using half adders
- To detect FIFO **FULL** and **EMPTY** conditions
- To verify functionality through simulation
- To follow industry-style RTL project structure

---

## 🧠 Design Specifications

| Parameter      | Value |
|---------------|-------|
| FIFO Depth     | 8 entries |
| Data Width     | 8 bits |
| FIFO Type      | Asynchronous & Synchronous |
| Write Clock    | Independent |
| Read Clock     | Independent |
| Reset          | Active High |
| Memory Type    | Register-based |
| Pointer Width  | 4 bits (3-bit address + wrap bit) |

---

## 🏗️ FIFO Architecture

### 1. Memory Block
- Implemented using a Verilog register array:
  ```verilog
  reg [7:0] mem [0:7];
Stores 8 data elements, each 8 bits wide.

2. Write Pointer Logic

Controls write address

Incremented only when:

wr_en = 1

FIFO is not full

Uses half-adder logic instead of +1

3. Read Pointer Logic

.Controls read address

.Incremented only when:

.rd_en = 1

.FIFO is not empty

4. Half-Adder Based Pointer Increment:

.Instead of using a binary adder, pointer increment is done using cascaded half adders:

Half Adder Equation

Sum   = A ⊕ B
Carry = A · B


This improves understanding of gate-level arithmetic implementation.

5. Full Condition Detection:

.FIFO becomes FULL when:

.Lower address bits of next write pointer equal read pointer

.MSB (wrap bit) is inverted

.full = (wptr_next[2:0] == rptr[2:0]) &&
       (wptr_next[3]   != rptr[3]);

6. Empty Condition Detection:

.FIFO becomes EMPTY when:

.empty = (wptr == rptr);

🔄 Synchronous FIFO

.Uses a single clock for read and write

.Easier to design but not suitable for CDC

.Included for comparison and learning purposes

🧪 Verification Methodology
Testbench Features:

.Independent read and write clocks

.Reset initialization

.Writes 8 data values into FIFO

.Reads all values sequentially

.Logs output to text file

.Output Logging

.Data read from FIFO is written to:

.sim/fifo_output.txt


Example:

Read Data = 11
Read Data = 22
Read Data = 33
...Read Data = 77

⚙️ Simulation Flow (ModelSim)

.Compile RTL files

.Compile testbench

.Launch simulation

.View waveform

.Verify FIFO behavior

.TCL Script
.vlib work
.vlog ../rtl/async_fifo_8x8.v
.vlog sim.v
.vsim sim
.add wave *
.run -all

📊 Observations

.FIFO maintains correct data order

.Empty asserted initially

.Full asserted after 8 writes

.Data read matches data written

.No data loss or duplication

🚀 Applications

.Clock Domain Crossing (CDC)

.UART / SPI buffers

.DSP data pipelines

.Network packet buffering

.Processor-memory interfacing

📚 Learning Outcomes

.Understanding of FIFO internals

.Practical Verilog coding skills

.Knowledge of CDC-safe design

.Simulation and debugging experience

.Gate-level arithmetic implementation

🧑‍💻 Tools Used

.Verilog HDL

.ModelSim / QuestaSim

.Vivado Simulator (optional)

.GTKWave (optional)

🔮 Future Enhancements

.Gray-code pointer implementation

.Parameterized FIFO depth and width

.Overflow / Underflow flags

.Synthesis and timing analysis

.FPGA implementation