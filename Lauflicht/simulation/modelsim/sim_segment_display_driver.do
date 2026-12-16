# ModelSim simulation script for segment_display_driver
transcript on

if {[file exists "../../Lauflicht.qpf"]} {
	set PROJ_DIR "../.."
} else {
	set PROJ_DIR "."
}

if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work "$PROJ_DIR/segment_display_driver.vhd"
vcom -93 -work work "$PROJ_DIR/tb_segment_display_driver.vhd"

vsim -t 1ps -L work -voptargs="+acc" work.tb_segment_display_driver

add wave -divider "Testbench Ports"
add wave sim:/tb_segment_display_driver/clk
add wave sim:/tb_segment_display_driver/rst
add wave -radix unsigned sim:/tb_segment_display_driver/num_in
add wave -radix binary sim:/tb_segment_display_driver/segments_out

add wave -divider "Internal Signals (UUT)"
add wave sim:/tb_segment_display_driver/uut/*

view structure
view signals
run -all
wave zoom full
