set b viterbi_top
set_db design_bottom_routing_layer met1
set_db design_top_routing_layer met5
place_design
check_place place_pre.rpt
report_timing > prects.rpt
puts DONE_s03
flush stdout
