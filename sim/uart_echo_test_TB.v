`timescale 1ns / 1ps

module uart_echo_test_tb;

    reg  clk     = 0;
    reg  rst_btn = 1;          // przycisk aktywny niskim: 1 = puszczony
    reg  rx_pin  = 1;          // linia w spoczynku = 1
    wire tx_pin;
    wire led_err;

    localparam BIT = 8680;     // 1 bit przy 115200 baud = 868 taktow * 10 ns

    always #5 clk = ~clk;

    uart_echo_test dut (
        .clk     (clk),
        .rst_btn (rst_btn),
        .rx_pin  (rx_pin),
        .tx_pin  (tx_pin),
        .led_err (led_err)
    );

    initial begin
        // wcisniecie i puszczenie przycisku reset
        #100  rst_btn = 0;
        #100  rst_btn = 1;
        #1000;

        // "komputer" wysyla 0x41 = 0100_0001, LSB first: 1,0,0,0,0,0,1,0
        rx_pin = 0; #BIT;   // START
        rx_pin = 1; #BIT;   // D0
        rx_pin = 0; #BIT;   // D1
        rx_pin = 0; #BIT;   // D2
        rx_pin = 0; #BIT;   // D3
        rx_pin = 0; #BIT;   // D4
        rx_pin = 0; #BIT;   // D5
        rx_pin = 1; #BIT;   // D6
        rx_pin = 0; #BIT;   // D7
        rx_pin = 1; #BIT;   // STOP

        #(12*BIT);          // czas na wyslanie echa
        $finish;
    end

endmodule