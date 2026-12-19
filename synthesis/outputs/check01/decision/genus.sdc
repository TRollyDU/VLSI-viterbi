# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.19-s055_1 on Sat Dec 19 16:17:07 +07 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design decision

create_clock -name "virtual" -period 3.57143 -waveform {0.0 1.785715} 
set_load -pin_load 0.01 [get_ports {winner_o[1]}]
set_load -pin_load 0.01 [get_ports {winner_o[0]}]
set_load -pin_load 0.01 [get_ports survivor_o]
set_clock_gating_check -setup 0.0 
set_max_fanout 30.000 [current_design]
set_max_transition 0.75 [current_design]
set_input_transition 0.1 [get_ports {a_i[1]}]
set_input_transition 0.1 [get_ports {a_i[0]}]
set_input_transition 0.1 [get_ports {c_i[1]}]
set_input_transition 0.1 [get_ports {c_i[0]}]
set_input_transition 0.1 [get_ports {u_i[1]}]
set_input_transition 0.1 [get_ports {u_i[0]}]
set_input_transition 0.1 [get_ports {v_i[1]}]
set_input_transition 0.1 [get_ports {v_i[0]}]
set_input_transition 0.1 [get_ports {target_i[1]}]
set_input_transition 0.1 [get_ports {target_i[0]}]
set_input_transition 0.1 [get_ports q_i]
set_input_transition 0.1 [get_ports flip_i]
set_input_transition 0.1 [get_ports parity_i]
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
