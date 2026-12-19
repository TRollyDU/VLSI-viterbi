set b viterbi_top
foreach net {VDD VSS} {connect_global_net $net -type pg_pin -pin_base_name $net -inst_base_name * -override -netlist_override}
set_db route_design_detail_fix_antenna true
route_design
route_eco -fix_drc
check_drc -out_file drc_pre.rpt
puts DONE_s06
flush stdout
