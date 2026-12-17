`timescale 1ns / 1ps

module frame_ctrl_tb;

	reg        clk = 1'b0;
	reg        rst = 1'b1;

	// strona "UART" - wpisujemy bajty do FIFO tak, jak robilby uart_rx
	reg  [7:0] wr_data  = 8'h00;
	reg        wr_valid = 1'b0;

	// FIFO -> frame_ctrl
	wire [7:0] f_data;
	wire       f_valid;
	wire       f_ready;

	// frame_ctrl -> spi_master
	wire [7:0] spi_data;
	wire       spi_valid;
	wire       spi_last;
	wire       spi_ready;

	// spi_master - wyjscia
	wire [7:0] out_data;
	wire       out_valid;
	wire       sclk;
	wire       mosi;
	wire       cs_n;

	fifo #(
		.WIDTH(8),
		.DEPTH(16)
	) u_fifo (
		.clk       (clk),
		.rst       (rst),
		.in_data   (wr_data),
		.in_valid  (wr_valid),
		.in_ready  (),
		.out_data  (f_data),
		.out_valid (f_valid),
		.out_ready (f_ready)
	);

	frame_ctrl u_frame (
		.clk       (clk),
		.rst       (rst),
		.in_data   (f_data),
		.in_valid  (f_valid),
		.in_ready  (f_ready),
		.spi_data  (spi_data),
		.spi_valid (spi_valid),
		.spi_last  (spi_last),
		.spi_ready (spi_ready)
	);

	spi_master #(
		.CLK_FREQ  (100_000_000),
		.SCLK_FREQ (12_500_000)
	) u_spi (
		.clk       (clk),
		.rst       (rst),
		.in_data   (spi_data),
		.in_valid  (spi_valid),
		.in_last   (spi_last),
		.in_ready  (spi_ready),
		.out_data  (out_data),
		.out_valid (out_valid),
		.sclk      (sclk),
		.mosi      (mosi),
		.miso      (mosi),          // loopback: co wyslane, to odebrane
		.cs_n      (cs_n)
	);

	always #5 clk = ~clk;

	// wpisanie jednego bajtu do FIFO (1 takt)
	task put(input [7:0] b);
		begin
			wr_data  = b;
			wr_valid = 1'b1;
			#10;
			wr_valid = 1'b0;
		end
	endtask

	initial begin
		#20 rst = 1'b0;
		#20;
		// ramka 1: 3 bajty  -> 03 A5 3C 41
		put(8'h03); put(8'hA5); put(8'h3C); put(8'h41);
		// ramka 2: 1 bajt   -> 01 5A
		put(8'h01); put(8'h5A);
	end

endmodule