setactivelib -work
#Compiling UUT module design files
comp -include $dsn\compile\spi_adxl_test.edn
comp -include "$dsn\src\TestBench\spi_adxl_test_TB.v"
asim +access +r spi_adxl_test_tb
wave -noreg spi_adxl_test_tb/btn
wave -noreg spi_adxl_test_tb/acl_csn
wave -noreg spi_adxl_test_tb/acl_sclk
wave -noreg spi_adxl_test_tb/acl_mosi
wave -noreg spi_adxl_test_tb/acl_miso
wave -noreg spi_adxl_test_tb/led
wave -noreg spi_adxl_test_tb/dut/U2/state
wave -noreg spi_adxl_test_tb/dut/U2/rx_cnt
run 40 us

#End simulation macro
