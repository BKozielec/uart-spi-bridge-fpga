setactivelib -work
#Compiling UUT module design files
comp -include $dsn\compile\bridge_top.v
comp -include "$dsn\src\TestBench\bridge_top_TB.v"
asim +access +r bridge_top_tb

wave -noreg bridge_top_tb/rx_pin
wave -noreg bridge_top_tb/acl_csn
wave -noreg bridge_top_tb/acl_sclk
wave -noreg bridge_top_tb/acl_mosi
wave -noreg bridge_top_tb/acl_miso
wave -noreg bridge_top_tb/tx_pin
wave -noreg bridge_top_tb/tx_byte
wave -noreg bridge_top_tb/tx_strobe
wave -noreg bridge_top_tb/led_err
run 500 us


#End simulation macro
