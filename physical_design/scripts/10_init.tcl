set_multi_cpu_usage -local_cpu 4
set_db init_power_nets VDD
set_db init_ground_nets VSS
set lib $::env(LAB)/01_inputs/lef
read_mmmc mmmc.tcl
read_physical -lef [list $lib/sky130_scl_9T.tlef $lib/sky130_scl_9T.lef $lib/sky130_scl_9T_phyCells.lef]
read_netlist netlist.v
init_design
set_interactive_constraint_modes {cons}
set_db timing_analysis_type ocv
set_db timing_analysis_cppr both
foreach corner {ss_dc ff_dc} {
    set_timing_derate -delay_corner $corner -early 0.95
    set_timing_derate -delay_corner $corner -late 1.05
}

puts "Instances: [llength [get_db insts]]"
report_clocks
