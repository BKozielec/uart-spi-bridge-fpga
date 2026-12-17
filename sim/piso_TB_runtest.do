setactivelib -work
#Compiling UUT module design files
comp -include $dsn\src\src\piso.v
comp -include "$dsn\src\TestBench\piso_TB.v"
asim +access +r piso_tb

wave
wave -noreg clk
wave -noreg rst
wave -noreg load
wave -noreg din
wave -noreg shift_en
wave -noreg sout

run

#End simulation macro
