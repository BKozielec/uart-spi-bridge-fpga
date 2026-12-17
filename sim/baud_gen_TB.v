`timescale 1ns / 1ps

module baud_gen_tb;

    reg clk = 0;
    reg rst = 1;
    reg clr = 0;
    wire tick;
    wire half_tick;

    always #5 clk = ~clk;                 

    baud_gen #(
        .CLK_FREQ (100_000_000),
        .BAUD     (115_200)
    ) dut (
        .clk       (clk),
        .rst       (rst),
        .clr       (clr),
        .tick      (tick),
        .half_tick (half_tick)
    );

    initial begin
        #30  rst = 0;                    

        #20000;                          

        #2000 clr = 1;                    
        #10   clr = 0;

        #12000;                          

        #100
        $finish;
    end

endmodule