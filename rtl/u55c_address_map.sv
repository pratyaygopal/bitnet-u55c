`timescale 1ns / 1ps
// Translate the core's ABI addresses to the platform's shared HBM aperture.
// All four ports must see the SAME memory, including model, KV and scratch.
// This combinational map adds no queues, clock crossings or handshakes.
// The core validates commands against DDR_BASE/DDR_LIMIT before issuing AXI.
module u55c_address_map (
    input  wire [39:0] core_addr,
    output wire [39:0] hbm_addr
);
    assign hbm_addr = core_addr - 40'(bitnet_board_pkg::DDR_BASE)
                               + 40'(bitnet_board_pkg::HBM_BASE);
endmodule
