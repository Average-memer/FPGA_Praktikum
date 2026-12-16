# ModelSim simulation script for clock_divider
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
vcom -93 -work work "$PROJ_DIR/tb_clock_divider.vhd"

vsim -t 1ps -L work -voptargs="+acc" work.tb_clock_divider

add wave -divider "Testbench Ports"
add wave sim:/tb_clock_divider/clk_in
add wave sim:/tb_clock_divider/rst
add wave sim:/tb_clock_divider/start_stop_button
add wave sim:/tb_clock_divider/slower_button
add wave sim:/tb_clock_divider/clk_out
add wave -radix unsigned sim:/tb_clock_divider/counter_out

add wave -divider "Internal Signals (UUT)"
add wave -radix unsigned sim:/tb_clock_divider/uut/counter
add wave sim:/tb_clock_divider/uut/toggle_run
add wave sim:/tb_clock_divider/uut/current_state
add wave sim:/tb_clock_divider/uut/last_state
add wave -radix binary sim:/tb_clock_divider/uut/divisor

view structure
view signals
run -all
wave zoom full
