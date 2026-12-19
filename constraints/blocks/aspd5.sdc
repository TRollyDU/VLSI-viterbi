create_clock -name clk -period 3.571428571429 [get_ports clk]
set_load 0.01 [all_outputs]
set_input_transition 0.1 [all_inputs]
