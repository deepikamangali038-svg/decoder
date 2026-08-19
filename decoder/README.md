# 2-to-4 Decoder using Verilog

## 📌 Project Description

A 2-to-4 Decoder is a combinational digital circuit that converts 2 binary input signals into 4 output signals.

For every combination of the two inputs, exactly one output is HIGH (1), while the remaining outputs are LOW (0).

## 🎯 Objective

The objective of this project is to design and simulate a 2-to-4 Decoder using Verilog HDL.

## 🔧 Inputs and Outputs

### Inputs
- A
- B

### Outputs
- Y0
- Y1
- Y2
- Y3

## 📊 Truth Table

| A | B | Y0 | Y1 | Y2 | Y3 |
|---|---|----|----|----|----|
| 0 | 0 | 1  | 0  | 0  | 0  |
| 0 | 1 | 0  | 1  | 0  | 0  |
| 1 | 0 | 0  | 0  | 1  | 0  |
| 1 | 1 | 0  | 0  | 0  | 1  |

## 💡 Logic Equations

Y0 = ~A & ~B

Y1 = ~A & B

Y2 = A & ~B

Y3 = A & B

## 🛠️ Tools Used

- Verilog HDL
- Icarus Verilog / ModelSim / Vivado
- GTKWave (for waveform viewing)

## ▶️ Simulation

Compile the design and testbench:

```bash
iverilog -o decoder_sim decoder_2to4.v decoder_2to4_tb.v