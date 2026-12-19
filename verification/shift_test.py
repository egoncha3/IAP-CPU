import cocotb
import os
import sys
from pathlib import Path
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles, FallingEdge, RisingEdge, ReadOnly
from cocotb_tools.runner import get_runner

WIDTH = 32
test_file = os.path.basename(__file__).replace(".py","")

#clk, rst, val1, val2, instruction type, out
#instruction type:
# bit 0 is left(1)/right(0)
# bit 1 is arithmetic(1)/logical(0)
async def start_up(dut):
    cocotb.start_soon(Clock(dut.clk, 10, unit = "ns").start())
    dut.rst.value = 1


@cocotb.test()
async def test_left_shift(dut):
    # cocotb.start_soon(Clock(dut.clk, 10, unit = "ns").start())
    # dut.rst.value = 1
    await start_up(dut)
    dut.val1.value = 1
    dut.val2.value = 1
    dut.instruction_type.value = 1
    await ClockCycles(dut.clk, 3)
    assert dut.out.value == 0
    dut.rst.value = 0
    base = 1
    for i in range(16):
        base *= 2
        await ClockCycles(dut.clk,1)
        dut.val1.value = base
        await ReadOnly()
        assert dut.out.value == base 

@cocotb.test()
async def test_right_shift_logical(dut):
    cocotb.start_soon(Clock(dut.clk, 10, unit = "ns").start())
    dut.rst.value = 1
    dut.val1.value = 2 ** 32 - 1
    dut.val2.value = 1
    dut.instruction_type.value = 0
    await ClockCycles(dut.clk, 3)
    assert dut.out.value == 0
    dut.rst.value = 0
    base = 2 ** 32 - 1
    for i in range(16):
        base //= 2
        await ClockCycles(dut.clk,1)
        dut.val1.value = base
        await ReadOnly()
        assert dut.out.value == base

# @cocotb.test()
# async def test_right_shift_logical(dut):



def template_test_runner():
    """Simulate DClkGen using the Python runner."""
    hdl_toplevel_lang = os.getenv("HDL_TOPLEVEL_LANG", "verilog")
    sim = os.getenv("SIM", "icarus")
    proj_path = Path(__file__).resolve().parent.parent
    sys.path.append(str(proj_path / "sim" / "model"))
    sources = [proj_path / "hdl" / "alu"/ "shift.sv"]
    build_test_args = ["-Wall"]
    parameters = {"WIDTH": WIDTH}
    hdl_toplevel = "shift"
    sys.path.append(str(proj_path / "sim"))
    runner = get_runner(sim)
    runner.build(
        sources=sources,
        hdl_toplevel=hdl_toplevel,
        always=True,
        build_args=build_test_args,
        parameters=parameters,
        timescale=('1ns', '1ps'),
        waves=True
    )
    run_test_args = []
    runner.test(
        hdl_toplevel=hdl_toplevel,
        test_module=test_file,
        test_args=run_test_args,
        waves=True
    )
if __name__ == "__main__":
    template_test_runner()
