`timescale 1ns / 1ps

module piso_tb;

    reg clk = 0;
    reg rst = 1;
    reg load = 0;
    reg[7:0] din = 8'h00;
    reg shift_en = 0;
    wire sout;

    always #5 clk = ~clk;

    piso #(.WIDTH(8), .LSB_FIRST(0)) dut (
        .clk      (clk),
        .rst      (rst),
        .load     (load),
        .din      (din),
        .shift_en (shift_en),
        .sout     (sout)
    );

    initial begin
        #30  rst = 0;                 // reset przez 3 cykle

        #20  din = 8'h41; load = 1;   // zaladuj 0x41
        #10  load = 0;

        repeat (8) begin              // 8 przesuniec
            #20 shift_en = 1;
            #10 shift_en = 0;
        end

        #100 
		$finish;
    end

endmodule