#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Sat Dec 19 16:21:53 2026                
#                                                     
#######################################################

#@(#)CDS: Innovus v21.19-s058_1 (64bit) 04/04/2024 09:59 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 21.19-s058_1 NR231113-0413/21_19-UB (database version 18.20.605) {superthreading v2.17}
#@(#)CDS: AAE 21.19-s004 (64bit) 04/04/2024 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 21.19-s010_1 () Mar 27 2024 01:55:37 ( )
#@(#)CDS: SYNTECH 21.19-s002_1 () Sep  6 2023 22:17:00 ( )
#@(#)CDS: CPE v21.19-s026
#@(#)CDS: IQuantus/TQuantus 21.1.1-s966 (64bit) Wed Mar 8 10:22:20 PST 2023 (Linux 3.10.0-693.el7.x86_64)

#@ source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/demo.tcl
#@ Begin verbose source (pre): source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/demo.tcl
#@ source $::env(S)/lab.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/lab.tcl (pre)
set S $::env(S)
set root $::env(ROOT)
set ::env(COMPACT_SOURCE_ONLY) 1
set ::lab_mode 1
proc begin_block {name} {
    if {$name ni {controller history io_reset metric_norm traceback}} {error "Unknown block"}
    if {[llength [get_db designs]]} {error "Save and reset_design first"}
    cd $::env(BLOCKS)/$name
    if {[file exists database]} {error "Existing database. Use a fresh working directory"}
    if {![file exists netlist.v]} {error "Run eco.sh first"}
    set ::block $name
    file mkdir reports
    puts "BEGIN $name [pwd]"
}
proc see {path {count 15}} {
    set fp [open $path r]
    while {$count>0 && [gets $fp line]>=0} {puts $line; incr count -1}
    close $fp
}
proc step {name} {
    puts ">>> $name"
    uplevel #0 [list source $::env(S)/$name.tcl]
    puts "DONE $name"
}
proc snap {name} {
    gui_fit
    update
    after 400
    update
    set image $::env(W)/images/$name.png
    if {[info exists ::env(LAB_CAPTURE)]} {
        exec import -window root $image
    } else {
        gui_dump_picture $image
    }
    puts "IMAGE $image"
}
puts "READY: begin_block controller"
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/lab.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/10_init.tcl (pre)
set_multi_cpu_usage -local_cpu 4
set_db init_power_nets VDD
set_db init_ground_nets VSS
set lib $::env(LAB)/01_inputs/lef
read_mmmc mmmc.tcl
#@ Begin verbose source mmmc.tcl (pre)
if {![namespace exists ::IMEX]} {
namespace eval ::IMEX {} 
}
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
#@ End verbose source mmmc.tcl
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
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/10_init.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/11_floor.tcl (pre)
set chan [open floor.tcl r]
gets $chan first
set placement [read $chan]
close $chan
if {![string match "create_floorplan *" $first]} {...}
puts $first
eval $first
puts "DIE [get_db current_design .bbox] CORE [get_db current_design .core_bbox]"
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/11_floor.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/12_place.tcl (pre)
eval $placement
set_db place_global_ignore_scan true
set_db place_global_place_io_pins false
place_design
foreach i [get_db insts] {set_db $i .place_status placed}
redirect -file reports/placed.rpt {check_place reports/placed_details.rpt}
see reports/placed_details.rpt 10
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/12_place.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/13_pg.tcl (pre)
foreach net {VDD VSS} {connect_global_net $net -type pg_pin -pin_base_name $net -inst_base_name * -override -netlist_override}
add_stripes -nets {VDD VSS} -layer met4 -direction vertical -width 1.6 -spacing 1.6 -set_to_set_distance 12 -start_offset 2.0 -extend_to design_boundary -create_pins 1
route_special -nets {VDD VSS} -connect {core_pin floating_stripe} -layer_change_range {met1 met4} -allow_jogging 1 -allow_layer_change 1 -crossover_via_layer_range {met1 met4} -target_via_layer_range {met1 met4}
redirect -file reports/initial_pg.rpt {check_connectivity -type special -check_pg_ports}
see reports/initial_pg.rpt
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/13_pg.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/14_route.tcl (pre)
set_db design_bottom_routing_layer met1
set_db design_top_routing_layer met4
set_db route_design_detail_end_iteration 25
set_propagated_clock [all_clocks]
route_design
route_eco -fix_drc
extract_rc
#@ source ../../audit_body.tcl
#@ Begin verbose source ../../audit_body.tcl (pre)
proc audit {} {
    file mkdir reports
    foreach {name command} {
        drc {check_drc -out_file reports/drc_details.rpt}
        connectivity {check_connectivity -type all -out_file reports/connectivity_details.rpt}
        signal {check_connectivity -type regular -out_file reports/signal_details.rpt}
        power_ground {check_connectivity -type special -check_pg_ports -out_file reports/power_ground_details.rpt}
        placement {check_place reports/placement_details.rpt}
        antenna {check_process_antenna}
        setup {report_timing -late -max_paths 100}
        hold {report_timing -early -max_paths 100}
        constraints {report_constraint -all_violators}
        area {report_area}
        clocks {report_clocks}
        check_timing {check_timing -verbose}
    } {redirect -file reports/$name.rpt $command}
    set f [open reports/geometry.txt w]
    foreach attr {bbox core_bbox} {puts $f "$attr [get_db current_design .$attr]"}
    close $f
    write_sdc reports/native.sdc
    write_netlist routed.v -flat
    write_def routed.def -routing
    puts AUDIT_DONE
}
#@ End verbose source ../../audit_body.tcl
audit
#@ source ../../recover.tcl
#@ Begin verbose source ../../recover.tcl (pre)
set f [open reports/drc_details.rpt r]
set repair {}
while {[gets $f line] >= 0} {
    foreach {token name} [regexp -all -inline {Regular Wire of Net (\S+)} $line] {
        lappend repair $name
    }
}
close $f
if {[llength $repair]} {...}
#@ End verbose source ../../recover.tcl
see reports/setup.rpt 28
see reports/hold.rpt 28
see reports/drc_details.rpt
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/14_route.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/15_export.tcl (pre)
write_lef_abstract abstract.lef -top_layer met4 -obs_above_top_layer {met5}
write_db database -def -verilog
foreach f {abstract.lef database/root.init routed.v routed.def reports/native.sdc} {
    if {![file size $f]} {error "Missing $f"}
}
puts "BLOCK_READY $block"
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/15_export.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/10_init.tcl (pre)
set_multi_cpu_usage -local_cpu 4
set_db init_power_nets VDD
set_db init_ground_nets VSS
set lib $::env(LAB)/01_inputs/lef
read_mmmc mmmc.tcl
#@ Begin verbose source mmmc.tcl (pre)
if {![namespace exists ::IMEX]} {...}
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
#@ End verbose source mmmc.tcl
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
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/10_init.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/11_floor.tcl (pre)
set chan [open floor.tcl r]
gets $chan first
set placement [read $chan]
close $chan
if {![string match "create_floorplan *" $first]} {...}
puts $first
eval $first
puts "DIE [get_db current_design .bbox] CORE [get_db current_design .core_bbox]"
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/11_floor.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/12_place.tcl (pre)
eval $placement
set_db place_global_ignore_scan true
set_db place_global_place_io_pins false
place_design
foreach i [get_db insts] {set_db $i .place_status placed}
redirect -file reports/placed.rpt {check_place reports/placed_details.rpt}
see reports/placed_details.rpt 10
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/12_place.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/13_pg.tcl (pre)
foreach net {VDD VSS} {connect_global_net $net -type pg_pin -pin_base_name $net -inst_base_name * -override -netlist_override}
add_stripes -nets {VDD VSS} -layer met4 -direction vertical -width 1.6 -spacing 1.6 -set_to_set_distance 12 -start_offset 2.0 -extend_to design_boundary -create_pins 1
route_special -nets {VDD VSS} -connect {core_pin floating_stripe} -layer_change_range {met1 met4} -allow_jogging 1 -allow_layer_change 1 -crossover_via_layer_range {met1 met4} -target_via_layer_range {met1 met4}
redirect -file reports/initial_pg.rpt {check_connectivity -type special -check_pg_ports}
see reports/initial_pg.rpt
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/13_pg.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/14_route.tcl (pre)
set_db design_bottom_routing_layer met1
set_db design_top_routing_layer met4
set_db route_design_detail_end_iteration 25
set_propagated_clock [all_clocks]
route_design
route_eco -fix_drc
extract_rc
#@ source ../../audit_body.tcl
#@ Begin verbose source ../../audit_body.tcl (pre)
proc audit {} {
    file mkdir reports
    foreach {name command} {
        drc {check_drc -out_file reports/drc_details.rpt}
        connectivity {check_connectivity -type all -out_file reports/connectivity_details.rpt}
        signal {check_connectivity -type regular -out_file reports/signal_details.rpt}
        power_ground {check_connectivity -type special -check_pg_ports -out_file reports/power_ground_details.rpt}
        placement {check_place reports/placement_details.rpt}
        antenna {check_process_antenna}
        setup {report_timing -late -max_paths 100}
        hold {report_timing -early -max_paths 100}
        constraints {report_constraint -all_violators}
        area {report_area}
        clocks {report_clocks}
        check_timing {check_timing -verbose}
    } {redirect -file reports/$name.rpt $command}
    set f [open reports/geometry.txt w]
    foreach attr {bbox core_bbox} {puts $f "$attr [get_db current_design .$attr]"}
    close $f
    write_sdc reports/native.sdc
    write_netlist routed.v -flat
    write_def routed.def -routing
    puts AUDIT_DONE
}
#@ End verbose source ../../audit_body.tcl
audit
#@ source ../../recover.tcl
#@ Begin verbose source ../../recover.tcl (pre)
set f [open reports/drc_details.rpt r]
set repair {}
while {[gets $f line] >= 0} {
    foreach {token name} [regexp -all -inline {Regular Wire of Net (\S+)} $line] {
        lappend repair $name
    }
}
close $f
if {[llength $repair]} {...}
#@ End verbose source ../../recover.tcl
see reports/setup.rpt 28
see reports/hold.rpt 28
see reports/drc_details.rpt
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/14_route.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/15_export.tcl (pre)
write_lef_abstract abstract.lef -top_layer met4 -obs_above_top_layer {met5}
write_db database -def -verilog
foreach f {abstract.lef database/root.init routed.v routed.def reports/native.sdc} {
    if {![file size $f]} {error "Missing $f"}
}
puts "BLOCK_READY $block"
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/15_export.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/10_init.tcl (pre)
set_multi_cpu_usage -local_cpu 4
set_db init_power_nets VDD
set_db init_ground_nets VSS
set lib $::env(LAB)/01_inputs/lef
read_mmmc mmmc.tcl
#@ Begin verbose source mmmc.tcl (pre)
if {![namespace exists ::IMEX]} {...}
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
#@ End verbose source mmmc.tcl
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
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/10_init.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/11_floor.tcl (pre)
set chan [open floor.tcl r]
gets $chan first
set placement [read $chan]
close $chan
if {![string match "create_floorplan *" $first]} {...}
puts $first
eval $first
puts "DIE [get_db current_design .bbox] CORE [get_db current_design .core_bbox]"
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/11_floor.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/12_place.tcl (pre)
eval $placement
set_db place_global_ignore_scan true
set_db place_global_place_io_pins false
place_design
foreach i [get_db insts] {set_db $i .place_status placed}
redirect -file reports/placed.rpt {check_place reports/placed_details.rpt}
see reports/placed_details.rpt 10
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/12_place.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/13_pg.tcl (pre)
foreach net {VDD VSS} {connect_global_net $net -type pg_pin -pin_base_name $net -inst_base_name * -override -netlist_override}
add_stripes -nets {VDD VSS} -layer met4 -direction vertical -width 1.6 -spacing 1.6 -set_to_set_distance 12 -start_offset 2.0 -extend_to design_boundary -create_pins 1
route_special -nets {VDD VSS} -connect {core_pin floating_stripe} -layer_change_range {met1 met4} -allow_jogging 1 -allow_layer_change 1 -crossover_via_layer_range {met1 met4} -target_via_layer_range {met1 met4}
redirect -file reports/initial_pg.rpt {check_connectivity -type special -check_pg_ports}
see reports/initial_pg.rpt
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/13_pg.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/14_route.tcl (pre)
set_db design_bottom_routing_layer met1
set_db design_top_routing_layer met4
set_db route_design_detail_end_iteration 25
set_propagated_clock [all_clocks]
route_design
route_eco -fix_drc
extract_rc
#@ source ../../audit_body.tcl
#@ Begin verbose source ../../audit_body.tcl (pre)
proc audit {} {
    file mkdir reports
    foreach {name command} {
        drc {check_drc -out_file reports/drc_details.rpt}
        connectivity {check_connectivity -type all -out_file reports/connectivity_details.rpt}
        signal {check_connectivity -type regular -out_file reports/signal_details.rpt}
        power_ground {check_connectivity -type special -check_pg_ports -out_file reports/power_ground_details.rpt}
        placement {check_place reports/placement_details.rpt}
        antenna {check_process_antenna}
        setup {report_timing -late -max_paths 100}
        hold {report_timing -early -max_paths 100}
        constraints {report_constraint -all_violators}
        area {report_area}
        clocks {report_clocks}
        check_timing {check_timing -verbose}
    } {redirect -file reports/$name.rpt $command}
    set f [open reports/geometry.txt w]
    foreach attr {bbox core_bbox} {puts $f "$attr [get_db current_design .$attr]"}
    close $f
    write_sdc reports/native.sdc
    write_netlist routed.v -flat
    write_def routed.def -routing
    puts AUDIT_DONE
}
#@ End verbose source ../../audit_body.tcl
audit
#@ source ../../recover.tcl
#@ Begin verbose source ../../recover.tcl (pre)
set f [open reports/drc_details.rpt r]
set repair {}
while {[gets $f line] >= 0} {
    foreach {token name} [regexp -all -inline {Regular Wire of Net (\S+)} $line] {
        lappend repair $name
    }
}
close $f
if {[llength $repair]} {...}
#@ End verbose source ../../recover.tcl
see reports/setup.rpt 28
see reports/hold.rpt 28
see reports/drc_details.rpt
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/14_route.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/15_export.tcl (pre)
write_lef_abstract abstract.lef -top_layer met4 -obs_above_top_layer {met5}
write_db database -def -verilog
foreach f {abstract.lef database/root.init routed.v routed.def reports/native.sdc} {
    if {![file size $f]} {error "Missing $f"}
}
puts "BLOCK_READY $block"
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/15_export.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/10_init.tcl (pre)
set_multi_cpu_usage -local_cpu 4
set_db init_power_nets VDD
set_db init_ground_nets VSS
set lib $::env(LAB)/01_inputs/lef
read_mmmc mmmc.tcl
#@ Begin verbose source mmmc.tcl (pre)
if {![namespace exists ::IMEX]} {...}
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
#@ End verbose source mmmc.tcl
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
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/10_init.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/11_floor.tcl (pre)
set chan [open floor.tcl r]
gets $chan first
set placement [read $chan]
close $chan
if {![string match "create_floorplan *" $first]} {...}
puts $first
eval $first
puts "DIE [get_db current_design .bbox] CORE [get_db current_design .core_bbox]"
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/11_floor.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/12_place.tcl (pre)
eval $placement
set_db place_global_ignore_scan true
set_db place_global_place_io_pins false
place_design
foreach i [get_db insts] {set_db $i .place_status placed}
redirect -file reports/placed.rpt {check_place reports/placed_details.rpt}
see reports/placed_details.rpt 10
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/12_place.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/13_pg.tcl (pre)
foreach net {VDD VSS} {connect_global_net $net -type pg_pin -pin_base_name $net -inst_base_name * -override -netlist_override}
add_stripes -nets {VDD VSS} -layer met4 -direction vertical -width 1.6 -spacing 1.6 -set_to_set_distance 12 -start_offset 2.0 -extend_to design_boundary -create_pins 1
route_special -nets {VDD VSS} -connect {core_pin floating_stripe} -layer_change_range {met1 met4} -allow_jogging 1 -allow_layer_change 1 -crossover_via_layer_range {met1 met4} -target_via_layer_range {met1 met4}
redirect -file reports/initial_pg.rpt {check_connectivity -type special -check_pg_ports}
see reports/initial_pg.rpt
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/13_pg.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/14_route.tcl (pre)
set_db design_bottom_routing_layer met1
set_db design_top_routing_layer met4
set_db route_design_detail_end_iteration 25
set_propagated_clock [all_clocks]
route_design
route_eco -fix_drc
extract_rc
#@ source ../../audit_body.tcl
#@ Begin verbose source ../../audit_body.tcl (pre)
proc audit {} {
    file mkdir reports
    foreach {name command} {
        drc {check_drc -out_file reports/drc_details.rpt}
        connectivity {check_connectivity -type all -out_file reports/connectivity_details.rpt}
        signal {check_connectivity -type regular -out_file reports/signal_details.rpt}
        power_ground {check_connectivity -type special -check_pg_ports -out_file reports/power_ground_details.rpt}
        placement {check_place reports/placement_details.rpt}
        antenna {check_process_antenna}
        setup {report_timing -late -max_paths 100}
        hold {report_timing -early -max_paths 100}
        constraints {report_constraint -all_violators}
        area {report_area}
        clocks {report_clocks}
        check_timing {check_timing -verbose}
    } {redirect -file reports/$name.rpt $command}
    set f [open reports/geometry.txt w]
    foreach attr {bbox core_bbox} {puts $f "$attr [get_db current_design .$attr]"}
    close $f
    write_sdc reports/native.sdc
    write_netlist routed.v -flat
    write_def routed.def -routing
    puts AUDIT_DONE
}
#@ End verbose source ../../audit_body.tcl
audit
#@ source ../../recover.tcl
#@ Begin verbose source ../../recover.tcl (pre)
set f [open reports/drc_details.rpt r]
set repair {}
while {[gets $f line] >= 0} {
    foreach {token name} [regexp -all -inline {Regular Wire of Net (\S+)} $line] {
        lappend repair $name
    }
}
close $f
if {[llength $repair]} {...}
#@ End verbose source ../../recover.tcl
see reports/setup.rpt 28
see reports/hold.rpt 28
see reports/drc_details.rpt
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/14_route.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/15_export.tcl (pre)
write_lef_abstract abstract.lef -top_layer met4 -obs_above_top_layer {met5}
write_db database -def -verilog
foreach f {abstract.lef database/root.init routed.v routed.def reports/native.sdc} {
    if {![file size $f]} {error "Missing $f"}
}
puts "BLOCK_READY $block"
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/15_export.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/10_init.tcl (pre)
set_multi_cpu_usage -local_cpu 4
set_db init_power_nets VDD
set_db init_ground_nets VSS
set lib $::env(LAB)/01_inputs/lef
read_mmmc mmmc.tcl
#@ Begin verbose source mmmc.tcl (pre)
if {![namespace exists ::IMEX]} {...}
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
#@ End verbose source mmmc.tcl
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
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/10_init.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/11_floor.tcl (pre)
set chan [open floor.tcl r]
gets $chan first
set placement [read $chan]
close $chan
if {![string match "create_floorplan *" $first]} {...}
puts $first
eval $first
puts "DIE [get_db current_design .bbox] CORE [get_db current_design .core_bbox]"
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/11_floor.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/12_place.tcl (pre)
eval $placement
set_db place_global_ignore_scan true
set_db place_global_place_io_pins false
place_design
foreach i [get_db insts] {set_db $i .place_status placed}
redirect -file reports/placed.rpt {check_place reports/placed_details.rpt}
see reports/placed_details.rpt 10
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/12_place.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/13_pg.tcl (pre)
foreach net {VDD VSS} {connect_global_net $net -type pg_pin -pin_base_name $net -inst_base_name * -override -netlist_override}
add_stripes -nets {VDD VSS} -layer met4 -direction vertical -width 1.6 -spacing 1.6 -set_to_set_distance 12 -start_offset 2.0 -extend_to design_boundary -create_pins 1
route_special -nets {VDD VSS} -connect {core_pin floating_stripe} -layer_change_range {met1 met4} -allow_jogging 1 -allow_layer_change 1 -crossover_via_layer_range {met1 met4} -target_via_layer_range {met1 met4}
redirect -file reports/initial_pg.rpt {check_connectivity -type special -check_pg_ports}
see reports/initial_pg.rpt
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/13_pg.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/14_route.tcl (pre)
set_db design_bottom_routing_layer met1
set_db design_top_routing_layer met4
set_db route_design_detail_end_iteration 25
set_propagated_clock [all_clocks]
route_design
route_eco -fix_drc
extract_rc
#@ source ../../audit_body.tcl
#@ Begin verbose source ../../audit_body.tcl (pre)
proc audit {} {
    file mkdir reports
    foreach {name command} {
        drc {check_drc -out_file reports/drc_details.rpt}
        connectivity {check_connectivity -type all -out_file reports/connectivity_details.rpt}
        signal {check_connectivity -type regular -out_file reports/signal_details.rpt}
        power_ground {check_connectivity -type special -check_pg_ports -out_file reports/power_ground_details.rpt}
        placement {check_place reports/placement_details.rpt}
        antenna {check_process_antenna}
        setup {report_timing -late -max_paths 100}
        hold {report_timing -early -max_paths 100}
        constraints {report_constraint -all_violators}
        area {report_area}
        clocks {report_clocks}
        check_timing {check_timing -verbose}
    } {redirect -file reports/$name.rpt $command}
    set f [open reports/geometry.txt w]
    foreach attr {bbox core_bbox} {puts $f "$attr [get_db current_design .$attr]"}
    close $f
    write_sdc reports/native.sdc
    write_netlist routed.v -flat
    write_def routed.def -routing
    puts AUDIT_DONE
}
#@ End verbose source ../../audit_body.tcl
audit
#@ source ../../recover.tcl
#@ Begin verbose source ../../recover.tcl (pre)
set f [open reports/drc_details.rpt r]
set repair {}
while {[gets $f line] >= 0} {
    foreach {token name} [regexp -all -inline {Regular Wire of Net (\S+)} $line] {
        lappend repair $name
    }
}
close $f
if {[llength $repair]} {...}
#@ End verbose source ../../recover.tcl
see reports/setup.rpt 28
see reports/hold.rpt 28
see reports/drc_details.rpt
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/14_route.tcl
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/15_export.tcl (pre)
write_lef_abstract abstract.lef -top_layer met4 -obs_above_top_layer {met5}
write_db database -def -verilog
foreach f {abstract.lef database/root.init routed.v routed.def reports/native.sdc} {
    if {![file size $f]} {error "Missing $f"}
}
puts "BLOCK_READY $block"
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/03_scripts/15_export.tcl
if {[catch {    gui_show    if {$::env(PHASE) eq "blocks"} {        foreach name $::env(LIST) {            begin_block $name            step 10_init            step 11_floor            snap ${name}_floor            step 12_place            snap ${name}_place            step 13_pg            snap ${name}_pg            step 14_route            snap ${name}_route            step 15_export            reset_design        }    } else {        foreach part $::env(LIST) {            step $part            if {$part ne "26_deliver"} {snap top_$part}        }    }} msg opts]} {...}
puts LAB_COMPLETE
exit 0
