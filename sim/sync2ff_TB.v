`timescale 1ns / 1ps

module sync2ff_tb;

    reg  clk    = 0;     
    reg  pc_clk = 0;     
    reg  rst    = 1;
    reg  d_async = 1;
    wire q_sync;

    always #5     clk    = ~clk;      
    always #18.5  pc_clk = ~pc_clk;  

    always @(posedge pc_clk)
        if (!rst)
            d_async <= ~d_async;

    sync2ff dut (
        .clk     (clk),
        .rst     (rst),
        .d_async (d_async),
        .q_sync  (q_sync)
    );

    initial begin
        #30 rst = 0;
        #500
        $finish;
    end

endmodule