<!---
This file is used to generate your project datasheet. Please fill in the information below and delete any unused sections.
You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

A 4-1 multiplexer (mux) has 4 data inputs (I0, I1, I2, I3), 2 select lines (S1, S0) and a single output Y.
The select lines choose which input is passed to the output: Y = S1'S0'I0 + S1'S0 I1 + S1 S0'I2 + S1 S0 I3.
The inputs that are not selected are "don't care" values. The circuit is purely combinational (no clock, no memory).
It extends the 2-1 multiplexer of the "Verilog to Digital Chip Introductory Lab Manual" by I. Islam and H. Singh.

## How to test

Set the data inputs I0..I3 and the select lines, and check that the output follows the selected input:

| S1 | S0 | Y  |
|----|----|----|
| 0  | 0  | I0 |
| 0  | 1  | I1 |
| 1  | 0  | I2 |
| 1  | 1  | I3 |

The cocotb testbench (test/test.py) checks all 64 combinations of I0..I3 and S1 S0.

## External hardware

NONE

## Pinout

### Inputs

| Pin   | Name |
|-------|------|
| ui[0] | I0 |
| ui[1] | I1 |
| ui[2] | I2 |
| ui[3] | I3 |
| ui[4] | S0 (select) |
| ui[5] | S1 (select) |
| ui[6] | |
| ui[7] | |

### Outputs

| Pin   | Name |
|-------|------|
| uo[0] | Y |
| uo[1] | |
| uo[2] | |
| uo[3] | |
| uo[4] | |
| uo[5] | |
| uo[6] | |
| uo[7] | |
