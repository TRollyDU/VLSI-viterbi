set b viterbi_top
set_db opt_setup_target_slack 0.10
opt_design -post_route -setup
add_fillers -base_cells {FILL16 FILL8 FILL4 FILL2 FILL1} -prefix FLOW_FILL
foreach net {VDD VSS} {connect_global_net $net -type pg_pin -pin_base_name $net -inst_base_name * -override -netlist_override}
route_eco -fix_drc
extract_rc
audit
puts DONE_s08
flush stdout
