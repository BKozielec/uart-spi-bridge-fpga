setactivelib -work
#Compiling UUT module design files
comp -include $dsn\src\src\uart_rx.v
comp -include "$dsn\src\TestBench\uart_rx_TB.v"
asim +access +r uart_rx_tb

wave
wave -noreg clk
wave -noreg rst
wave -noreg rx
wave -noreg dut/state
wave -noreg dut/u_baud_gen/count
wave -noreg dut/half_tick
wave -noreg dut/clr
wave -noreg dut/tick
wave -noreg dut/shift_en
wave -noreg dut/bit_cnt
wave -noreg data
wave -noreg valid
wave -noreg framing_err

run

#End simulation macro
