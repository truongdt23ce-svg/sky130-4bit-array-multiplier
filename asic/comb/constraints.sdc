create_clock -name vclk -period 10.0
set_clock_uncertainty 0.1 [get_clocks vclk]
set_input_delay 1.0 -clock vclk [all_inputs]
set_output_delay 1.0 -clock vclk [all_outputs]
set_input_transition 0.05 [all_inputs]
set_load 0.01 [all_outputs]
