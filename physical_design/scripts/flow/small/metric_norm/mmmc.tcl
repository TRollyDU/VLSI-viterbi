if {![namespace exists ::IMEX]} { namespace eval ::IMEX {} }
set ::IMEX::libVar $::env(LAB)/01_inputs
create_library_set -name ss\
   -timing\
    [list ${::IMEX::libVar}/lib/sky130_ss_1.62_125_nldm.lib]
create_library_set -name tt\
   -timing\
    [list ${::IMEX::libVar}/lib/sky130_tt_1.8_25_nldm.lib]
create_library_set -name ff\
   -timing\
    [list ${::IMEX::libVar}/lib/sky130_ff_1.98_0_nldm.lib]
create_timing_condition -name ss_tc\
   -library_sets [list ss]
create_timing_condition -name ff_tc\
   -library_sets [list ff]
create_timing_condition -name tt_tc\
   -library_sets [list tt]
create_rc_corner -name rc\
   -pre_route_res 1\
   -post_route_res 1\
   -pre_route_cap 1\
   -post_route_cap 1\
   -post_route_cross_cap 1\
   -pre_route_clock_res 0\
   -pre_route_clock_cap 0
create_delay_corner -name tt_dc\
   -timing_condition {tt_tc}\
   -rc_corner rc
create_delay_corner -name ss_dc\
   -timing_condition {ss_tc}\
   -rc_corner rc
create_delay_corner -name ff_dc\
   -timing_condition {ff_tc}\
   -rc_corner rc
create_constraint_mode -name cons\
   -sdc_files\
    [list [file join [file dirname [file normalize [info script]]] block.sdc]]
create_analysis_view -name ff_view -constraint_mode cons -delay_corner ff_dc
create_analysis_view -name ss_view -constraint_mode cons -delay_corner ss_dc
create_analysis_view -name tt_view -constraint_mode cons -delay_corner tt_dc
set_analysis_view -setup [list ss_view] -hold [list ff_view]
catch {set_interactive_constraint_mode [list cons] }
