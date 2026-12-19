set b viterbi_top
set_interactive_constraint_modes {cons}
set_propagated_clock [all_clocks]
foreach corner {ss_dc ff_dc tt_dc} {
 set_timing_derate -delay_corner $corner -early 0.95
 set_timing_derate -delay_corner $corner -late 1.05
}
set_db extract_rc_engine post_route
set_db extract_rc_effort_level medium
extract_rc
source ../checks.tcl
audit
write_netlist routed.v -flat
write_db database -def -verilog
puts DONE_s07
flush stdout
