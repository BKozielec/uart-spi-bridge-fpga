
// Title       : spi_test_ctrl
// Design      : uart_spi
// Author      : bartekkozielec2@gmail.com
// Company     : AGH
//
//-----------------------------------------------------------------------------
//
// Description : Sterownik testowy dla spi_master.
//               Po wcisnieciu przycisku wykonuje jedna transakcje SPI
//               odczytu rejestru ADXL362:
//                 bajt 1: komenda odczytu  (CMD_READ = 0x0B)
//                 bajt 2: adres rejestru   (REG_ADDR = 0x00, DEVID_AD)
//                 bajt 3: dummy 0x00       (in_last = 1)
//               Bajt odebrany w trzecim bajcie transakcji trafia na led[7:0].
//               Oczekiwana wartosc dla DEVID_AD: 0xAD.	AD-analog devices
//-----------------------------------------------------------------------------

`timescale 1ns / 1ps

module spi_test_ctrl
#(
	parameter [7:0] CMD_READ = 8'h0B,
	parameter [7:0] REG_ADDR = 8'h00
)(
	input  wire       clk,
	input  wire       rst,
	input  wire       btn,        

	
	output wire [7:0] in_data,
	output wire       in_valid,
	output wire       in_last,
	input  wire       in_ready,
	input  wire [7:0] out_data,
	input  wire       out_valid,

	output reg  [7:0] led
);

	localparam S_IDLE   = 3'd0;
	localparam S_CMD    = 3'd1;
	localparam S_ADDR   = 3'd2;
	localparam S_DUMMY  = 3'd3;
	localparam S_RESULT = 3'd4;

	reg [2:0] state;
	reg [1:0] rx_cnt;            

	
	reg btn_ff1, btn_ff2, btn_d;
	wire btn_pulse;

	always @(posedge clk) begin
		if (rst) begin
			btn_ff1 <= 1'b0;
			btn_ff2 <= 1'b0;
			btn_d   <= 1'b0;
		end else begin				  //wciesniecie przyciksu generuje dokladnie jeden takt zegara
			btn_ff1 <= btn;
			btn_ff2 <= btn_ff1;
			btn_d   <= btn_ff2;
		end
	end

	assign btn_pulse = btn_ff2 & ~btn_d;  


	always @(posedge clk) begin
		if (rst) begin
			state  <= S_IDLE;
			rx_cnt <= 2'd0;
			led    <= 8'h00;
		end else begin
			if (out_valid)
				rx_cnt <= rx_cnt + 2'd1;  //licznik bajtow, zeby wiedziec ze 3 na led wysiwetlamy(DATA)

			case (state)
				S_IDLE: begin
					if (btn_pulse) begin
						state  <= S_CMD;
						rx_cnt <= 2'd0;
					end
				end
				S_CMD: begin                       
					if (in_ready)
						state <= S_ADDR;
				end
				S_ADDR: begin
					if (in_ready)
						state <= S_DUMMY;
				end
				S_DUMMY: begin
					if (in_ready)
						state <= S_RESULT;
				end
				S_RESULT: begin                    
					if (out_valid && rx_cnt == 2'd2) begin
						led   <= out_data;
						state <= S_IDLE;
					end
				end
				default: state <= S_IDLE;
			endcase
		end
	end

	assign in_valid = (state == S_CMD) || (state == S_ADDR) || (state == S_DUMMY);
	assign in_last  = (state == S_DUMMY);
	assign in_data  = (state == S_CMD)  ? CMD_READ :
	                  (state == S_ADDR) ? REG_ADDR :
	                                      8'h00;

endmodule