transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -2008 -work work {C:/Users/lions/FPGA_Praktikum/Aufgabe_5_2/faltungscodierer_vhdl.vhd}

vcom -2008 -work work {C:/Users/lions/FPGA_Praktikum/Aufgabe_5_2/faltungscodierer_tb.vhd}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L altera_lnsim -L cycloneive -L rtl_work -L work -voptargs="+acc"  faltungscodierer_tb

add wave *
view structure
view signals
run -all
