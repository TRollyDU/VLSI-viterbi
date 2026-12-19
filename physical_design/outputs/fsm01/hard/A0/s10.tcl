set b viterbi_top
write_db final_db -def -verilog
write_netlist routed.v
write_stream routing_only.gds
write_sdf -version 3.0 -target_application verilog -min_view ff_view -typical_view tt_view -max_view ss_view -precision 4 -map_setuphold merge_always -map_recrem merge_always -edges check_edge -interconnect all -cell_timing all postroute.sdf
write_parasitics -spef_file routed.spef
puts DONE_s10
flush stdout
