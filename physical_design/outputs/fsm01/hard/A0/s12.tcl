set b B0
set_analysis_view -setup {tt_view} -hold {tt_view}
set_interactive_constraint_modes {cons}
set_propagated_clock [all_clocks]
report_timing -late > reports/tt_setup.rpt
report_timing -early > reports/tt_hold.rpt
write_sdf -version 3.0 -target_application verilog -min_view tt_view -max_view tt_view -precision 4 -map_setuphold merge_always -map_recrem merge_always -edges check_edge -interconnect all -cell_timing all tt_corner.sdf
puts DONE_s12
flush stdout
