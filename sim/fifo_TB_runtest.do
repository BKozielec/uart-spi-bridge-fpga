setactivelib -work
#Compiling UUT module design files
comp -include $dsn\src\src\fifo.v
comp -include "$dsn\src\TestBench\fifo_TB.v"
asim +access +r fifo_tb

wave -noreg fifo_tb/clk
wave -noreg fifo_tb/in_data
wave -noreg fifo_tb/in_valid
wave -noreg fifo_tb/in_ready
wave -noreg fifo_tb/out_data
wave -noreg fifo_tb/out_valid
wave -noreg fifo_tb/out_ready
wave -noreg fifo_tb/dut/wr
wave -noreg fifo_tb/dut/rd
wave -noreg fifo_tb/dut/wr_ptr
wave -noreg fifo_tb/dut/rd_ptr
wave -noreg fifo_tb/dut/count
run 350 ns

#End simulation macro
