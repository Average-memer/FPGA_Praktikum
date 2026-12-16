# ModelSim simulation script for Lauflicht (top-level)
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

vcom -93 -work work "$PROJ_DIR/clock_divider.vhd"
vcom -93 -work work "$PROJ_DIR/pattern_gen.vhd"
vcom -93 -work work "$PROJ_DIR/output_files/double_dabble.vhd"
vcom -93 -work work "$PROJ_DIR/segment_display_driver.vhd"
vcom -93 -work work "$PROJ_DIR/Lauflicht.vhd"
vcom -93 -work work "$PROJ_DIR/tb_Lauflicht.vhd"

vsim -t 1ps -L work -voptargs="+acc" work.tb_Lauflicht

add wave -divider "Testbench Ports"
add wave sim:/tb_Lauflicht/clk
add wave sim:/tb_Lauflicht/rst_button_in
add wave sim:/tb_Lauflicht/start_stop_button_in
add wave sim:/tb_Lauflicht/load_pattern_button_in
add wave sim:/tb_Lauflicht/slower_button_in
add wave -radix binary sim:/tb_Lauflicht/pattern_buttons_in
add wave -radix binary sim:/tb_Lauflicht/LEDS_out
add wave -radix binary sim:/tb_Lauflicht/seven_segments_out

add wave -divider "Internal Signals (UUT)"
add wave sim:/tb_Lauflicht/uut/divided_clk
add wave -radix unsigned sim:/tb_Lauflicht/uut/counter_wire
add wave sim:/tb_Lauflicht/uut/rst
add wave -radix unsigned sim:/tb_Lauflicht/uut/thousands_vector
add wave -radix unsigned sim:/tb_Lauflicht/uut/hundreds_vector
add wave -radix unsigned sim:/tb_Lauflicht/uut/tens_vector
add wave -radix unsigned sim:/tb_Lauflicht/uut/ones_vector

add wave -divider "Clock Divider (UUT)"
add wave -radix unsigned sim:/tb_Lauflicht/uut/clock_divider/counter
add wave sim:/tb_Lauflicht/uut/clock_divider/toggle_run
add wave sim:/tb_Lauflicht/uut/clock_divider/current_state
add wave sim:/tb_Lauflicht/uut/clock_divider/last_state
add wave -radix binary sim:/tb_Lauflicht/uut/clock_divider/divisor

add wave -divider "Pattern Generator (UUT)"
add wave sim:/tb_Lauflicht/uut/pattern_generator/going_right
add wave -radix binary sim:/tb_Lauflicht/uut/pattern_generator/shift_register
add wave -radix unsigned sim:/tb_Lauflicht/uut/pattern_generator/bounce_count

add wave -divider "Double Dabble (UUT)"
add wave -radix hexadecimal sim:/tb_Lauflicht/uut/double_dabble/reg
add wave -radix unsigned sim:/tb_Lauflicht/uut/double_dabble/counter

view structure
view signals
run -all
wave zoom full
