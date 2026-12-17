setactivelib -work
#Compiling UUT module design files
comp -include $dsn\src\src\sipo.v
comp -include "$dsn\src\TestBench\sipo_TB.v"
asim +access +r sipo_tb

wave
wave -noreg clk
wave -noreg rst
wave -noreg shift_en
wave -noreg sin
wave -noreg dout

run

#End simulation macro
