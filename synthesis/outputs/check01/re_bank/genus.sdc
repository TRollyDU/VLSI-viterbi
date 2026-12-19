# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.19-s055_1 on Sat Dec 19 16:17:23 +07 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design re_bank

create_clock -name "clk" -period 3.57143 -waveform {0.0 1.785715} [get_ports clk]
set_load -pin_load 0.01 [get_ports {trace_o[7]}]
set_load -pin_load 0.01 [get_ports {trace_o[6]}]
set_load -pin_load 0.01 [get_ports {trace_o[5]}]
set_load -pin_load 0.01 [get_ports {trace_o[4]}]
set_load -pin_load 0.01 [get_ports {trace_o[3]}]
set_load -pin_load 0.01 [get_ports {trace_o[2]}]
set_load -pin_load 0.01 [get_ports {trace_o[1]}]
set_load -pin_load 0.01 [get_ports {trace_o[0]}]
set_clock_gating_check -setup 0.0 
set_max_fanout 30.000 [current_design]
set_max_transition 0.75 [current_design]
set_input_transition 0.1 [get_ports clk]
set_input_transition 0.1 [get_ports rst_n]
set_input_transition 0.1 [get_ports gate_i]
set_input_transition 0.1 [get_ports load_i]
set_input_transition 0.1 [get_ports win_i]
set_input_transition 0.1 [get_ports {winner_i[1]}]
set_input_transition 0.1 [get_ports {winner_i[0]}]
set_input_transition 0.1 [get_ports survivor_i]
set_wire_load_mode "enclosed"
set_dont_use true [get_lib_cells sky130_ss_1.62_125/SDFFRX1]
set_dont_use true [get_lib_cells sky130_ss_1.62_125/SDFFRX4]
set_dont_use true [get_lib_cells sky130_ss_1.62_125/SDFFSRX1]
set_dont_use true [get_lib_cells sky130_ss_1.62_125/SDFFSRX4]
set_dont_use true [get_lib_cells sky130_ss_1.62_125/SDFFSX1]
set_dont_use true [get_lib_cells sky130_ss_1.62_125/SDFFSX4]
set_dont_use true [get_lib_cells sky130_ss_1.62_125/SDFFX1]
set_dont_use true [get_lib_cells sky130_ss_1.62_125/SDFFX4]
set_dont_use true [get_lib_cells sky130_ss_1.62_125/TLATSRX1]
set_dont_use true [get_lib_cells sky130_ss_1.62_125/TLATX1]
