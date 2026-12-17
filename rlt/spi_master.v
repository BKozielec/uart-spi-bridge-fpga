 //-----------------------------------------------------------------------------
//
// Title       : spi_master
// Design      : uart_spi
// Author      : bartekkozielec2@gmail.com
// Company     : AGH
//
//-----------------------------------------------------------------------------
//
// Description : master -> FPGA
//
//-----------------------------------------------------------------------------

`timescale 1ns / 1ps


module spi_master
#(
	parameter CLK_FREQ=100_000_000,
	parameter SCLK_FREQ=1_000_000
)(
	input wire clk,
	input wire rst,
	input wire [7:0] in_data,
	input wire in_valid,
	input wire in_last,
	output wire in_ready,
	output wire [7:0] out_data,
	output wire out_valid,
	
	output wire sclk,
	output wire mosi,
	input wire	miso,
	output wire	cs_n
);


	wire tick;
	wire clr;
	wire load;
	wire sample_en;
	wire shift_out_en;
	
	reg [2:0] state;
	reg [3:0] edge_cnt;
	reg sclk_r;
	reg last_r;
	reg out_valid_r; 
	
	localparam S_IDLE=3'b000;
	localparam S_CS_SETUP=3'b001;
	localparam S_TRANSFER=3'b010;
	localparam S_WAIT=3'b011;
	localparam S_CS_HOLD=3'b100;
	
	
	
sipo #(
	.WIDTH(8),
	.LSB_FIRST(0)
) u_sipo (
	.clk(clk),
	.rst(rst),
	.shift_en(sample_en),
	.sin(miso),
	.dout(out_data)
); 


piso #(
	.WIDTH(8),
	.LSB_FIRST(0)
) u_piso (
	.clk(clk),
	.rst(rst),
	.load(load),
	.din(in_data),
	.shift_en(shift_out_en),
	.sout(mosi)
);


baud_gen #(
	.CLK_FREQ(CLK_FREQ),
	.BAUD(2*SCLK_FREQ)
) u_baud_gen (
	.clk(clk),
	.rst(rst),
	.clr(clr),
	.tick(tick),
	.half_tick()
); 

always @(posedge clk)
	if(rst) begin
		state<=S_IDLE;
		edge_cnt    <= 4'd0;
		sclk_r      <= 1'b0;
		last_r      <= 1'b0;
		out_valid_r <= 1'b0;
	end
	else begin
		out_valid_r <= 1'b0;
		case(state)
			S_IDLE: begin
				if(in_valid) begin
					state<=S_CS_SETUP;
					last_r <= in_last;
				end
			end
			S_CS_SETUP: begin
				if(tick) begin
					state<=S_TRANSFER;
					edge_cnt<=4'd0;
				end 
				
			end
			S_TRANSFER: begin
				if(tick && edge_cnt <4'd15) begin
					edge_cnt<=edge_cnt+1;
					sclk_r <= ~sclk_r;
					
				end else if(tick && last_r==0) begin
					state<=S_WAIT;
					sclk_r <= ~sclk_r;
					out_valid_r <= 1'b1;
				end else if(tick && last_r==1) begin
					state<=S_CS_HOLD;
					sclk_r <= ~sclk_r;
					out_valid_r <= 1'b1;
				end
			end
			S_WAIT: begin
				if(in_valid) begin
					state<=S_TRANSFER;
					edge_cnt <= 4'd0;
					last_r <= in_last;
				end
			end
			S_CS_HOLD: begin
				if(tick)
					state<=S_IDLE;
		end
		default: state<=S_IDLE;
		endcase
		
			
	end
	
	assign cs_n = (state==S_IDLE);
	assign in_ready= (state==S_IDLE || state==S_WAIT);
	assign load =(in_valid && in_ready);
	assign clr = (state==S_IDLE || state==S_WAIT);
	assign sample_en = (tick && state==S_TRANSFER && sclk_r==0); //zaraz zbocze rise
	assign shift_out_en = (tick && state==S_TRANSFER && sclk_r==1); //zaraz zbocze fall
	assign sclk=sclk_r;
	assign out_valid = out_valid_r;
									 



endmodule

