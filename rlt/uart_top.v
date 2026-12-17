//-----------------------------------------------------------------------------
//
// Title       : 
// Design      : uart_spi
// Author      : 
// Company     : 
//
//-----------------------------------------------------------------------------
//
// File        : C:\My_Designs\UART_SPI\compile\uart_top.v
// Generated   : Thu Dec 17 14:47:51 2026
// From        : C:\My_Designs\UART_SPI\src\src\uart_top.bde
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

module uart_top (clk,rst,rx_pin,tx_ready,tx_pin,rx_framing_err,rx_data,rx_valid,tx_valid,tx_data) ;

// ------------ Port declarations --------- //
input clk;
wire clk;
input rst;
wire rst;
input rx_pin;
wire rx_pin;
output tx_ready;
wire tx_ready;
output tx_pin;
wire tx_pin;
output rx_framing_err;
wire rx_framing_err;
output [7:0] rx_data;
wire [7:0] rx_data;
output rx_valid;
wire rx_valid;
input tx_valid;
wire tx_valid;
input [7:0] tx_data;
wire [7:0] tx_data;

// ----------- Signal declarations -------- //
wire NET657;

// -------- Component instantiations -------//

uart_rx U1
(
	.clk(clk),
	.rst(rst),
	.rx(NET657),
	.data(rx_data),
	.valid(rx_valid),
	.framing_err(rx_framing_err)
);



uart_tx U2
(
	.clk(clk),
	.rst(rst),
	.in_data(tx_data),
	.in_valid(tx_valid),
	.in_ready(tx_ready),
	.tx(tx_pin)
);



sync2ff U3
(
	.clk(clk),
	.rst(rst),
	.d_async(rx_pin),
	.q_sync(NET657)
);



endmodule 
