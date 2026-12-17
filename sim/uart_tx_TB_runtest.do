setactivelib -work
#Compiling UUT module design files
comp -include $dsn\src\src\uart_tx.v
comp -include "$dsn\src\TestBench\uart_tx_TB.v"
asim +access +r uart_tx_tb

wave
wave -noreg clk
wave -noreg rst
wave -noreg in_data
wave -noreg in_valid
wave -noreg in_ready
wave -noreg dut/tick
wave -noreg dut/load
wave -noreg dut/state 
wave -noreg dut/bit_cnt	
wave -noreg tx


run					  



#End simulation macro
