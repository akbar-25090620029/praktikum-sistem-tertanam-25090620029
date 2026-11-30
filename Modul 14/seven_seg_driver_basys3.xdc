## ============================================================
## Jobsheet 14 - Prosedur 1: pin mapping untuk uji seven_seg_driver
## digit_value[3:0] -> SW0..SW3, seg[6:0] -> a..g, an[3:0] -> anoda
## Urutan seg: seg[0]=a ... seg[6]=g  (sesuai "gfedcba")
## ============================================================

## Switch -> digit_value
set_property PACKAGE_PIN V17 [get_ports {digit_value[0]}]
set_property PACKAGE_PIN V16 [get_ports {digit_value[1]}]
set_property PACKAGE_PIN W16 [get_ports {digit_value[2]}]
set_property PACKAGE_PIN W17 [get_ports {digit_value[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digit_value[*]}]

## Segmen seven-segment
set_property PACKAGE_PIN W7 [get_ports {seg[0]}]
set_property PACKAGE_PIN W6 [get_ports {seg[1]}]
set_property PACKAGE_PIN U8 [get_ports {seg[2]}]
set_property PACKAGE_PIN V8 [get_ports {seg[3]}]
set_property PACKAGE_PIN U5 [get_ports {seg[4]}]
set_property PACKAGE_PIN V5 [get_ports {seg[5]}]
set_property PACKAGE_PIN U7 [get_ports {seg[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[*]}]

## Anoda digit
set_property PACKAGE_PIN U2 [get_ports {an[0]}]
set_property PACKAGE_PIN U4 [get_ports {an[1]}]
set_property PACKAGE_PIN V4 [get_ports {an[2]}]
set_property PACKAGE_PIN W4 [get_ports {an[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {an[*]}]
