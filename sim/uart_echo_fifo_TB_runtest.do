setactivelib -work
#Compiling UUT module design files
comp -include $dsn\compile\uart_echo_fifo.v
comp -include "$dsn\src\TestBench\uart_echo_fifo_TB.v"
asim +access +r uart_echo_fifo_tb

wave -noreg uart_echo_fifo_tb/rx_pin
wave -noreg uart_echo_fifo_tb/tx_pin
wave -noreg uart_echo_fifo_tb/tx_byte
wave -noreg uart_echo_fifo_tb/tx_strobe
wave -noreg uart_echo_fifo_tb/led_err
wave -noreg uart_echo_fifo_tb/dut/U4/count
wave -noreg uart_echo_fifo_tb/dut/U4/out_valid
wave -noreg uart_echo_fifo_tb/dut/U4/out_ready


run 1 ms



#End simulation macro
