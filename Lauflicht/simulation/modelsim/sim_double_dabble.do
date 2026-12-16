# ModelSim simulation script for double_dabble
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

vcom -93 -work work "$PROJ_DIR/double_dabble.vhd"
vcom -93 -work work "$PROJ_DIR/tb_double_dabble.vhd"

vsim -t 1ps -L work -voptargs="+acc" work.tb_double_dabble

add wave -divider "Testbench Ports"
add wave sim:/tb_double_dabble/clk
add wave sim:/tb_double_dabble/rst
add wave -radix unsigned sim:/tb_double_dabble/decimal
add wave -radix unsigned sim:/tb_double_dabble/BCD_thousands
add wave -radix unsigned sim:/tb_double_dabble/BCD_hundreds
add wave -radix unsigned sim:/tb_double_dabble/BCD_tens
add wave -radix unsigned sim:/tb_double_dabble/BCD_ones

add wave -divider "Internal Signals (UUT)"
add wave -radix hexadecimal sim:/tb_double_dabble/uut/reg
add wave -radix unsigned sim:/tb_double_dabble/uut/counter

view structure
view signals
run -all
wave zoom full
