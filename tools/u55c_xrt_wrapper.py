"""Emit a Verilog IP-packager top for the verified SystemVerilog core."""
import re
import sys
from pathlib import Path

CORE = Path(__file__).resolve().parents[1] / "rtl/bitnet_u55c.sv"
BUSES = {"s_axi": "s_axi_control", "m_axi": "m_axi_main",
         "mvm_axi": "m_axi_mvm", "vec_axi": "m_axi_vec", "attn_axi": "m_axi_attn"}


def wrapper():
    signals = CORE.read_text().split(") (\n", 1)[1].split("\n);", 1)[0]
    ports, pins, adapters = [], [], []
    for line in signals.splitlines():
        direction, width, pin = re.fullmatch(
            r"\s*(input|output) wire (\[\d+:0\] )?(\w+),?", line
        ).groups()
        width = width or ""
        name = {"clk": "ap_clk", "resetn": "ap_rst_n", "irq": "interrupt"}.get(pin)
        if name is None:
            bus, field = pin.rsplit("_", 1)
            name = f"{BUSES[bus]}_{field}"
        connection = name
        if direction == "output" and name.endswith(("araddr", "awaddr")):
            assert width == "[39:0] "
            width = "[63:0] "
            connection = pin + "_low"
            adapters.extend([f"    wire [39:0] {connection};",
                             f"    assign {name} = {{24'b0, {connection}}};"])
        ports.append(f"    {direction} wire {width}{name}")
        pins.append(f"        .{pin}({connection})")
    return ("\x60timescale 1ns/1ps\nmodule bitnet_xrt(\n" + ",\n".join(ports)
            + "\n);\n" + "\n".join(adapters) + "\n    bitnet_u55c core(\n"
            + ",\n".join(pins) + "\n    );\nendmodule\n")


if __name__ == "__main__":
    Path(sys.argv[1]).write_text(wrapper())
