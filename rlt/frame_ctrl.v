 //-----------------------------------------------------------------------------
//
// Title       : frame_ctrl
// Design      : uart_spi
// Author      : bartekkozielec2@gmail.com
// Company     : AGH
//
//-----------------------------------------------------------------------------
//
// Description : 
//
//----------------------------------------------------------------------------------
`timescale 1ns / 1ps
module frame_ctrl
(
input wire clk,
input wire rst,
input wire [7:0] in_data,
input wire in_valid,
output wire in_ready,
output wire [7:0] spi_data,
output wire spi_valid,
output wire spi_last,
input wire spi_ready
);

localparam S_LEN=1'b0;
localparam S_DATA=1'b1;
reg state;
reg [7:0] cnt;
wire xfer;

always @(posedge clk)
	if(rst) begin
		state<=S_LEN;
		cnt<=0;
	end else begin
	case(state) 
		S_LEN:begin
			if(!in_valid || in_data==0)
				state<=S_LEN;
			else if (in_valid && in_data!=0) begin
				state<=S_DATA;
				cnt<=in_data;
			end
		end
		S_DATA: begin
			if(xfer && cnt==1) begin
				state<=S_LEN;
				cnt<=0;
			end else if(xfer) begin
				cnt<=cnt-1;	
			end
			
		end
		default:state<=S_LEN;
	endcase
	
	end	

assign xfer = (in_valid && spi_ready);
assign in_ready = (state==S_DATA) ? spi_ready:1'b1;
assign spi_valid = (state==S_DATA) ? in_valid:1'b0; 
assign spi_last = (state==S_DATA) ? (cnt==1):1'b0; 
assign spi_data = in_data; 


endmodule