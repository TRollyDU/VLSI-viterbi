create_clock -name clk -period 5.000000000000 -waveform {0 2.500000000000} [get_ports clk]
set clocks [get_clocks clk]
set data_inputs [get_ports {viterbi_enable input_data*}]
set data_outputs [get_ports {output_done output_data*}]

set_input_delay -clock $clocks -min 0.10 $data_inputs
set_input_delay -clock $clocks -max 0.50 $data_inputs
set_output_delay -clock $clocks -min 0.10 $data_outputs
set_output_delay -clock $clocks -max 0.50 $data_outputs
set_input_transition 0.10 $data_inputs
set_input_transition 0.10 [get_ports rstn]
set_load 0.010 $data_outputs

# External reset is asynchronous into the two synchronizer reset pins only.
# Time any other raw-reset path; internal synchronized-reset paths stay timed.
set_input_delay -clock $clocks -min 0.10 [get_ports rstn]
set_input_delay -clock $clocks -max 0.50 [get_ports rstn]

# Only raw-reset arcs into asynchronous reset pins are excepted.
set reset_async_pins [all_registers -async_pins]
if {[llength $reset_async_pins] > 0} {
    set_false_path -from [get_ports rstn] -to $reset_async_pins
}

set_clock_uncertainty -setup 0.15 $clocks
set_clock_uncertainty -hold 0.05 $clocks
set_clock_transition 0.10 $clocks

set_max_fanout 30 [current_design]
set_max_transition 0.75 [current_design]
set_max_capacitance 0.20 [current_design]
set_timing_derate -early 0.95
set_timing_derate -late 1.05


# Genus clocks are ideal by default; retain clock slew, derates and uncertainty.
