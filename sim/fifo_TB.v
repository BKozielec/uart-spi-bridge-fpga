`timescale 1ns / 1ps

module fifo_tb;

	reg        clk       = 1'b0;
	reg        rst       = 1'b1;
	reg  [7:0] in_data   = 8'h00;
	reg        in_valid  = 1'b0;
	reg        out_ready = 1'b0;
	wire       in_ready;
	wire [7:0] out_data;
	wire       out_valid;

	fifo #(
		.WIDTH(8),
		.DEPTH(4)
	) dut (
		.clk       (clk),
		.rst       (rst),
		.in_data   (in_data),
		.in_valid  (in_valid),
		.in_ready  (in_ready),
		.out_data  (out_data),
		.out_valid (out_valid),
		.out_ready (out_ready)
	);

	always #5 clk = ~clk;

	initial begin
		#20 rst = 1'b0;

		
		#10 in_valid = 1'b1; in_data = 8'h41;
		#10 in_data = 8'h42;
		#10 in_data = 8'h43;
		#10 in_valid = 1'b0;

		
		#20 out_ready = 1'b1;
		#20 out_ready = 1'b0;

		
		#20 in_valid = 1'b1; in_data = 8'h44; out_ready = 1'b1;
		#10 in_valid = 1'b0; out_ready = 1'b0;


		#20 in_valid = 1'b1; in_data = 8'h50;
		#10 in_data = 8'h51;
		#10 in_data = 8'h52;
		#10 in_data = 8'h53;
		#10 in_data = 8'h54;
		#10 in_valid = 1'b0;

	
		#20 out_ready = 1'b1;
		#80 out_ready = 1'b0;
	end

endmodule