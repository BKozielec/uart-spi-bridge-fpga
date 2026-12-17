//-----------------------------------------------------------------------------
//
// Title       : 
// Design      : uart_spi
// Author      : 
// Company     : 
//
//-----------------------------------------------------------------------------
//
// File        : C:\My_Designs\UART_SPI\compile\uart_echo_fifo.v
// Generated   : Thu Dec 17 14:48:49 2026
// From        : C:\My_Designs\UART_SPI\src\src\uart_echo_fifo.bde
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

module uart_echo_fifo (clk,rst_btn,rx_pin,tx_pin,led_err) ;

// ------------ Port declarations --------- //
input clk;
wire clk;
input rst_btn;
wire rst_btn;
input rx_pin;
wire rx_pin;
output tx_pin;
wire tx_pin;
output led_err;
wire led_err;

// ----------- Signal declarations -------- //
wire NET818;
wire NET830;
wire NET834;
wire rst_out;
wire [7:0] BUS873;
wire [7:0] BUS885;

// -------- Component instantiations -------//

uart_top U1
(
	.rx_data(BUS873),
	.tx_data(BUS885),
	.clk(clk),
	.rst(rst_out),
	.rx_framing_err(led_err),
	.rx_pin(rx_pin),
	.rx_valid(NET834),
	.tx_pin(tx_pin),
	.tx_ready(NET830),
	.tx_valid(NET818)
);



reset_sync U3
(
	.clk(clk),
	.rst_btn(rst_btn),
	.rst_out(rst_out)
);



fifo U4
(
	.clk(clk),
	.rst(rst_out),
	.in_data(BUS873[7:0]),
	.in_valid(NET834),
	.in_ready(),
	.out_data(BUS885[7:0]),
	.out_valid(NET818),
	.out_ready(NET830)
);



endmodule 
