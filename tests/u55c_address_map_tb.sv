`timescale 1ns/1ps
module u55c_address_map_tb;
    import bitnet_board_pkg::*;
    logic [39:0] core_addr;
    wire [39:0] hbm_addr;
    logic [31:0] rng=32'h55c12345;
    integer checked=0;
    u55c_address_map dut(.*);
    task automatic check(input logic [39:0] offset);
        core_addr=40'(DDR_BASE)+offset;
        #1;
        if (hbm_addr !== 40'(HBM_BASE)+offset)
            $fatal(1,"U55C address map offset=%h got=%h",offset,hbm_addr);
        checked++;
    endtask
    initial begin
        check(0); check(16); check('hff0); check('h1000);
        // Boundaries between 512 MiB HBM pseudo-channels and aperture end.
        check('h1ffffff0); check('h20000000); check('h3ffffff0); check('h40000000);
        check('h5ffffff0); check('h60000000); check('h7ffffff0);
        check(40'(SCRATCH_BASE-DDR_BASE));
        repeat (10000) begin
            rng={rng[30:0],rng[31]^rng[21]^rng[1]^rng[0]};
            check({9'd0,rng[30:4],4'b0});
        end
        $display("PASS: %0d U55C address translations",checked);
        $finish;
    end
endmodule
