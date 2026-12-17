setactivelib -work
#Compiling UUT module design files
comp -include $dsn\src\src\frame_ctrl.v
comp -include "$dsn\src\TestBench\frame_ctrl_TB.v"
asim +access +r frame_ctrl_tb

asim +access +r frame_ctrl_tb
wave -noreg frame_ctrl_tb/f_data
wave -noreg frame_ctrl_tb/f_valid
wave -noreg frame_ctrl_tb/f_ready
wave -noreg frame_ctrl_tb/u_frame/state
wave -noreg frame_ctrl_tb/u_frame/cnt
wave -noreg frame_ctrl_tb/spi_data
wave -noreg frame_ctrl_tb/spi_valid
wave -noreg frame_ctrl_tb/spi_last
wave -noreg frame_ctrl_tb/spi_ready
wave -noreg frame_ctrl_tb/cs_n
wave -noreg frame_ctrl_tb/sclk
wave -noreg frame_ctrl_tb/mosi
wave -noreg frame_ctrl_tb/out_data
wave -noreg frame_ctrl_tb/out_valid
run 4 us

#End simulation macro
