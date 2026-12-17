setactivelib -work
#Compiling UUT module design files
comp -include $dsn\src\src\spi_test_ctrl.v
comp -include "$dsn\src\TestBench\spi_test_ctrl_TB.v"
asim +access +r spi_test_ctrl_tb

wave
wave -noreg clk
wave -noreg rst
wave -noreg btn
wave -noreg in_data
wave -noreg in_valid
wave -noreg in_last
wave -noreg in_ready
wave -noreg out_data
wave -noreg out_valid
wave -noreg led

run

#End simulation macro
