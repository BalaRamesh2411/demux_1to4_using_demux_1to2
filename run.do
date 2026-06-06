vlib work
vlog demux_1to4_tb.v
vsim -voptargs="+acc" work.tb
add wave -r *
run -all
