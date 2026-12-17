`timescale 1ns / 1ps

module spi_adxl_test_tb;

	reg  clk     = 1'b0;
	reg  rst_btn = 1'b0;      
	reg  btn     = 1'b0;

	wire [7:0] led;
	wire acl_sclk;
	wire acl_mosi;
	wire acl_miso;
	wire acl_csn;

	spi_adxl_test dut (
		.clk      (clk),
		.rst_btn  (rst_btn),
		.btn      (btn),
		.led      (led),
		.acl_sclk (acl_sclk),
		.acl_mosi (acl_mosi),
		.acl_miso (acl_miso),
		.acl_csn  (acl_csn)
	);

	always #5 clk = ~clk;   

	
	reg [23:0] slv = 24'h000000;
	assign acl_miso = slv[23];           

	always @(negedge acl_csn)           
		slv <= 24'h0000AD;               

	always @(negedge acl_sclk)           
		if (!acl_csn)
			slv <= {slv[22:0], 1'b0};


	initial begin
		#100   rst_btn = 1'b1;   // koniec resetu
		#500   btn     = 1'b1;   // wcisniecie przycisku
		#2000  btn     = 1'b0;   // puszczenie
	end

endmodule