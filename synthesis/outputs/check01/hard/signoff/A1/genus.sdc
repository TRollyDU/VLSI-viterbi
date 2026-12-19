# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.19-s055_1 on Sat Dec 19 16:19:14 +07 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design viterbi_top

create_clock -name "clk" -period 3.57143 -waveform {0.0 1.7857143} [get_ports clk]
set_clock_transition 0.1 [get_clocks clk]
set_load -pin_load 0.01 [get_ports {output_data[7]}]
set_load -pin_load 0.01 [get_ports {output_data[6]}]
set_load -pin_load 0.01 [get_ports {output_data[5]}]
set_load -pin_load 0.01 [get_ports {output_data[4]}]
set_load -pin_load 0.01 [get_ports {output_data[3]}]
set_load -pin_load 0.01 [get_ports {output_data[2]}]
set_load -pin_load 0.01 [get_ports {output_data[1]}]
set_load -pin_load 0.01 [get_ports {output_data[0]}]
set_load -pin_load 0.01 [get_ports output_done]
set_false_path -from [get_ports rstn] -to [list \
  [get_pins u_reset/sync_n_o_reg/RN]  \
  [get_pins u_reset/meta_reg/RN]  \
  [get_pins u_ctrl/shift_reg/RN]  \
  [get_pins {u_ctrl/col_reg[3]/SN}]  \
  [get_pins {u_ctrl/col_reg[0]/SN}]  \
  [get_pins {u_ctrl/col_reg[1]/RN}]  \
  [get_pins {u_ctrl/col_reg[2]/RN}]  \
  [get_pins u_ctrl/done_o_reg/RN]  \
  [get_pins u_iu/bit_0/SN]  \
  [get_pins u_iu/bit_1/SN]  \
  [get_pins u_iu/bit_2/SN]  \
  [get_pins u_iu/bit_3/SN]  \
  [get_pins u_iu/bit_4/SN]  \
  [get_pins u_iu/bit_5/SN]  \
  [get_pins u_iu/bit_6/SN]  \
  [get_pins u_iu/bit_7/SN]  \
  [get_pins u_iu/bit_8/SN]  \
  [get_pins u_iu/bit_9/SN]  \
  [get_pins u_iu/bit_10/SN]  \
  [get_pins u_iu/bit_11/SN]  \
  [get_pins u_iu/bit_12/SN]  \
  [get_pins u_iu/bit_13/SN]  \
  [get_pins u_iu/bit_14/RN]  \
  [get_pins u_iu/bit_15/RN]  \
  [get_pins u_bmu/parity_o_reg/RN]  \
  [get_pins u_bmu/rx_o_reg/RN]  \
  [get_pins {u_pm/b_reg[1]/RN}]  \
  [get_pins {u_pm/a_o_reg[1]/RN}]  \
  [get_pins {u_pm/b_reg[0]/RN}]  \
  [get_pins {u_pm/a_o_reg[0]/RN}]  \
  [get_pins {u_pm/c_o_reg[0]/RN}]  \
  [get_pins {u_pm/c_o_reg[1]/RN}]  \
  [get_pins u_pm/q_o_reg/RN]  \
  [get_pins {u_re/trace_o_reg[0]/RN}]  \
  [get_pins {u_re/trace_o_reg[1]/RN}]  \
  [get_pins {u_re/trace_o_reg[2]/RN}]  \
  [get_pins {u_re/trace_o_reg[3]/RN}]  \
  [get_pins {u_re/trace_o_reg[4]/RN}]  \
  [get_pins {u_re/trace_o_reg[5]/RN}]  \
  [get_pins {u_re/trace_o_reg[6]/RN}]  \
  [get_pins {u_re/trace_o_reg[7]/RN}]  \
  [get_pins {u_ou/data_o_reg[7]/RN}]  \
  [get_pins {u_ou/data_o_reg[6]/RN}]  \
  [get_pins {u_ou/data_o_reg[4]/RN}]  \
  [get_pins {u_ou/data_o_reg[0]/RN}]  \
  [get_pins {u_ou/data_o_reg[3]/RN}]  \
  [get_pins {u_ou/data_o_reg[5]/RN}]  \
  [get_pins {u_ou/data_o_reg[2]/RN}]  \
  [get_pins {u_ou/data_o_reg[1]/RN}] ]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports viterbi_enable]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {input_data[15]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {input_data[14]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {input_data[13]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {input_data[12]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {input_data[11]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {input_data[10]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {input_data[9]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {input_data[8]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {input_data[7]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {input_data[6]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {input_data[5]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {input_data[4]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {input_data[3]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {input_data[2]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {input_data[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {input_data[0]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports viterbi_enable]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {input_data[15]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {input_data[14]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {input_data[13]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {input_data[12]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {input_data[11]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {input_data[10]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {input_data[9]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {input_data[8]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {input_data[7]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {input_data[6]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {input_data[5]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {input_data[4]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {input_data[3]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {input_data[2]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {input_data[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {input_data[0]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports output_done]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {output_data[7]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {output_data[6]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {output_data[5]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {output_data[4]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {output_data[3]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {output_data[2]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {output_data[1]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports {output_data[0]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports output_done]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {output_data[7]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {output_data[6]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {output_data[5]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {output_data[4]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {output_data[3]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {output_data[2]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {output_data[1]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports {output_data[0]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.1 [get_ports rstn]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.5 [get_ports rstn]
set_max_fanout 30.000 [current_design]
set_max_transition 0.75 [current_design]
set_max_capacitance 0.2 [current_design]
set_input_transition 0.1 [get_ports rstn]
set_input_transition 0.1 [get_ports viterbi_enable]
set_input_transition 0.1 [get_ports {input_data[15]}]
set_input_transition 0.1 [get_ports {input_data[14]}]
set_input_transition 0.1 [get_ports {input_data[13]}]
set_input_transition 0.1 [get_ports {input_data[12]}]
set_input_transition 0.1 [get_ports {input_data[11]}]
set_input_transition 0.1 [get_ports {input_data[10]}]
set_input_transition 0.1 [get_ports {input_data[9]}]
set_input_transition 0.1 [get_ports {input_data[8]}]
set_input_transition 0.1 [get_ports {input_data[7]}]
set_input_transition 0.1 [get_ports {input_data[6]}]
set_input_transition 0.1 [get_ports {input_data[5]}]
set_input_transition 0.1 [get_ports {input_data[4]}]
set_input_transition 0.1 [get_ports {input_data[3]}]
set_input_transition 0.1 [get_ports {input_data[2]}]
set_input_transition 0.1 [get_ports {input_data[1]}]
set_input_transition 0.1 [get_ports {input_data[0]}]
set_wire_load_mode "enclosed"
set_clock_uncertainty -setup 0.15 [get_clocks clk]
set_clock_uncertainty -hold 0.05 [get_clocks clk]
