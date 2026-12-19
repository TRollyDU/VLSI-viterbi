#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Sat Dec 19 16:21:28 2026                
#                                                     
#######################################################

#@(#)CDS: Innovus v21.19-s058_1 (64bit) 04/04/2024 09:59 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 21.19-s058_1 NR231113-0413/21_19-UB (database version 18.20.605) {superthreading v2.17}
#@(#)CDS: AAE 21.19-s004 (64bit) 04/04/2024 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 21.19-s010_1 () Mar 27 2024 01:55:37 ( )
#@(#)CDS: SYNTECH 21.19-s002_1 () Sep  6 2023 22:17:00 ( )
#@(#)CDS: CPE v21.19-s026
#@(#)CDS: IQuantus/TQuantus 21.1.1-s966 (64bit) Wed Mar 8 10:22:20 PST 2023 (Linux 3.10.0-693.el7.x86_64)

#@ source ../keep.tcl
#@ Begin verbose source (pre): source ../keep.tcl
set_multi_cpu_usage -local_cpu 3
set v [file tail [pwd]]
set fp [open blocks.txt r]
set dirs {}
foreach b [read $fp] { lappend dirs -block_dir [file normalize ../../../blocks/$b/database]}
close $fp
assemble_design -top_dir [file normalize ../../$v/database] -mmmc_file [file normalize mmmc.tcl] {*}$dirs
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v2_1_final/work/check01/hard/signoff/A1/mmmc.tcl (pre)
namespace eval ::IMEX {}
set r ..
set b viterbi_top
set ::IMEX::dataVar ../pdk
set ::IMEX::libVar $::IMEX::dataVar
foreach {c file} {ss sky130_ss_1.62_125_nldm.lib tt sky130_tt_1.8_25_nldm.lib ff sky130_ff_1.98_0_nldm.lib} {
 create_library_set -name $c -timing [list $::IMEX::libVar/lib/$file]
 create_timing_condition -name ${c}_tc -library_sets [list $c]
}
create_rc_corner -name rc -pre_route_res 1 -post_route_res 1 -pre_route_cap 1 -post_route_cap 1 -post_route_cross_cap 1 -qrc_tech ../pdk/qrc/qrcTechFile_RCgen
foreach c {ss tt ff} {create_delay_corner -name ${c}_dc -timing_condition ${c}_tc -rc_corner rc}
create_constraint_mode -name cons -sdc_files [list top.sdc]
foreach c {ss tt ff} {create_analysis_view -name ${c}_view -constraint_mode cons -delay_corner ${c}_dc}
set_analysis_view -setup {ss_view tt_view} -hold ff_view
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v2_1_final/work/check01/hard/signoff/A1/mmmc.tcl
set_analysis_view -setup {ss_view tt_view} -hold ff_view
foreach net {VDD VSS} {connect_global_net $net -type pg_pin -pin_base_name $net -inst_base_name * -override -netlist_override}
#@ source ../../checks.tcl
#@ Begin verbose source ../../checks.tcl (pre)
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
    write_netlist routed.v
    write_def routed.def -routing
    puts AUDIT_DONE
}
#@ End verbose source ../../checks.tcl
file mkdir reports
set_db design_bottom_routing_layer met1
set_db design_top_routing_layer met5
set_db route_design_detail_fix_antenna true
write_def before.def -routing
#@ source ../full.tcl
#@ Begin verbose source ../full.tcl (pre)
set cnt 0
foreach n [get_db nets] {
 if {![regexp {^u_(bmu|pm|iu|ou|dec|re|ctrl|reset)/} [get_db $n .name]]} continue
 foreach w [concat [get_db $n .wires] [get_db $n .vias]] {set_db $w .status fixed; incr cnt}
}
puts "LOCKED $cnt"
#@ End verbose source ../full.tcl
route_eco
route_eco -fix_drc
route_eco -fix_drc
write_def assembled.def -routing
write_netlist routed.v
check_connectivity -type regular -out_file signal.rpt
check_drc -out_file drc.rpt
audit
set ::env(RTL_ROOT) [file normalize ..]
puts [exec python3 ../../trim_pg.py . scl]
read_def trim_pg.def -special_nets -delete_special_route
write_def assembled.def -routing
#@ source ../clock0.tcl
#@ Begin verbose source ../clock0.tcl (pre)
set_interactive_constraint_modes {cons}
foreach e {-early -late} {
 foreach t {-min -max} {
  foreach p {-rise -fall} {
   set_clock_latency -source $e $t $p -clock clk 0.0 [get_ports clk]
  }
 }
}
set_propagated_clock [all_clocks]
#@ End verbose source ../clock0.tcl
set_db timing_analysis_type ocv
set_db timing_analysis_cppr both
foreach c {ss_dc tt_dc ff_dc} {set_timing_derate -delay_corner $c -early 0.95;set_timing_derate -delay_corner $c -late 1.05}
set_db delaycal_enable_si true
set_db extract_rc_engine post_route
set_db extract_rc_effort_level medium
extract_rc
redirect -file setup.rpt {report_timing -late -max_paths 20}
redirect -file hold.rpt {report_timing -early -max_paths 20}
write_sdf -version 3.0 -target_application verilog -min_view ff_view -typical_view tt_view -max_view ss_view -precision 4 -map_setuphold merge_always -map_recrem merge_always -edges check_edge -interconnect all -cell_timing all postroute.sdf
audit
write_db database -def -verilog
puts EXTRACT_OK
exit
