transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {C:/Users/lions/FPGA_Praktikum/Filter/lpm_add_sub0.vhd}
vcom -93 -work work {C:/Users/lions/FPGA_Praktikum/Filter/lpm_mult0.vhd}
vcom -93 -work work {C:/Users/lions/FPGA_Praktikum/Filter/lpm_constant0.vhd}
vcom -93 -work work {C:/Users/lions/FPGA_Praktikum/Filter/lpm_mult1.vhd}

vcom -93 -work work {C:/Users/lions/FPGA_Praktikum/Filter/Tiefpass_tb.vhd}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L altera_lnsim -L cycloneive -L rtl_work -L work -voptargs="+acc"  tiefpass_tb

add wave *
view structure
view signals
run -all
