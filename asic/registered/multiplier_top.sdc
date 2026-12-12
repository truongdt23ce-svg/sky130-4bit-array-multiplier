# INITIAL ASSUMPTIONS: adjust with actual IO environment and library units.
create_clock -name clk -period 10.0 [get_ports clk]
set_clock_uncertainty 0.1 [get_clocks clk]
set_input_delay 1.0 -clock clk [get_ports {a[*] b[*] valid_i rst_n}]
set_output_delay 1.0 -clock clk [get_ports {p[*] valid_o ready_o}]
set_input_transition 0.05 [get_ports {a[*] b[*] valid_i rst_n}]
# 10fF = 0.01pF ONLY if the loaded Liberty uses pF. Verify before applying.
set_load 0.01 [get_ports {p[*] valid_o ready_o}]
# No reset false path: rst_n is synchronous and must meet timing.
