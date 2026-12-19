set_multi_cpu_usage -local_cpu 3
set v [file tail [pwd]]
set fp [open blocks.txt r]
set dirs {}
foreach b [read $fp] { lappend dirs -block_dir [file normalize ../../../blocks/$b/database]}
close $fp
assemble_design -top_dir [file normalize ../../$v/database] -mmmc_file [file normalize mmmc.tcl] {*}$dirs
set_analysis_view -setup {ss_view tt_view} -hold ff_view
foreach net {VDD VSS} {connect_global_net $net -type pg_pin -pin_base_name $net -inst_base_name * -override -netlist_override}
source ../../checks.tcl
file mkdir reports
set_db design_bottom_routing_layer met1
set_db design_top_routing_layer met5
set_db route_design_detail_fix_antenna true
write_def before.def -routing
source ../full.tcl
route_eco
route_eco -fix_drc
route_eco -fix_drc
write_def assembled.def -routing
write_netlist routed.v
check_connectivity -type regular -out_file signal.rpt
check_drc -out_file drc.rpt
audit
set ::env(RTL_ROOT) [file normalize ..]
puts [exec python3 ../../trim_pg.py . scl]
read_def trim_pg.def -special_nets -delete_special_route
write_def assembled.def -routing
source ../clock0.tcl
set_db timing_analysis_type ocv
set_db timing_analysis_cppr both
foreach c {ss_dc tt_dc ff_dc} {set_timing_derate -delay_corner $c -early 0.95;set_timing_derate -delay_corner $c -late 1.05}
set_db delaycal_enable_si true
set_db extract_rc_engine post_route
set_db extract_rc_effort_level medium
extract_rc
redirect -file setup.rpt {report_timing -late -max_paths 20}
redirect -file hold.rpt {report_timing -early -max_paths 20}
write_sdf -version 3.0 -target_application verilog -min_view ff_view -typical_view tt_view -max_view ss_view -precision 4 -map_setuphold merge_always -map_recrem merge_always -edges check_edge -interconnect all -cell_timing all postroute.sdf
audit
write_db database -def -verilog
puts EXTRACT_OK
exit
