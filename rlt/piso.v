//-----------------------------------------------------------------------------
//
// Title       : piso
// Design      : uart_spi
// Author      : bartekkozielec2@gmail.com
// Company     : AGH
//
//-----------------------------------------------------------------------------
//
// Description : Pararell in serial out 
//
//-----------------------------------------------------------------------------

`timescale 1ps / 1ps

module piso 
#(
parameter WIDTH = 8, // okresla d³ugosc ramki
parameter LSB_FIRST =1 //1= pierwszy wychodzi LSB, 0= pierwszy wychodzi MSB
)(
input wire clk,
input wire rst,
input wire load,
input wire [WIDTH-1:0] din,
input wire shift_en,
output wire sout
);

reg [WIDTH-1:0] temp_reg;

always@(posedge clk)
	if(rst)
		temp_reg <={WIDTH{1'b1}}; // Stan IDLE = 1, restet ustawia idle
	else if(load)
		temp_reg<=din;
	else if(shift_en)
		if(LSB_FIRST)
			temp_reg <={1'b1, temp_reg[WIDTH-1:1]};
		else
			temp_reg <={temp_reg[WIDTH-2:0],1'b1}; 
	
		assign sout = LSB_FIRST ? temp_reg[0] : temp_reg[WIDTH-1];
	
endmodule
