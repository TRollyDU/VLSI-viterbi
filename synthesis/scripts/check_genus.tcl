set_db max_cpus_per_server 2
read_libs ../pdk/lib/sky130_ss_1.62_125_nldm.lib
read_hdl synth.v
elaborate viterbi_top
check_design -unresolved > unresolved.rpt
read_sdc top.sdc
report_area > genus_area.rpt
report_timing -max_paths 10 > genus_timing.rpt
write_sdc > genus.sdc
write_hdl > genus_net.v
puts GENUS_LINK_OK
exit
