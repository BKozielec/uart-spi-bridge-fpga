						   //-----------------------------------------------------------------------------
//
// Title       : sipo
// Design      : uart_spi
// Author      : bartekkozielec2@gmail.com
// Company     : AGH
//
//-----------------------------------------------------------------------------
//
// Description : Serial in pararell out
//
//-----------------------------------------------------------------------------

`timescale 1ns / 1ps
module sipo 
#(
parameter WIDTH=8,
parameter LSB_FIRST=1
)(
input wire clk,
input wire rst,
input wire shift_en,
input wire sin,
output wire [WIDTH-1:0] dout
);

reg [WIDTH-1:0] temp_reg;

always @(posedge clk)															
	if(rst)
		temp_reg <= {WIDTH{1'b0}};  
	else if(shift_en)
		if(LSB_FIRST)
			temp_reg<={sin,temp_reg[WIDTH-1:1]};
		else
			temp_reg<={temp_reg[WIDTH-2:0],sin};	 
	assign dout=temp_reg;
			
		

endmodule