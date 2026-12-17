`timescale 1ns / 1ps

module uart_echo_fifo_tb;

	localparam BIT = 8680;              

	reg  clk     = 1'b0;
	reg  rst_btn = 1'b0;                
	reg  rx_pin  = 1'b1;                
	wire tx_pin;
	wire led_err;

	uart_echo_fifo dut (
		.clk     (clk),
		.rst_btn (rst_btn),
		.rx_pin  (rx_pin),
		.tx_pin  (tx_pin),
		.led_err (led_err)
	);

	always #5 clk = ~clk;               

	
	task send_byte(input [7:0] b);
		integer i;
		begin
			rx_pin = 1'b0;  #BIT;      
			for (i = 0; i < 8; i = i + 1) begin
				rx_pin = b[i]; #BIT;    
			end
			rx_pin = 1'b1;  #BIT;       
		end
	endtask

	
	reg [7:0] tx_byte   = 8'h00;        
	reg       tx_strobe = 1'b0;         
	integer   k;

	always @(negedge tx_pin) begin
		#(BIT/2);                       
		if (tx_pin == 1'b0) begin
			for (k = 0; k < 8; k = k + 1) begin
				#BIT;
				tx_byte[k] = tx_pin;
			end
			#BIT;                      
			tx_strobe = 1'b1;
			#100 tx_strobe = 1'b0;
		end
	end

	initial begin
		#200 rst_btn = 1'b1;
		#1000;
		send_byte("H"); send_byte("E"); send_byte("L"); send_byte("L");
		send_byte("O"); send_byte(" "); send_byte("F"); send_byte("P");
		send_byte("G"); send_byte("A");
	end

endmodule