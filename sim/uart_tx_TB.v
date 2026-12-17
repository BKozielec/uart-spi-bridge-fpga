`timescale 1ns / 1ps

module uart_tx_tb;

    reg        clk      = 0;
    reg        rst      = 1;
    reg  [7:0] in_data  = 8'h00;
    reg        in_valid = 0;
    wire       in_ready;
    wire       tx;


    always #5 clk = ~clk;
    uart_tx #(
        .CLK_FREQ (100_000_000),
        .BAUD     (12_500_000)
    ) dut (
        .clk      (clk),
        .rst      (rst),
        .in_data  (in_data),
        .in_valid (in_valid),
        .in_ready (in_ready),
        .tx       (tx)
    );

    initial begin
        #30 rst = 0;


        @(negedge clk);
        in_data  = 8'h41;
        in_valid = 1;
        @(negedge clk);             
        in_valid = 0;


        @(negedge clk);
        in_data  = 8'h5A;        
        in_valid = 1;
        wait (in_ready == 1);       
        @(posedge clk);             
        @(negedge clk);
        in_valid = 0;

        wait (in_ready == 1);
        #200
        $finish;
    end

endmodule