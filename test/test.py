# SPDX-FileCopyrightText: (c) 2026 Frishta Faqiri
# SPDX-License-Identifier: Apache-2.0
#
# cocotb test for the 4-to-1 multiplexer: checks all 64 combinations of
# I0..I3 (ui_in[3:0]) and S1 S0 (ui_in[5:4]) against Y = I[S].

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles, Timer


@cocotb.test()
async def test_mux4(dut):
    dut._log.info("Start 4-to-1 MUX test")

    # A clock is not needed by the MUX, but the Tiny Tapeout harness has one
    clock = Clock(dut.clk, 10, "us")
    cocotb.start_soon(clock.start())

    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 2)
    dut.rst_n.value = 1

    errors = 0
    for sel in range(4):
        for data in range(16):
            dut.ui_in.value = (sel << 4) | data
            await Timer(1, "us")
            y = int(dut.uo_out.value) & 1
            expected = (data >> sel) & 1
            if y != expected:
                errors += 1
                dut._log.error(f"S={sel:02b} I3..I0={data:04b}: Y={y}, expected {expected}")
        dut._log.info(f"S1S0={sel:02b} -> Y follows I{sel}: OK")

    assert errors == 0, f"{errors} mismatches"
    dut._log.info("All 64 input combinations passed")
