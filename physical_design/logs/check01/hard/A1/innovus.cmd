#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Sat Dec 19 16:19:43 2026                
#                                                     
#######################################################

#@(#)CDS: Innovus v21.19-s058_1 (64bit) 04/04/2024 09:59 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 21.19-s058_1 NR231113-0413/21_19-UB (database version 18.20.605) {superthreading v2.17}
#@(#)CDS: AAE 21.19-s004 (64bit) 04/04/2024 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 21.19-s010_1 () Mar 27 2024 01:55:37 ( )
#@(#)CDS: SYNTECH 21.19-s002_1 () Sep  6 2023 22:17:00 ( )
#@(#)CDS: CPE v21.19-s026
#@(#)CDS: IQuantus/TQuantus 21.1.1-s966 (64bit) Wed Mar 8 10:22:20 PST 2023 (Linux 3.10.0-693.el7.x86_64)

#@ source ../quick.tcl
#@ Begin verbose source (pre): source ../quick.tcl
proc build {} {
set phase seed
set r [file normalize ..]
source plan.tcl
set_multi_cpu_usage -local_cpu 2
if {$phase eq "seed"} {
 set_db init_power_nets VDD
 set_db init_ground_nets VSS
 read_mmmc mmmc.tcl
 set lib $r/pdk/lef
 set lefs [list $lib/sky130_scl_9T.tlef $lib/sky130_scl_9T.lef $lib/sky130_scl_9T_phyCells.lef]
 foreach b $dirs0 {lappend lefs $r/$b/antenna.lef}
 read_physical -lef $lefs
 read_netlist wrapper.v -top viterbi_top
 init_design
 create_floorplan -no_snap_to_grid -site CoreSite -die_size [list $dx $dy 0 0.23 0 0]
 source io.tcl
 foreach {i x y} $pos {place_inst $i $x $y r0 -fixed}
 set_db place_global_ignore_scan true
 source exact.tcl
 place_design
 set ::env(RTL_ROOT) [file normalize ..]
 foreach net {VDD VSS} {connect_global_net $net -type pg_pin -pin_base_name $net -inst_base_name * -override -netlist_override}
 set_db timing_analysis_type ocv
 set_db timing_analysis_cppr both
source pg.tcl
route_special -nets {VDD VSS} -connect {core_pin} -area [list 0 0 $dx $topheight] -layer_change_range {met1 met4} -allow_jogging 1 -allow_layer_change 1 -crossover_via_layer_range {met1 met4} -target_via_layer_range {met1 met4}
set_db design_bottom_routing_layer met1
set_db design_top_routing_layer met5
set_db route_design_detail_fix_antenna true
catch {set_db route_design_detail_end_iteration 6}
route_design
if {[file tail [pwd]] eq "A1"} {
 write_def before_patch.def -routing
 check_drc -out_file before_patch.rpt
 exec python3 ../patch.py
 place_inst u_ou 61.640 0.410 r0 -fixed
 foreach n {trace[2] trace[5] trace[6]} {delete_routes -net $n}
 read_def patch.def
}
source ../clock0.tcl
foreach c {ss_dc tt_dc ff_dc} {set_timing_derate -delay_corner $c -early 0.95; set_timing_derate -delay_corner $c -late 1.05}
set_db delaycal_enable_si true
set_db extract_rc_engine post_route
set_db extract_rc_effort_level medium
extract_rc
source ../checks.tcl
audit
audit
puts [exec python3 ../trim_pg.py . scl]
if {[exec python3 -c {import json;print(len(json.load(open("trim_pg_changes.json"))["trimmed"]))}] > 0} {read_def trim_pg.def -special_nets -delete_special_route}
extract_rc
audit
write_db database -def -verilog
write_sdf -version 3.0 -target_application verilog -min_view ff_view -typical_view tt_view -max_view ss_view -precision 4 -map_setuphold merge_always -map_recrem merge_always -edges check_edge -interconnect all -cell_timing all postroute.sdf
puts EXPORT_OK

}
}
#@ Begin verbose source plan.tcl (pre)
set blocks {acs_pmu re_bank decision bmu result_bank iu}
set dirs0 {aspx0 aspd1 aspl2 aspn3 aspd5 aspi5}
set dx 80.040
set dy 46.970
set topheight 29.23
set pos {u_pm 36.340 21.620 u_re 61.640 21.650 u_dec 50.140 0.450 u_bmu 22.080 29.940 u_ou 61.640 0.430 u_iu 0.000 0.470}
#@ End verbose source plan.tcl
#@ Begin verbose source mmmc.tcl (pre)
namespace eval ::IMEX {}
set r ..
set b viterbi_top
set ::IMEX::dataVar ../pdk
set ::IMEX::libVar $::IMEX::dataVar
foreach {c file} {ss sky130_ss_1.62_125_nldm.lib tt sky130_tt_1.8_25_nldm.lib ff sky130_ff_1.98_0_nldm.lib} {
 create_library_set -name $c -timing [list $::IMEX::libVar/lib/$file ../../blocks/aspx0/${c}_view.lib ../../blocks/aspd1/${c}_view.lib ../../blocks/aspl2/${c}_view.lib ../../blocks/aspn3/${c}_view.lib ../../blocks/aspd5/${c}_view.lib ../../blocks/aspi5/${c}_view.lib]
 create_timing_condition -name ${c}_tc -library_sets [list $c]
}
create_rc_corner -name rc -pre_route_res 1 -post_route_res 1 -pre_route_cap 1 -post_route_cap 1 -post_route_cross_cap 1 -qrc_tech ../pdk/qrc/qrcTechFile_RCgen
foreach c {ss tt ff} {create_delay_corner -name ${c}_dc -timing_condition ${c}_tc -rc_corner rc}
create_constraint_mode -name cons -sdc_files [list top.sdc]
foreach c {ss tt ff} {create_analysis_view -name ${c}_view -constraint_mode cons -delay_corner ${c}_dc}
set_analysis_view -setup {ss_view tt_view} -hold ff_view
#@ End verbose source mmmc.tcl
#@ Begin verbose source io.tcl (pre)
edit_pin -pin {input_data[0]} -assign {0.000 3.140} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[1]} -assign {0.000 6.190} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[2]} -assign {0.000 8.630} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[3]} -assign {0.000 11.680} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[4]} -assign {0.000 14.120} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[5]} -assign {0.000 16.560} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[6]} -assign {0.000 19.610} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[7]} -assign {0.000 22.050} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[8]} -assign {0.000 25.100} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[9]} -assign {0.000 27.540} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[10]} -assign {0.000 29.980} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[11]} -assign {0.000 33.030} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[12]} -assign {0.000 35.470} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[13]} -assign {0.000 37.910} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[14]} -assign {0.000 40.960} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[15]} -assign {0.000 43.400} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {output_data[7]} -assign {80.040 19.300} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {output_data[6]} -assign {80.040 16.860} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {output_data[5]} -assign {80.040 14.420} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {output_data[4]} -assign {80.040 11.980} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {output_data[3]} -assign {80.040 9.540} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {output_data[2]} -assign {80.040 7.100} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {output_data[1]} -assign {80.040 4.660} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {output_data[0]} -assign {80.040 2.220} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {clk} -assign {25.700 0.000} -layer met2 -pin_depth 0.32 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {rstn} -assign {31.700 0.000} -layer met2 -pin_depth 0.32 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {viterbi_enable} -assign {37.700 0.000} -layer met2 -pin_depth 0.32 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {output_done} -assign {43.700 0.000} -layer met2 -pin_depth 0.32 -pin_width 0.18 -snap track -fixed_pin true
#@ End verbose source io.tcl
#@ Begin verbose source exact.tcl (pre)
place_inst {u_reset/meta_reg} 20.700 0.230 mx -fixed
place_inst {u_ctrl/g935__7482} 29.900 0.230 mx -fixed
place_inst {u_ctrl/g934__5115} 32.200 0.230 mx -fixed
place_inst {u_ctrl/g920__5107} 34.040 0.230 mx -fixed
place_inst {u_ctrl/g930} 36.800 0.230 mx -fixed
place_inst {u_ctrl/g929__3680} 38.180 0.230 mx -fixed
place_inst {u_reset/sync_n_o_reg} 40.940 0.230 mx -fixed
place_inst {u_ctrl/col_reg[2]} 20.700 4.370 r0 -fixed
place_inst {u_ctrl/g942__6417} 29.900 4.370 r0 -fixed
place_inst {u_ctrl/col_reg[3]} 31.740 4.370 r0 -fixed
place_inst {clk_drv} 44.160 4.370 r0 -fixed
place_inst {u_ctrl/col_reg[0]} 20.700 8.510 mx -fixed
place_inst {u_ctrl/g943__9945} 29.900 8.510 mx -fixed
place_inst {u_ctrl/g947__7410} 31.740 8.510 mx -fixed
place_inst {u_ctrl/g928__7098} 33.580 8.510 mx -fixed
place_inst {u_ctrl/g917__8428} 36.340 8.510 mx -fixed
place_inst {u_ctrl/g948__2398} 40.020 8.510 mx -fixed
place_inst {delay_load} 42.320 8.510 mx -fixed
place_inst {u_ctrl/g924__2802} 46.920 8.510 mx -fixed
place_inst {u_ctrl/g950} 20.700 12.650 r0 -fixed
place_inst {u_ctrl/g945__5477} 22.080 12.650 r0 -fixed
place_inst {u_ctrl/g927__1705} 23.920 12.650 r0 -fixed
place_inst {u_ctrl/g922__6260} 26.680 12.650 r0 -fixed
place_inst {u_ctrl/g925__1617} 28.980 12.650 r0 -fixed
place_inst {u_ctrl/g938__4733} 30.820 12.650 r0 -fixed
place_inst {rst_ctrl} 33.120 12.650 r0 -fixed
place_inst {u_ctrl/g2} 35.420 12.650 r0 -fixed
place_inst {u_ctrl/shift_reg} 37.720 12.650 r0 -fixed
place_inst {rst_pm} 46.920 12.650 r0 -fixed
place_inst {u_ctrl/g933__5122} 20.700 16.790 mx -fixed
place_inst {u_ctrl/g944__1666} 23.000 16.790 mx -fixed
place_inst {u_ctrl/g931__8246} 24.840 16.790 mx -fixed
place_inst {u_ctrl/g940__1881} 27.140 16.790 mx -fixed
place_inst {u_ctrl/g937__6131} 29.900 16.790 mx -fixed
place_inst {u_ctrl/g926__6783} 32.660 16.790 mx -fixed
place_inst {u_ctrl/g919__4319} 34.500 16.790 mx -fixed
place_inst {u_ctrl/done_o_reg} 38.640 16.790 mx -fixed
place_inst {u_ctrl/seed_copy} 47.840 16.790 mx -fixed
place_inst {u_ctrl/col_reg[1]} 20.700 20.930 r0 -fixed
place_inst {u_ctrl/g923__5526} 29.900 20.930 r0 -fixed
place_inst {u_ctrl/g936__2883} 32.660 20.930 r0 -fixed
place_inst {u_ctrl/g946__9315} 20.700 25.070 mx -fixed
place_inst {u_ctrl/g939__6161} 24.840 25.070 mx -fixed
place_inst {u_ctrl/g941__2346} 28.520 25.070 mx -fixed
place_inst {sync_drv} 32.660 25.070 mx -fixed
#@ End verbose source exact.tcl
#@ Begin verbose source pg.tcl (pre)
create_shape -net VDD -layer met4 -shape stripe -status fixed -rect {23.880 0.000 25.480 30.04}
create_shape -net VDD -layer met4 -shape stripe -status fixed -rect {38.140 0.000 39.740 21.750}
create_shape -net VDD -layer met4 -shape stripe -status fixed -rect {63.440 21.290 65.040 21.750}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {2.600 32.550}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {24.680 32.550}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {38.940 32.550}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {64.240 32.550}
create_shape -net VDD -layer met5 -shape stripe -status fixed -rect {1.800 31.750 65.040 33.350}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {52.740 8.150}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {64.240 8.150}
create_shape -net VDD -layer met5 -shape stripe -status fixed -rect {51.940 7.350 65.040 8.950}
create_pg_pin -name VDD -net VDD -geometry {met4 24.380 5.0 24.980 6.0}
create_shape -net VSS -layer met4 -shape stripe -status fixed -rect {27.080 4.370 28.680 30.04}
create_shape -net VSS -layer met4 -shape stripe -status fixed -rect {41.340 4.370 42.940 21.750}
create_shape -net VSS -layer met4 -shape stripe -status fixed -rect {66.640 21.290 68.240 21.750}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {5.800 39.260}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {27.880 39.260}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {42.140 39.260}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {67.440 39.260}
create_shape -net VSS -layer met5 -shape stripe -status fixed -rect {5.000 38.460 68.240 40.060}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {55.940 14.860}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {67.440 14.860}
create_shape -net VSS -layer met5 -shape stripe -status fixed -rect {55.140 14.060 68.240 15.660}
create_pg_pin -name VSS -net VSS -geometry {met4 27.580 5.0 28.180 6.0}
#@ End verbose source pg.tcl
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
#@ Begin verbose source ../checks.tcl (pre)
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
#@ End verbose source ../checks.tcl
if {[catch build msg opts]} {...}
exit
