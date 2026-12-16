# ModelSim simulation script for pattern_gen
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

vcom -93 -work work "$PROJ_DIR/pattern_gen.vhd"
vcom -93 -work work "$PROJ_DIR/tb_pattern_gen.vhd"

vsim -t 1ps -L work -voptargs="+acc" work.tb_pattern_gen

add wave -divider "Testbench Ports"
add wave sim:/tb_pattern_gen/clk
add wave sim:/tb_pattern_gen/shift_clk
add wave sim:/tb_pattern_gen/rst
add wave sim:/tb_pattern_gen/load_pattern
add wave -radix binary sim:/tb_pattern_gen/buttons
add wave -radix binary sim:/tb_pattern_gen/leds
add wave -radix unsigned sim:/tb_pattern_gen/bounce_count_out

add wave -divider "Internal Signals (UUT)"
add wave sim:/tb_pattern_gen/uut/going_right
add wave -radix binary sim:/tb_pattern_gen/uut/shift_register
add wave -radix unsigned sim:/tb_pattern_gen/uut/bounce_count

view structure
view signals
run -all
wave zoom full
