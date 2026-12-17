			//-----------------------------------------------------------------------------
//
// Title       : uart_rx
// Design      : uart_spi
// Author      : bartekkozielec2@gmail.com
// Company     : AGH
//
//-----------------------------------------------------------------------------
//
// Description : Uart receiver module
//
//-----------------------------------------------------------------------------

`timescale 1ns / 1ps

module uart_rx
#(
parameter CLK_FREQ = 100_000_000, 
parameter BAUD =115_200 
)(
input wire clk,
input wire rst,
input wire rx,
output wire [7:0] data,
output wire valid,
output wire framing_err
); 

wire shift_en;
wire half_tick;
wire clr;
wire tick; 

localparam S_IDLE = 2'b00;
localparam S_START = 2'b01;
localparam S_DATA = 2'b10;
localparam S_STOP = 2'b11; 
reg [1:0] state;
reg [2:0] bit_cnt;


baud_gen #(
.CLK_FREQ(CLK_FREQ),
.BAUD(BAUD)
) u_baud_gen (
.clk(clk),
.rst(rst),
.clr(clr),
.tick(tick),
.half_tick(half_tick)
);

sipo #(
.WIDTH(8),
.LSB_FIRST(1)
) u_sipo (
.clk(clk),
.rst(rst),
.shift_en(shift_en),
.sin(rx),
.dout(data)
); 	 

always @(posedge clk)
	if(rst) begin
		state<=S_IDLE;
		bit_cnt<=3'd0;
	end else begin
		case(state)
			S_IDLE: begin
				if(rx==1'b0) //bit startu
					state<=S_START;
			end
			S_START: begin
				if(half_tick && rx==0) begin
					state<=S_DATA;
					bit_cnt<=3'd0;
				end else if(half_tick && rx==1'b1) begin //nieprawidlowosc, wracamy na idle
					state<=S_IDLE;
				end
			end
			S_DATA: begin
				if(tick && bit_cnt==3'd7) begin
					state<=S_STOP;
				end else if(tick && bit_cnt<3'd7) begin 
					state<=S_DATA;
					bit_cnt<=bit_cnt +1;
				end
			end
			S_STOP: begin
				if(tick) begin
					state<=S_IDLE;
				end
			end
		default: state <= S_IDLE;
		endcase
			
	end
		
 assign clr= (state==S_IDLE || (state==S_START && half_tick));
 assign shift_en = (state==S_DATA && tick);
 assign valid = (state==S_STOP && tick &&rx==1);
 assign framing_err= (state==S_STOP && tick && rx==0);


endmodule
