//-----------------------------------------------------------------------------
//
// Title       : 
// Design      : uart_spi
// Author      : 
// Company     : 
//
//-----------------------------------------------------------------------------
//
// File        : C:\My_Designs\UART_SPI\compile\bridge_top.v
// Generated   : Thu Dec 17 19:48:37 2026
// From        : C:\My_Designs\UART_SPI\src\src\bridge_top.bde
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

module bridge_top (rx_pin,clk,rst_btn,acl_miso,acl_sclk,acl_mosi,acl_csn,tx_pin,led_err) ;

// ------------ Port declarations --------- //
input rx_pin;
wire rx_pin;
input clk;
wire clk;
input rst_btn;
wire rst_btn;
input acl_miso;
wire acl_miso;
output acl_sclk;
wire acl_sclk;
output acl_mosi;
wire acl_mosi;
output acl_csn;
wire acl_csn;
output tx_pin;
wire tx_pin;
output led_err;
wire led_err;

// ----------- Signal declarations -------- //
wire NET743;
wire NET763;
wire NET767;
wire NET815;
wire NET819;
wire NET823;
wire NET890;
wire NET916;
wire NET926;
wire rst;
wire [7:0] BUS751;
wire [7:0] BUS759;
wire [7:0] BUS804;
wire [7:0] BUS882;
wire [7:0] BUS934;

// -------- Component instantiations -------//

uart_top U1
(
	.clk(clk),
	.rst(rst),
	.rx_pin(rx_pin),
	.tx_ready(NET916),
	.tx_pin(tx_pin),
	.rx_framing_err(led_err),
	.rx_data(BUS751),
	.rx_valid(NET743),
	.tx_valid(NET926),
	.tx_data(BUS934)
);



spi_master
#(
	.SCLK_FREQ(1000000)
)
U2
(
	.clk(clk),
	.rst(rst),
	.in_data(BUS804),
	.in_valid(NET815),
	.in_last(NET819),
	.in_ready(NET823),
	.out_data(BUS882),
	.out_valid(NET890),
	.sclk(acl_sclk),
	.mosi(acl_mosi),
	.miso(acl_miso),
	.cs_n(acl_csn)
);



frame_ctrl U3
(
	.clk(clk),
	.rst(rst),
	.in_data(BUS759),
	.in_valid(NET763),
	.in_ready(NET767),
	.spi_data(BUS804),
	.spi_valid(NET815),
	.spi_last(NET819),
	.spi_ready(NET823)
);



fifo
#(
	.DEPTH(256)
)
U4
(
	.clk(clk),
	.rst(rst),
	.in_data(BUS882[7:0]),
	.in_valid(NET890),
	.in_ready(),
	.out_data(BUS934[7:0]),
	.out_valid(NET926),
	.out_ready(NET916)
);



fifo
#(
	.DEPTH(16)
)
U5
(
	.clk(clk),
	.rst(rst),
	.in_data(BUS751[7:0]),
	.in_valid(NET743),
	.in_ready(),
	.out_data(BUS759[7:0]),
	.out_valid(NET763),
	.out_ready(NET767)
);



reset_sync
#(
	.ACTIVE_LOW(1)
)
U6
(
	.clk(clk),
	.rst_btn(rst_btn),
	.rst_out(rst)
);



endmodule 
