

------------xdc------------------------------
# 1. Route your clock input to the far-left slide switch (SW15)
set_property PACKAGE_PIN R2 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]

# 2. Force Vivado to allow the switch to act as a clock network
set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets -of_objects [get_ports clk]]

## RESET - BTNC
set_property PACKAGE_PIN V1 [get_ports rst]
set_property IOSTANDARD LVCMOS33 [get_ports rst]

## READ/WRITE CONTROL - SW14
set_property PACKAGE_PIN T1 [get_ports RW]
set_property IOSTANDARD LVCMOS33 [get_ports RW]

## DATA INPUT - SW7 to SW0
set_property PACKAGE_PIN V17 [get_ports {Din[0]}]
set_property PACKAGE_PIN V16 [get_ports {Din[1]}]
set_property PACKAGE_PIN W16 [get_ports {Din[2]}]
set_property PACKAGE_PIN W17 [get_ports {Din[3]}]
set_property PACKAGE_PIN W15 [get_ports {Din[4]}]
set_property PACKAGE_PIN V15 [get_ports {Din[5]}]
set_property PACKAGE_PIN W14 [get_ports {Din[6]}]
set_property PACKAGE_PIN W13 [get_ports {Din[7]}]

set_property IOSTANDARD LVCMOS33 [get_ports {Din[*]}]

## DATA OUTPUT - LED7 to LED0
set_property PACKAGE_PIN U16 [get_ports {Dout[0]}]
set_property PACKAGE_PIN E19 [get_ports {Dout[1]}]
set_property PACKAGE_PIN U19 [get_ports {Dout[2]}]
set_property PACKAGE_PIN V19 [get_ports {Dout[3]}]
set_property PACKAGE_PIN W18 [get_ports {Dout[4]}]
set_property PACKAGE_PIN U15 [get_ports {Dout[5]}]
set_property PACKAGE_PIN U14 [get_ports {Dout[6]}]
set_property PACKAGE_PIN V14 [get_ports {Dout[7]}]

set_property IOSTANDARD LVCMOS33 [get_ports {Dout[*]}]