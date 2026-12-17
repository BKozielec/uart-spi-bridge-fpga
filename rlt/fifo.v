//-----------------------------------------------------------------------------
//
// Title       : fifo
// Design      : uart_spi
// Author      : bartekkozielec2@gmail.com
// Company     : AGH
//
//-----------------------------------------------------------------------------
//
// Description :first in first out
//
//-----------------------------------------------------------------------------

`timescale 1ns / 1ps

module fifo
#(
	parameter WIDTH=8,
	parameter DEPTH = 16
)(
	input  wire clk,
	input  wire rst,
	input  wire [WIDTH-1:0] in_data,
	input  wire in_valid,
	output wire in_ready,
	output wire [WIDTH-1:0] out_data,
	output wire out_valid,
	input  wire out_ready
);

localparam PTR_W = $clog2(DEPTH);      
localparam CNT_W = $clog2(DEPTH) + 1; 

reg [WIDTH-1:0] mem [0:DEPTH-1]; //16 komórek fifo w ka¿dej bajt,      
reg [PTR_W-1:0] wr_ptr;
reg [PTR_W-1:0] rd_ptr;
reg [CNT_W-1:0] count;

wire wr;
wire rd;

always @(posedge clk) begin
	if(wr)						//wpisujemy dane do pamieci pod wzkaznik wr_ptr;
		mem[wr_ptr]<=in_data;
end

always @(posedge clk) begin
	if(rst) begin
		wr_ptr<={PTR_W{1'b0}};
		rd_ptr<={PTR_W{1'b0}};
		count <= {CNT_W{1'b0}};
	end else begin
		if (wr)
			wr_ptr <= wr_ptr + 1'b1;
		if (rd)
			rd_ptr <= rd_ptr + 1'b1;
		
		case ({wr, rd})
			2'b10:   count <= count + 1'b1; //zapis   
			2'b01:   count <= count - 1'b1; //oczyt  
			default: count <= count;    //reszta     
		endcase
	end
end

assign wr = (in_valid && in_ready);
assign rd = (out_valid && out_ready);
assign in_ready = (count!=DEPTH);
assign out_valid = (count!=0);
assign out_data = mem[rd_ptr];



	
endmodule
