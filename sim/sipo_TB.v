`timescale 1ns / 1ps

module sipo_tb;

    reg        clk      = 0;
    reg        rst      = 1;
    reg        shift_en = 0;
    reg        sin      = 0;
    wire [7:0] dout;

    reg  [7:0] data = 8'h41;   
    integer    i;

    always #5 clk = ~clk;

    sipo #(.WIDTH(8), .LSB_FIRST(1)) dut (
        .clk      (clk),
        .rst      (rst),
        .shift_en (shift_en),
        .sin      (sin),
        .dout     (dout)
    );

    initial begin
        #30 rst = 0;                

        for (i = 0; i < 8; i = i + 1) begin
            #10 sin = data[i];       
            #10 shift_en = 1;         
            #10 shift_en = 0;
        end

        #100
        $finish;
    end

endmodule