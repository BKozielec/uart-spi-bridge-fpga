setactivelib -work
#Compiling UUT module design files
comp -include $dsn\src\src\baud_gen.v
comp -include "$dsn\src\TestBench\baud_gen_TB.v"
asim +access +r baud_gen_tb

wave
wave -noreg clk
wave -noreg rst
wave -noreg clr
wave -noreg tick
wave -noreg half_tick

run

#End simulation macro
