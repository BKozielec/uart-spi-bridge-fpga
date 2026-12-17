//-----------------------------------------------------------------------------
//
// Title       : 
// Design      : uart_spi
// Author      : 
// Company     : 
//
//-----------------------------------------------------------------------------
//
// File        : C:\My_Designs\UART_SPI\compile\spi_adxl_test.v
// Generated   : Thu Dec 17 14:50:12 2026
// From        : C:\My_Designs\UART_SPI\src\src\spi_adxl_test.bde
// By          : Bde2Verilog ver. 2.01
//
//-----------------------------------------------------------------------------
//
// Description : 
//
//-----------------------------------------------------------------------------

`ifdef _VCP
`else
`define library(a,b)
`endif


// ---------- Design Unit Header ---------- //
`timescale 1ps / 1ps

module spi_adxl_test (clk,rst_btn,btn,acl_sclk,acl_mosi,acl_csn,led,acl_miso) ;

// ------------ Port declarations --------- //
input clk;
wire clk;
input rst_btn;
wire rst_btn;
input btn;
wire btn;
output acl_sclk;
wire acl_sclk;
output acl_mosi;
wire acl_mosi;
output acl_csn;
wire acl_csn;
output [7:0] led;
wire [7:0] led;
input acl_miso;
wire acl_miso;

// ----------- Signal declarations -------- //
wire NET670;
wire NET672;
wire NET681;
wire NET687;
wire rst;
wire [7:0] BUS677;
wire [7:0] BUS679;

// -------- Component instantiations -------//

// synthesis translate_off
`library("U1","uart_spi")
// synthesis translate_on
spi_master U1
(
	.clk(clk),
	.rst(rst),
	.in_data(BUS677),
	.in_valid(NET670),
	.in_last(NET672),
	.in_ready(NET681),
	.out_data(BUS679),
	.out_valid(NET687),
	.sclk(acl_sclk),
	.mosi(acl_mosi),
	.miso(acl_miso),
	.cs_n(acl_csn)
);



// synthesis translate_off
`library("U2","uart_spi")
// synthesis translate_on
spi_test_ctrl U2
(
	.clk(clk),
	.rst(rst),
	.btn(btn),
	.in_data(BUS677),
	.in_valid(NET670),
	.in_last(NET672),
	.in_ready(NET681),
	.out_data(BUS679),
	.out_valid(NET687),
	.led(led)
);



reset_sync U3
(
	.clk(clk),
	.rst_btn(rst_btn),
	.rst_out(rst)
);



endmodule 
