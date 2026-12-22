## INPUT A

set_property PACKAGE_PIN V17 [get_ports {A[0]}]
set_property PACKAGE_PIN V16 [get_ports {A[1]}]
set_property PACKAGE_PIN W16 [get_ports {A[2]}]

## INPUT B

set_property PACKAGE_PIN W17 [get_ports {B[0]}]
set_property PACKAGE_PIN W15 [get_ports {B[1]}]
set_property PACKAGE_PIN V15 [get_ports {B[2]}]

## MODE INPUT

set_property PACKAGE_PIN W14 [get_ports Mode]

## OPERATION SELECT INPUT

set_property PACKAGE_PIN W13 [get_ports {Op[0]}]
set_property PACKAGE_PIN V2  [get_ports {Op[1]}]

## OUTPUT Y

set_property PACKAGE_PIN U16 [get_ports {Y[0]}]
set_property PACKAGE_PIN E19 [get_ports {Y[1]}]
set_property PACKAGE_PIN U19 [get_ports {Y[2]}]

## CARRY OUTPUT

set_property PACKAGE_PIN V19 [get_ports Cout]

## ZERO OUTPUT

set_property PACKAGE_PIN W18 [get_ports Z]

## I/O STANDARD

set_property IOSTANDARD LVCMOS33 [get_ports {A[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {B[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports Mode]
set_property IOSTANDARD LVCMOS33 [get_ports {Op[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {Y[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports Cout]
set_property IOSTANDARD LVCMOS33 [get_ports Z]
