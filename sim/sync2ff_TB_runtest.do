setactivelib -work
#Compiling UUT module design files
comp -include $dsn\src\src\sync2ff.v
comp -include "$dsn\src\TestBench\sync2ff_TB.v"
asim +access +r sync2ff_tb

wave
wave -noreg clk
wave -noreg pc_clk
wave -noreg rst
wave -noreg d_async
wave -noreg dut/ff1
wave -noreg dut/ff2
wave -noreg q_sync

run

#End simulation macro
