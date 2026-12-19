# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.19-s055_1 on Sat Dec 19 16:20:08 +07 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design controller

create_clock -name "clk" -period 5.0 -waveform {0.0 2.5} [get_ports clk]
set_load -pin_load 0.01 [get_ports ready]
set_load -pin_load 0.01 [get_ports step_en]
set_load -pin_load 0.01 [get_ports sample_en]
set_load -pin_load 0.01 [get_ports finish_en]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports rst_n]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.6 [get_ports rst_n]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports start]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.6 [get_ports start]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports finish_en]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.6 [get_ports finish_en]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports ready]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.6 [get_ports ready]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports step_en]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.6 [get_ports step_en]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports sample_en]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.6 [get_ports sample_en]
set_max_fanout 30.000 [current_design]
set_max_transition 0.75 [current_design]
set_max_capacitance 0.2 [current_design]
set_input_transition 0.1 [get_ports rst_n]
set_input_transition 0.1 [get_ports start]
set_wire_load_mode "enclosed"
set_dont_use true [get_lib_cells sky130_ss_1.62_125/SDFFRX1]
set_dont_use true [get_lib_cells sky130_ss_1.62_125/SDFFRX4]
set_dont_use true [get_lib_cells sky130_ss_1.62_125/SDFFSRX1]
set_dont_use true [get_lib_cells sky130_ss_1.62_125/SDFFSRX4]
set_dont_use true [get_lib_cells sky130_ss_1.62_125/SDFFSX1]
set_dont_use true [get_lib_cells sky130_ss_1.62_125/SDFFSX4]
set_dont_use true [get_lib_cells sky130_ss_1.62_125/SDFFX1]
set_dont_use true [get_lib_cells sky130_ss_1.62_125/SDFFX4]
set_clock_uncertainty -setup 0.15 [get_clocks clk]
set_clock_uncertainty -hold 0.05 [get_clocks clk]
set_clock_latency -source -clock [get_clocks clk] 0.0 [get_ports clk]
## List of unsupported SDC commands ##
set_propagated_clock  [get_clocks {clk}]
set_propagated_clock  [get_ports {clk}]
