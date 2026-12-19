cd $::env(ROOT)/top

set_multi_cpu_usage -local_cpu 4
set ::env(COMPACT_SOURCE_ONLY) 1
set root $::env(ROOT)
source [file join $root seed.tcl]
set family $::env(FAMILY)
lassign [setup $family $root] site p g files dirs
set top [file normalize $::env(SEED_DB)]
set mmmc [file join $root mmmc.tcl]
assemble_design -top_dir $top -mmmc_file $mmmc {*}$dirs
set_interactive_constraint_modes {cons}
if {$family eq "hd"} {
    update_constraint_mode -name cons -sdc_files [list [file join $root hd top.sdc]]
    set_interactive_constraint_modes {cons}
} else {
    set starts {}
    foreach pattern {metric_norm/*pm_s*reg*/CK history/*decision_s*reg*/CK} {
        set starts [concat $starts [get_db [get_db pins $pattern] .name]]
    }
    set stops [get_db [get_db pins {traceback/*result_o*reg*/D}] .name]
    if {[llength $starts] != 32 || [llength $stops] != 8} {error "Invalid MCP scope"}
    set_multicycle_path 4 -setup -from [get_pins $starts] -to [get_pins $stops]
    set_multicycle_path 3 -hold -from [get_pins $starts] -to [get_pins $stops]
    set reset_pins [get_pins {io_reset/reset_ins/sync_n_reg/RN io_reset/reset_ins/meta_n_reg/RN}]
    if {[sizeof_collection $reset_pins] != 2} {error "Invalid reset exception scope"}
    set_false_path -from [get_ports rstn] -to $reset_pins
}
set_db timing_analysis_type ocv
set_db timing_analysis_cppr both
foreach corner {ss_dc ff_dc} {
    set_timing_derate -delay_corner $corner -early 0.95
    set_timing_derate -delay_corner $corner -late 1.05
}
power_bind $family $p $g
write_def import.def -routing
redirect -file pre_place.rpt {check_place pre_place_details.rpt}
write_db imported -def -verilog
puts IMPORT_DONE
see pre_place_details.rpt
