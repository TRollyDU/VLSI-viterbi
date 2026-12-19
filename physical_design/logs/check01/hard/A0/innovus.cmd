#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Sat Dec 19 16:19:25 2026                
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
set blocks {acs_pmu re_bank decision bmu result_bank}
set dirs0 {aspx0 aspd1 aspl2 aspn3 aspd5}
set dx 59.340
set dy 46.970
set topheight 29.23
set pos {u_pm 15.640 21.620 u_re 40.940 21.650 u_dec 29.440 0.450 u_bmu 0.000 29.540 u_ou 40.940 0.390}
#@ End verbose source plan.tcl
#@ Begin verbose source mmmc.tcl (pre)
namespace eval ::IMEX {}
set r ..
set b viterbi_top
set ::IMEX::dataVar ../pdk
set ::IMEX::libVar $::IMEX::dataVar
foreach {c file} {ss sky130_ss_1.62_125_nldm.lib tt sky130_tt_1.8_25_nldm.lib ff sky130_ff_1.98_0_nldm.lib} {
 create_library_set -name $c -timing [list $::IMEX::libVar/lib/$file ../../blocks/aspx0/${c}_view.lib ../../blocks/aspd1/${c}_view.lib ../../blocks/aspl2/${c}_view.lib ../../blocks/aspn3/${c}_view.lib ../../blocks/aspd5/${c}_view.lib]
 create_timing_condition -name ${c}_tc -library_sets [list $c]
}
create_rc_corner -name rc -pre_route_res 1 -post_route_res 1 -pre_route_cap 1 -post_route_cap 1 -post_route_cross_cap 1 -qrc_tech ../pdk/qrc/qrcTechFile_RCgen
foreach c {ss tt ff} {create_delay_corner -name ${c}_dc -timing_condition ${c}_tc -rc_corner rc}
create_constraint_mode -name cons -sdc_files [list top.sdc]
foreach c {ss tt ff} {create_analysis_view -name ${c}_view -constraint_mode cons -delay_corner ${c}_dc}
set_analysis_view -setup {ss_view tt_view} -hold ff_view
#@ End verbose source mmmc.tcl
#@ Begin verbose source io.tcl (pre)
edit_pin -pin {input_data[0]} -assign {0.000 30.990} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[1]} -assign {0.000 32.210} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[2]} -assign {0.000 32.820} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[3]} -assign {0.000 34.040} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[4]} -assign {0.000 35.260} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[5]} -assign {0.000 36.480} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[6]} -assign {0.000 37.700} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[7]} -assign {0.000 38.310} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[8]} -assign {0.000 39.530} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[9]} -assign {0.000 40.750} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[10]} -assign {0.000 41.970} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[11]} -assign {0.000 43.190} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[12]} -assign {0.000 44.410} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[13]} -assign {0.000 45.020} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {output_data[7]} -assign {59.340 19.300} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {output_data[6]} -assign {59.340 16.860} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {output_data[5]} -assign {59.340 14.420} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {output_data[4]} -assign {59.340 11.980} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {output_data[3]} -assign {59.340 9.540} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {output_data[2]} -assign {59.340 7.100} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {output_data[1]} -assign {59.340 4.660} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {output_data[0]} -assign {59.340 2.220} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[14]} -assign {0.000 26.000} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {input_data[15]} -assign {0.000 28.000} -layer met3 -pin_depth 0.32 -pin_width 0.30 -snap mgrid -fixed_pin true
edit_pin -pin {clk} -assign {5.000 0.000} -layer met2 -pin_depth 0.32 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {rstn} -assign {11.000 0.000} -layer met2 -pin_depth 0.32 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {viterbi_enable} -assign {17.000 0.000} -layer met2 -pin_depth 0.32 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {output_done} -assign {23.000 0.000} -layer met2 -pin_depth 0.32 -pin_width 0.18 -snap track -fixed_pin true
#@ End verbose source io.tcl
#@ Begin verbose source exact.tcl (pre)
place_inst {u_ctrl/g942__6417} 0.000 0.230 mx -fixed
place_inst {u_ctrl/col_reg[3]} 1.840 0.230 mx -fixed
place_inst {clk_drv} 14.260 0.230 mx -fixed
place_inst {u_reset/sync_n_o_reg} 19.320 0.230 mx -fixed
place_inst {u_ctrl/col_reg[0]} 0.000 4.370 r0 -fixed
place_inst {u_reset/meta_reg} 9.200 4.370 r0 -fixed
place_inst {sync_drv} 18.400 4.370 r0 -fixed
place_inst {rst_ctrl} 23.000 4.370 r0 -fixed
place_inst {u_ctrl/g936__2883} 25.300 4.370 r0 -fixed
place_inst {u_ctrl/g940__1881} 0.000 8.510 mx -fixed
place_inst {u_ctrl/g917__8428} 2.760 8.510 mx -fixed
place_inst {u_ctrl/g944__1666} 6.440 8.510 mx -fixed
place_inst {u_ctrl/g948__2398} 8.280 8.510 mx -fixed
place_inst {u_ctrl/g922__6260} 10.580 8.510 mx -fixed
place_inst {u_ctrl/col_reg[1]} 12.880 8.510 mx -fixed
place_inst {rst_pm} 22.080 8.510 mx -fixed
place_inst {delay_load} 24.380 8.510 mx -fixed
place_inst {u_ctrl/g943__9945} 0.000 12.650 r0 -fixed
place_inst {u_ctrl/g933__5122} 1.840 12.650 r0 -fixed
place_inst {u_ctrl/g935__7482} 4.140 12.650 r0 -fixed
place_inst {u_ctrl/g934__5115} 6.440 12.650 r0 -fixed
place_inst {u_ctrl/g920__5107} 8.280 12.650 r0 -fixed
place_inst {u_ctrl/g929__3680} 11.040 12.650 r0 -fixed
place_inst {u_ctrl/g926__6783} 13.800 12.650 r0 -fixed
place_inst {u_ctrl/shift_reg} 15.640 12.650 r0 -fixed
place_inst {u_ctrl/g924__2802} 24.840 12.650 r0 -fixed
place_inst {u_ctrl/seed_copy} 27.140 12.650 r0 -fixed
place_inst {u_ctrl/g937__6131} 0.000 16.790 mx -fixed
place_inst {u_ctrl/g925__1617} 2.760 16.790 mx -fixed
place_inst {u_ctrl/g931__8246} 4.600 16.790 mx -fixed
place_inst {u_ctrl/g930} 6.900 16.790 mx -fixed
place_inst {u_ctrl/g927__1705} 8.280 16.790 mx -fixed
place_inst {u_ctrl/g919__4319} 11.040 16.790 mx -fixed
place_inst {u_ctrl/g923__5526} 15.180 16.790 mx -fixed
place_inst {u_ctrl/g2} 17.940 16.790 mx -fixed
place_inst {u_ctrl/done_o_reg} 20.240 16.790 mx -fixed
place_inst {u_ctrl/g950} 0.000 20.930 r0 -fixed
place_inst {u_ctrl/g928__7098} 1.380 20.930 r0 -fixed
place_inst {u_ctrl/g938__4733} 4.140 20.930 r0 -fixed
place_inst {u_ctrl/col_reg[2]} 6.440 20.930 r0 -fixed
place_inst {u_ctrl/g945__5477} 0.000 25.070 mx -fixed
place_inst {u_ctrl/g947__7410} 1.840 25.070 mx -fixed
place_inst {u_ctrl/g939__6161} 3.680 25.070 mx -fixed
place_inst {u_ctrl/g946__9315} 7.360 25.070 mx -fixed
place_inst {u_ctrl/g941__2346} 11.500 25.070 mx -fixed
#@ End verbose source exact.tcl
#@ Begin verbose source pg.tcl (pre)
create_shape -net VDD -layer met4 -shape stripe -status fixed -rect {1.800 0.000 3.400 29.640}
create_shape -net VDD -layer met4 -shape stripe -status fixed -rect {17.440 0.000 19.040 21.750}
create_shape -net VDD -layer met4 -shape stripe -status fixed -rect {42.740 21.290 44.340 21.750}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {2.600 32.550}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {18.240 32.550}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {43.540 32.550}
create_shape -net VDD -layer met5 -shape stripe -status fixed -rect {1.800 31.750 44.340 33.350}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {32.040 8.150}
create_via -net VDD -via_def M4M5_PR -shape stripe -status fixed -location {43.540 8.150}
create_shape -net VDD -layer met5 -shape stripe -status fixed -rect {31.240 7.350 44.340 8.950}
create_pg_pin -name VDD -net VDD -geometry {met4 2.300 5.0 2.900 6.0}
create_shape -net VSS -layer met4 -shape stripe -status fixed -rect {5.000 4.370 6.600 29.640}
create_shape -net VSS -layer met4 -shape stripe -status fixed -rect {20.640 4.370 22.240 21.750}
create_shape -net VSS -layer met4 -shape stripe -status fixed -rect {45.940 21.290 47.540 21.750}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {5.800 39.260}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {21.440 39.260}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {46.740 39.260}
create_shape -net VSS -layer met5 -shape stripe -status fixed -rect {5.000 38.460 47.540 40.060}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {35.240 14.860}
create_via -net VSS -via_def M4M5_PR -shape stripe -status fixed -location {46.740 14.860}
create_shape -net VSS -layer met5 -shape stripe -status fixed -rect {34.440 14.060 47.540 15.660}
create_pg_pin -name VSS -net VSS -geometry {met4 5.500 5.0 6.100 6.0}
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
