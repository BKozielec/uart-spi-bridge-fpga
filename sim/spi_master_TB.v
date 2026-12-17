`timescale 1ns / 1ps

module spi_master_tb;

    reg        clk      = 0;
    reg        rst      = 1;
    reg  [7:0] in_data  = 8'h00;
    reg        in_valid = 0;
    reg        in_last  = 0;
    wire       in_ready;
    wire [7:0] out_data;
    wire       out_valid;
    wire       sclk;
    wire       mosi;
    wire       miso;
    wire       cs_n;

    assign miso = mosi;            // loopback: wyslany bit wraca od razu

    always #5 clk = ~clk;
    spi_master #(
        .CLK_FREQ  (100_000_000),
        .SCLK_FREQ (12_500_000)
    ) dut (
        .clk       (clk),
        .rst       (rst),
        .in_data   (in_data),
        .in_valid  (in_valid),
        .in_last   (in_last),
        .in_ready  (in_ready),
        .out_data  (out_data),
        .out_valid (out_valid),
        .sclk      (sclk),
        .mosi      (mosi),
        .miso      (miso),
        .cs_n      (cs_n)
    );

    initial begin
        #30 rst = 0;


        @(negedge clk);
        in_data  = 8'hA5;
        in_last  = 0;              
        in_valid = 1;
        @(negedge clk);
        in_valid = 0;

        @(negedge clk);
        in_data  = 8'h3C;
        in_last  = 1;              
        in_valid = 1;
        wait (in_ready == 1);      
        @(posedge clk);            
        @(negedge clk);
        in_valid = 0;
        in_last  = 0;

        wait (cs_n == 1);         
        #200;

  
        @(negedge clk);
        in_data  = 8'h41;
        in_last  = 1;
        in_valid = 1;
        @(negedge clk);
        in_valid = 0;
        in_last  = 0;

        wait (cs_n == 1);
        #200
        $finish;
    end

endmodule