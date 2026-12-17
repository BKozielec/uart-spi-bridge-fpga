`timescale 1ns / 1ps

module bridge_top_tb;

	localparam BIT = 8680;              // 1 bit UART przy 115200 [ns]

	reg  clk     = 1'b0;
	reg  rst_btn = 1'b0;                // CPU_RESETN, 0 = reset
	reg  rx_pin  = 1'b1;                // linia UART w spoczynku = 1
	wire tx_pin;
	wire led_err;
	wire acl_sclk;
	wire acl_mosi;
	wire acl_miso;
	wire acl_csn;

	bridge_top dut (
		.clk      (clk),
		.rst_btn  (rst_btn),
		.rx_pin   (rx_pin),
		.tx_pin   (tx_pin),
		.led_err  (led_err),
		.acl_sclk (acl_sclk),
		.acl_mosi (acl_mosi),
		.acl_miso (acl_miso),
		.acl_csn  (acl_csn)
	);

	always #5 clk = ~clk;               // 100 MHz

	// ---- "PC": wysylanie jednego bajtu na rx_pin (8N1, LSB first) ----
	task send_byte(input [7:0] b);
		integer i;
		begin
			rx_pin = 1'b0;  #BIT;       // start
			for (i = 0; i < 8; i = i + 1) begin
				rx_pin = b[i]; #BIT;    // dane
			end
			rx_pin = 1'b1;  #BIT;       // stop
		end
	endtask

	// ---- "PC": odbior z tx_pin -> tx_byte ----
	reg [7:0] tx_byte   = 8'h00;        // ostatni bajt odeslany przez FPGA
	reg       tx_strobe = 1'b0;         // impuls przy kazdym odebranym bajcie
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

	// ---- prosty model ADXL362 ----
	// po opadnieciu cs_n wystawia na MISO: 00, 00, AD (MSB first)
	reg [23:0] slv = 24'h000000;
	assign acl_miso = slv[23];

	always @(negedge acl_csn)
		slv <= 24'h0000AD;

	always @(negedge acl_sclk)
		if (!acl_csn)
			slv <= {slv[22:0], 1'b0};

	// ---- pobudzenie: ramka 03 0B 00 00 (odczyt ID) ----
	initial begin
		#200 rst_btn = 1'b1;
		#1000;
		send_byte(8'h03);               // dlugosc: 3 bajty
		send_byte(8'h0B);               // komenda: odczyt rejestru
		send_byte(8'h00);               // adres: DEVID_AD
		send_byte(8'h00);               // dummy
	end

endmodule