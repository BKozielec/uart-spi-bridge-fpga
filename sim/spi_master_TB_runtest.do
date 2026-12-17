setactivelib -work
#Compiling UUT module design files
comp -include $dsn\src\src\spi_master.v
comp -include "$dsn\src\TestBench\spi_master_TB.v"
asim +access +r spi_master_tb

wave
wave -noreg clk
wave -noreg dut/tick 
wave -noreg dut/state
wave -noreg in_data
wave -noreg in_valid
wave -noreg in_last
wave -noreg in_ready
wave -noreg dut/edge_cnt
wave -noreg cs_n
wave -noreg sclk
wave -noreg mosi
wave -noreg dut/sample_en
wave -noreg dut/shift_out_en
wave -noreg out_data
wave -noreg out_valid

run

#End simulation macro
