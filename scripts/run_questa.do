# Run: do /absolute/path/to/repository/scripts/run_questa.do
onerror {quit -code 1 -force}
set root [file normalize [file join [file dirname [info script]] ..]]
cd $root
file mkdir build reports
transcript file reports/questa.log
transcript on
if {![file exists build/work]} {vlib build/work}
vmap project13_work build/work
vlog -sv +define+ENABLE_SVA -work project13_work rtl/half_adder.sv rtl/full_adder.sv rtl/array_multiplier_4bit.sv rtl/multiplier_top.sv tb/tb_multiplier.sv
vsim -assertdebug -voptargs=+acc -wlf reports/multiplier.wlf project13_work.tb_multiplier
onfinish stop
log -r /*
add wave -divider Protocol
add wave sim:/tb_multiplier/clk sim:/tb_multiplier/rst_n sim:/tb_multiplier/valid_i sim:/tb_multiplier/ready_o sim:/tb_multiplier/valid_o
add wave -divider Arithmetic
add wave -radix unsigned sim:/tb_multiplier/a sim:/tb_multiplier/b sim:/tb_multiplier/p_comb sim:/tb_multiplier/p sim:/tb_multiplier/expected_p
run -all
coverage report -assert -details -output reports/assertions.txt
