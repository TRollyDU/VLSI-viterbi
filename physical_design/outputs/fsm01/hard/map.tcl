set_db max_cpus_per_server 2
set b $::env(BLOCK)
read_libs ../pdk/lib/sky130_ss_1.62_125_nldm.lib
read_hdl [glob ../rtl/*.v]
elaborate $b
set_db [get_db lib_cells *SDFF*] .dont_use true
set_db [get_db lib_cells *TLAT*] .dont_use true
if {$b in {decision_unused}} {create_clock -name virtual -period 3.571428571429} else {create_clock -period 3.571428571429 -name clk [get_ports clk]}
set_load 0.01 [all_outputs]
set_input_transition 0.10 [all_inputs]
set_max_fanout 30 [current_design]
set_max_transition 0.75 [current_design]
set_db syn_generic_effort high
set_db syn_map_effort high
set_db syn_opt_effort high
ungroup -all -flatten
syn_generic
syn_map
syn_opt
write_sdc > genus.sdc
write_hdl > genus.v
report_area > area.rpt
report_timing > timing.rpt
puts SYNTH_OK
exit

