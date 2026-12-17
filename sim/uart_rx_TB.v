`timescale 1ns / 1ps

module uart_rx_tb;

    reg        clk = 0;
    reg        rst = 1;
    reg        rx  = 1;         
    wire [7:0] data;
    wire       valid;
    wire       framing_err;

    always #5 clk = ~clk;

    uart_rx #(
        .CLK_FREQ (100_000_000),
        .BAUD     (12_500_000)    
    ) dut (
        .clk         (clk),
        .rst         (rst),
        .rx          (rx),
        .data        (data),
        .valid       (valid),
        .framing_err (framing_err)
    );

    initial begin
        #30  rst = 0;
        #100;

        // ramka 0x41 = 0100_0001, LSB first: 1,0,0,0,0,0,1,0
        rx = 0; #80;   // START
        rx = 1; #80;   // D0
        rx = 0; #80;   // D1
        rx = 0; #80;   // D2
        rx = 0; #80;   // D3
        rx = 0; #80;   // D4
        rx = 0; #80;   // D5
        rx = 1; #80;   // D6
        rx = 0; #80;   // D7
        rx = 1; #80;   // STOP

        #300
        $finish;
    end

endmodule