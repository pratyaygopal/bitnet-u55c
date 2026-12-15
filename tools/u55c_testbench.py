"""Reuse the upstream tests through the actual U55C top and physical aperture.

Core-internal observations still inspect u_core; memory slaves independently
validate the translated full address, burst size, 4 KiB limits and backpressure.
Only the test wiring changes; arithmetic comparisons and fault injection remain.
"""
import re


def adapt(source):
    if source.count('bitnet_control #(') != 1:
        raise ValueError('Expected exactly one core instantiation')
    source=source.replace('bitnet_control #(', 'bitnet_u55c #(')
    source=source.replace('dut.', 'dut.u_core.')
    params='.RANGE_BASE(bitnet_board_pkg::HBM_BASE), .RANGE_LIMIT(bitnet_board_pkg::HBM_BASE + bitnet_board_pkg::DDR_LIMIT - bitnet_board_pkg::DDR_BASE)'
    for module in ['axi_test_memory','axi_multiport_test_memory']:
        source=re.sub(r'\b'+module+r'\s+#\(', module+' #('+params+', ', source)
        source=re.sub(r'\b'+module+r'\s+(\w+)\s*\(', module+' #('+params+r') \1(', source)
    return source
