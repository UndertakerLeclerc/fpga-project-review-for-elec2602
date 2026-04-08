## 200 MHz differential clock
set_property PACKAGE_PIN R4 [get_ports clk_p]
set_property PACKAGE_PIN T4 [get_ports clk_n]
set_property IOSTANDARD LVDS_25 [get_ports clk_p]
set_property IOSTANDARD LVDS_25 [get_ports clk_n]
create_clock -name sys_clk -period 5.000 [get_ports clk_p]

## UART TX
set_property PACKAGE_PIN AB15 [get_ports uart_txd]
set_property IOSTANDARD LVCMOS33 [get_ports uart_txd]

## Reset button (active low on board)
set_property PACKAGE_PIN T6 [get_ports reset_n]
set_property IOSTANDARD LVCMOS33 [get_ports reset_n]

## User LED on core board
set_property PACKAGE_PIN W5 [get_ports led]
set_property IOSTANDARD LVCMOS33 [get_ports led]