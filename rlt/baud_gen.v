 //-----------------------------------------------------------------------------
//
// Title       : baud_gen
// Design      : uart_spi
// Author      : bartekkozielec2@gmail.com
// Company     : AGH
//
//-----------------------------------------------------------------------------
//
// Description : Baud tick generator
//
//-----------------------------------------------------------------------------

`timescale 1ns / 1ps

module baud_gen
#(
parameter CLK_FREQ=100_000_000,
parameter BAUD = 115_200
)(
input wire clk,
input wire rst,
input wire clr,
output wire tick,
output wire half_tick
);

localparam CLK_DIV =(CLK_FREQ + BAUD/2)/BAUD;  //liczba cykli zegara na jeden bit 
localparam COUNT_W = $clog2(CLK_DIV); //clog2(N) = log_2(N) - ilosc bitow potrzebn¹ dla liczby CLK_DIV
reg [COUNT_W-1:0] count; 

reg half_tick_r;
reg tick_r; 

always @(posedge clk) begin
	if(rst || clr) begin
		count<=1'b0;
		half_tick_r<=1'b0;
		tick_r<=1'b0; 
		 	
	end else begin
		tick_r <= (count == CLK_DIV - 1);
        half_tick_r <= (count == (CLK_DIV / 2) - 1);
		if(count== CLK_DIV-1)
			count<=1'b0;			//licznik rosnie do CLK_DIV-1
		else
			count<=count+1;
		end
	end

	assign tick = tick_r;
	assign half_tick = half_tick_r;

endmodule
