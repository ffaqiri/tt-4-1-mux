/*
 * Copyright (c) 2026 Frishta Faqiri
 * SPDX-License-Identifier: Apache-2.0
 *
 * 4-1 Multiplexer -- COMBINATIONAL logic design for Tiny Tapeout
 * Extended from the 2-1 MUX lab (Lab 6) of I. Islam and H. Singh,
 * "Verilog to Digital Chip Introductory Lab Manual" (ISBN 979-8289926722).
 */

`default_nettype none

module tt_um_ffaqiri_4_1_mux (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  wire I0 = ui_in[0];
  wire I1 = ui_in[1];
  wire I2 = ui_in[2];
  wire I3 = ui_in[3];
  wire S0 = ui_in[4];
  wire S1 = ui_in[5];
  wire Y;

  // Y = S1'S0'I0 + S1'S0 I1 + S1 S0'I2 + S1 S0 I3
  assign Y = S1 ? (S0 ? I3 : I2) : (S0 ? I1 : I0);

  // Assign outputs
  assign uo_out[0] = Y;
  assign uo_out[1] = 1'b0;
  assign uo_out[2] = 1'b0;
  assign uo_out[3] = 1'b0;
  assign uo_out[4] = 1'b0;
  assign uo_out[5] = 1'b0;
  assign uo_out[6] = 1'b0;
  assign uo_out[7] = 1'b0;

  // All output pins must be assigned. If not used, assign to 0.
  assign uio_out = 0;
  assign uio_oe  = 0;

  // List all unused inputs to prevent warnings
  wire _unused = &{ena, clk, rst_n, ui_in[7:6], uio_in, 1'b0};

endmodule
