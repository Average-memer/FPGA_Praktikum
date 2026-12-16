onerror {exit -code 1}
vlib work
vlog -work work faltungscodierer_ahdl.vo
vlog -work work stimulus.vwf.vt
vsim -novopt -c -t 1ps -L cycloneive_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.faltungscodierer_ahdl_vlg_vec_tst -voptargs="+acc"
vcd file -direction faltungscodierer_ahdl.msim.vcd
vcd add -internal faltungscodierer_ahdl_vlg_vec_tst/*
vcd add -internal faltungscodierer_ahdl_vlg_vec_tst/i1/*
run -all
quit -f
