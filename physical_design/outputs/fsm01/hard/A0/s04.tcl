set b viterbi_top
set_db cts_buffer_cells {CLKBUFX2 CLKBUFX4 CLKBUFX8}
set_db cts_inverter_cells {CLKINVX1 CLKINVX2}
set_db timing_analysis_type ocv
set_db timing_analysis_cppr both
set_db cts_target_max_transition_time 0.20
ccopt_design
report_timing > cts.rpt
report_timing -early > cts_hold.rpt
puts DONE_s04
flush stdout
