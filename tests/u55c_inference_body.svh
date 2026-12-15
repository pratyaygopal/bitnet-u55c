// Included by the generated full-model harness. No arithmetic peers are mocked.
logic [127:0] expected_layers[0:9599], expected_norm[0:319], expected_kv[0:4799];
integer ticks=0, checked_layers=0, prompt_token, expected_token, expected_logit;
integer pending_layer=-1;
logic [39:0] pending_y;
logic norm_checked=0;
logic [31:0] status, generated;
always #2.5 clk=~clk;

task automatic write_reg(input [15:0] address,input [31:0] data);
    @(negedge clk); s_axi_awaddr=address; s_axi_awvalid=1;
    do @(posedge clk); while(!s_axi_awready);
    @(negedge clk); s_axi_awvalid=0; s_axi_wdata=data; s_axi_wstrb=15; s_axi_wvalid=1;
    do @(posedge clk); while(!s_axi_wready);
    @(negedge clk); s_axi_wvalid=0;
    wait(s_axi_bvalid);
    if(s_axi_bresp!==0) $fatal(1,"AXI-Lite write failed: %h",address);
    @(negedge clk); s_axi_bready=1;
    @(negedge clk); s_axi_bready=0;
endtask
task automatic read_reg(input [15:0] address,output [31:0] data);
    @(negedge clk); s_axi_araddr=address; s_axi_arvalid=1;
    do @(posedge clk); while(!s_axi_arready);
    @(negedge clk); s_axi_arvalid=0;
    wait(s_axi_rvalid);
    if(s_axi_rresp!==0) $fatal(1,"AXI-Lite read failed: %h",address);
    data=s_axi_rdata;
    @(negedge clk); s_axi_rready=1;
    @(negedge clk); s_axi_rready=0;
endtask
task automatic compare(input logic [39:0] physical,input logic [127:0] gold);
    if(memory.memory[physical>>4]!==gold)
        $fatal(1,"Full-model BF16 mismatch layer=%0d physical=%h actual=%h expected=%h",
               pending_layer,physical,memory.memory[physical>>4],gold);
endtask

always @(posedge clk) begin
    ticks++;
    if(ticks>100000000) $fatal(1,"Full-model timeout");
    if(resetn) begin
        if(dut.u_core.layer.lc_cmd_valid && dut.u_core.layer.lc_cmd_ready && !dut.u_core.layer.lc_cmd_clear) begin
            if(pending_layer!=-1) $fatal(1,"Layer overlapped its predecessor");
            pending_layer=dut.u_core.layer.lc_cmd_layer;
            pending_y=dut.u_core.layer.lc_cmd_y_addr-40'(bitnet_board_pkg::DDR_BASE)+40'(bitnet_board_pkg::HBM_BASE);
        end
        for(integer p=0;p<4;p++)
            if(bus_awvalid[p] && bus_awready[p] && bus_awaddr[p]<MODEL_BYTES)
                $fatal(1,"Inference attempted to overwrite model at %h",bus_awaddr[p]);
    end
end
always @(negedge clk) begin
    if(resetn && pending_layer>=0 && dut.u_core.layer.lc_done) begin
        if(dut.u_core.layer.lc_errors || pending_layer!=checked_layers)
            $fatal(1,"Layer completion/order error");
        for(integer beat=0;beat<320;beat++) compare(pending_y+beat*16,expected_layers[pending_layer*320+beat]);
        $display("MATCH: full-model layer=%0d BF16=2560 cycles=%0d",pending_layer,ticks);
        checked_layers++; pending_layer=-1;
    end
    if(resetn && dut.u_core.gc_head_cmd && !norm_checked) begin
        if(checked_layers!=30) $fatal(1,"Head started before all 30 layers");
        for(integer beat=0;beat<320;beat++)
            compare(40'(bitnet_board_pkg::SCRATCH_BASE-bitnet_board_pkg::DDR_BASE+bitnet_board_pkg::HBM_BASE)+'h44000+beat*16,expected_norm[beat]);
        norm_checked=1;
        $display("MATCH: full-model final norm BF16=2560 cycles=%0d",ticks);
    end
end

initial begin
    if(!$value$plusargs("PROMPT=%d",prompt_token) || !$value$plusargs("EXPECTED=%d",expected_token) ||
       !$value$plusargs("LOGIT=%d",expected_logit)) $fatal(1,"Missing reference descriptors");
    $display("LOAD: full checkpoint image into shared HBM model");
    $readmemh("model.hex",memory.memory,0,MODEL_BYTES/16-1);
    $readmemh("layers.hex",expected_layers);
    $readmemh("norm.hex",expected_norm);
    $readmemh("kv.hex",expected_kv);
    repeat(5) @(negedge clk); resetn=1;
    write_reg('h14,512);
    write_reg('h800,3);
    do read_reg('h804,status); while(!status[1]);
    if(status!==2) $fatal(1,"Generation clear failed %h",status);
    write_reg('h82c,1);
    write_reg('h808,prompt_token);
    write_reg('h810,1);
    write_reg('h800,1);
    do begin
        repeat(1000) @(negedge clk);
        read_reg('h804,status);
    end while(!status[1]);
    if(status!==266 || !irq || !norm_checked || checked_layers!=30)
        $fatal(1,"Generation failed status=%h layers=%0d",status,checked_layers);
    if(dut.u_core.hc_token!==32'(expected_token) || dut.u_core.hc_logit!==16'(expected_logit))
        $fatal(1,"Vocabulary head winner/logit differs from upstream reference");
    read_reg('h734,status);
    if(status!==128256) $fatal(1,"Vocabulary head did not evaluate all rows: %0d",status);
    read_reg('h80c,generated);
    if(generated!==32'(expected_token)) $fatal(1,"Token mismatch actual=%0d expected=%0d",generated,expected_token);
    for(integer layer=0;layer<30;layer++) for(integer kv=0;kv<2;kv++)
        for(integer head=0;head<5;head++) for(integer beat=0;beat<16;beat++)
            compare(40'(bitnet_board_pkg::HBM_BASE+bitnet_model_pkg::KV_OFFSET)+
                    ((layer*2+kv)*5+head)*4096*256+beat*16,
                    expected_kv[((layer*2+kv)*5+head)*16+beat]);
    if(memory.rc || memory.wc || memory.bc) $fatal(1,"Completion with outstanding memory transactions");
    read_reg('h804,status);
    if(status!==258) $fatal(1,"Generated token FIFO did not pop");
    write_reg('h82c,1); if(irq) $fatal(1,"Generation IRQ did not clear");
    $display("PASS: full BitNet inference, 30 RTL layers, 76800 layer BF16 values, 2560 final norm values, 38400 KV values, 128256-row head, token=%0d cycles=%0d",generated,ticks);
    $finish;
end
