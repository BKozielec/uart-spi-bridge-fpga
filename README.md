UART–SPI Bridge (FPGA / Verilog)

A simple UART-to-SPI bridge written in Verilog for the Digilent Nexys4 DDR board (Xilinx Artix-7, xc7a100tcsg324-1).

A PC sends bytes over UART. The FPGA forwards them to an SPI device and sends the SPI response back to the PC over UART. The bridge does not interpret the data, so it works with any SPI device. On the board it was tested with the onboard ADXL362 accelerometer.

All modules are written from scratch, without IP cores.

Features
UART receiver and transmitter, 115200 baud, 8N1
SPI master, mode 0 (CPOL = 0, CPHA = 0), MSB first, 1 MHz SCLK
Synchronous FIFO with valid/ready handshake (parameterized width and depth)
Simple binary protocol with a length byte
One clock domain (100 MHz), no derived clocks — baud and SCLK timing use enable pulses
Input synchronizers for the UART RX line and the reset button
Architecture
PC ──UART──► uart_rx → rx_fifo → frame_ctrl → spi_master ──SPI──► device
                                                   │
PC ◄──UART── uart_tx ← tx_fifo ←───────────────────┘
Module	Function
uart_top	uart_rx + uart_tx + RX synchronizer
fifo (rx, depth 16)	buffers incoming bytes
frame_ctrl	reads the length byte and passes N bytes to the SPI master, marks the last one
spi_master	sends/receives bytes on SPI, controls cs_n
fifo (tx, depth 256)	buffers SPI responses (SPI is faster than UART)
reset_sync	synchronizes the reset button

Lower-level blocks: baud_gen, piso, sipo, sync2ff.

Protocol

Every frame from the PC starts with one length byte:

[N] [byte 1] [byte 2] ... [byte N]
N is the number of bytes to send over SPI (1–255, raw value, not ASCII).
cs_n goes low with the first data byte and goes high after byte N.
The FPGA sends back N bytes — one received byte for every sent byte (SPI is full duplex).
Example: read the ADXL362 device ID
	Hex	Binary
Send	03 0B 00 00	00000011 00001011 00000000 00000000
Receive	00 00 AD	00000000 00000000 10101101

0x0B = read register command, 0x00 = register address (DEVID_AD), last 0x00 = dummy byte. The ID 0xAD comes back in the third byte.

Repository structure
rtl/            synthesizable Verilog (modules and top levels)
rtl/test/       small top levels used for hardware tests
sim/            testbenches
constraints/    XDC files for Nexys4 DDR
bde/            original Active-HDL block diagrams
docs/           diagrams, waveforms, photos
Simulation

The testbenches show results as waveforms. They were run in Aldec Active-HDL, but they use plain Verilog and should work in other simulators.

Main testbench: sim/bridge_top_tb.v. It sends the frame 03 0B 00 00 over UART, uses a simple ADXL362 model on the SPI side and decodes the UART output. Expected result: 00 00 AD.

Other testbenches cover single modules (fifo, frame_ctrl, spi_master, UART).

Build (Vivado)
Create an RTL project for part xc7a100tcsg324-1.
Add all files from rtl/ (not the testbenches).
Add constraints/bridge_top.xdc.
Set bridge_top as top and generate the bitstream.
Hardware test
Program the board and connect the PROG/UART micro-USB cable.
Open a terminal that can send and show raw bytes, for example HTerm or RealTerm (PuTTY sends only text).
Settings: 115200 baud, 8 data bits, no parity, 1 stop bit, no flow control.
Send 03 0B 00 00 in HEX mode. You should receive 00 00 AD.

If the bridge does not answer (for example after a frame with a wrong length byte), press CPU RESET.

Pinout (Nexys4 DDR)
Signal	Pin	Board function
clk	E3	100 MHz clock
rst_btn	C12	CPU_RESET (active low)
rx_pin	C4	USB-UART (UART_TXD_IN)
tx_pin	D4	USB-UART (UART_RXD_OUT)
led_err	H17	LED0 — UART framing error
acl_sclk	F15	ADXL362 SCLK
acl_mosi	F14	ADXL362 MOSI
acl_miso	E15	ADXL362 MISO
acl_csn	D15	ADXL362 CS
