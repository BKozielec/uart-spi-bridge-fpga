## =============================================================
## uart_echo_test.xdc - Nexys4 DDR Rev. C
## Top-level: uart_echo_test
## Porty: clk, rst_btn, rx_pin, tx_pin, led_err
## =============================================================

## Zegar 100 MHz
set_property -dict { PACKAGE_PIN E3    IOSTANDARD LVCMOS33 } [get_ports { clk }]; #IO_L12P_T1_MRCC_35 Sch=clk100mhz
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports { clk }];

## Reset: przycisk CPU_RESETN (aktywny niskim -> reset_sync ACTIVE_LOW = 1)
set_property -dict { PACKAGE_PIN C12   IOSTANDARD LVCMOS33 } [get_ports { rst_btn }]; #IO_L3P_T0_DQS_AD1P_15 Sch=cpu_resetn

## USB-UART
## UART_TXD_IN  = dane Z komputera DO FPGA   -> wejscie rx_pin
## UART_RXD_OUT = dane Z FPGA DO komputera   -> wyjscie tx_pin
set_property -dict { PACKAGE_PIN C4    IOSTANDARD LVCMOS33 } [get_ports { rx_pin }]; #IO_L7P_T1_AD6P_35 Sch=uart_txd_in
set_property -dict { PACKAGE_PIN D4    IOSTANDARD LVCMOS33 } [get_ports { tx_pin }]; #IO_L11N_T1_SRCC_35 Sch=uart_rxd_out

## Dioda LED0: blad ramki
set_property -dict { PACKAGE_PIN H17   IOSTANDARD LVCMOS33 } [get_ports { led_err }]; #IO_L18P_T2_A24_15 Sch=led[0]

## Napiecie konfiguracji (usuwa ostrzezenie DRC w Vivado)
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
