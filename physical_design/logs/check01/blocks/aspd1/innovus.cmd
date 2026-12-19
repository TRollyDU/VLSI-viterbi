#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Sat Dec 19 16:18:02 2026                
#                                                     
#######################################################

#@(#)CDS: Innovus v21.19-s058_1 (64bit) 04/04/2024 09:59 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 21.19-s058_1 NR231113-0413/21_19-UB (database version 18.20.605) {superthreading v2.17}
#@(#)CDS: AAE 21.19-s004 (64bit) 04/04/2024 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 21.19-s010_1 () Mar 27 2024 01:55:37 ( )
#@(#)CDS: SYNTECH 21.19-s002_1 () Sep  6 2023 22:17:00 ( )
#@(#)CDS: CPE v21.19-s026
#@(#)CDS: IQuantus/TQuantus 21.1.1-s966 (64bit) Wed Mar 8 10:22:20 PST 2023 (Linux 3.10.0-693.el7.x86_64)

#@ source run.tcl
#@ Begin verbose source (pre): source run.tcl
proc build {} {
set b re_bank
set_multi_cpu_usage -local_cpu 2
set_db init_power_nets VDD
set_db init_ground_nets VSS
read_mmmc mmmc.tcl
set lib ../pdk/lef
read_physical -lef [list $lib/sky130_scl_9T.tlef $lib/sky130_scl_9T.lef $lib/sky130_scl_9T_phyCells.lef]
read_netlist mapped.v -top $b
init_design
source dims.tcl
create_floorplan -no_snap_to_grid -site CoreSite -die_size [list $dx $dy 0.0 0.23 0.0 0.23]
set_db assign_pins_edit_in_batch true

source pins.tcl
set_db assign_pins_edit_in_batch false
foreach net {VDD VSS} {connect_global_net $net -type pg_pin -pin_base_name $net -inst_base_name * -override -netlist_override}
add_stripes -nets {VDD VSS} -layer met4 -direction vertical -width 1.6 -spacing 1.6 -set_to_set_distance 60 -start_offset 1.8 -extend_to design_boundary -create_pins 1
route_special -nets {VDD VSS} -connect {core_pin floating_stripe} -layer_change_range {met1 met4} -allow_jogging 1 -allow_layer_change 1 -crossover_via_layer_range {met1 met4} -target_via_layer_range {met1 met4}
set_db place_global_ignore_scan true
set fp [open instances.txt w]
foreach obj [get_db insts] {puts $fp "[get_db $obj .name] [get_db $obj .base_cell.name]"}
close $fp

# Use the verified placement in exact.tcl.
source exact.tcl
check_place before.rpt
set_db place_global_place_io_pins false
place_design
add_fillers -base_cells {FILL16 FILL8 FILL4 FILL2 FILL1} -prefix FLOW_FILL
foreach net {VDD VSS} {connect_global_net $net -type pg_pin -pin_base_name $net -inst_base_name * -override -netlist_override}
set_db design_bottom_routing_layer met1
set_db design_top_routing_layer met4
set_db route_design_detail_fix_antenna true
route_design
route_eco -fix_drc
write_db database -def -verilog
write_lef_abstract abstract.lef -top_layer met5
write_lef_abstract cut.lef -top_layer met2 -obs_above_top_layer {met3 met4 met5} -stripe_pins -pg_pin_layers met4
write_def routed.def -routing
write_netlist routed.v -flat
report_area > area.rpt
check_drc -out_file drc.rpt
check_connectivity -type all -out_file conn.rpt
check_place place.rpt
set_db extract_rc_engine post_route
set_db extract_rc_effort_level medium
extract_rc
check_process_antenna > antenna.rpt
puts BLOCK_DONE
foreach v {ss_view tt_view ff_view} {
 set_analysis_view -setup [list $v] -hold [list $v]
 if {[catch {write_timing_model -view $v ${v}.lib} err]} {puts "MODEL_ERR $err"}
}
}
#@ Begin verbose source mmmc.tcl (pre)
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
create_constraint_mode -name cons -sdc_files [list block.sdc]
foreach c {ss tt ff} {create_analysis_view -name ${c}_view -constraint_mode cons -delay_corner ${c}_dc}
set_analysis_view -setup {ss_view tt_view} -hold ff_view
#@ End verbose source mmmc.tcl
#@ Begin verbose source dims.tcl (pre)
set dx 18.400
set dy 25.300
#@ End verbose source dims.tcl
#@ Begin verbose source pins.tcl (pre)
edit_pin -pin {clk} -assign {2.300 0.000} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {rst_n} -assign {5.520 0.000} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {gate_i} -assign {9.200 0.000} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {load_i} -assign {12.880 0.000} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {win_i} -assign {16.100 0.000} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {survivor_i} -assign {1.380 25.300} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {winner_i[0]} -assign {2.760 25.300} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {winner_i[1]} -assign {4.600 25.300} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {trace_o[7]} -assign {5.980 25.300} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {trace_o[6]} -assign {7.820 25.300} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {trace_o[5]} -assign {9.200 25.300} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {trace_o[4]} -assign {10.580 25.300} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {trace_o[3]} -assign {12.420 25.300} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {trace_o[2]} -assign {13.800 25.300} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {trace_o[1]} -assign {15.640 25.300} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {trace_o[0]} -assign {17.020 25.300} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {synced_i} -assign {7.360 0.000} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
#@ End verbose source pins.tcl
#@ Begin verbose source exact.tcl (pre)
place_inst {u_shift} 0.460 0.230 mx -fixed
place_inst {trace_o_reg[4]} 8.280 0.230 mx -fixed
place_inst {trace_o_reg[0]} 0.000 4.370 r0 -fixed
place_inst {trace_o_reg[6]} 9.200 4.370 r0 -fixed
place_inst {trace_o_reg[2]} 0.000 8.510 mx -fixed
place_inst {trace_o_reg[5]} 9.200 8.510 mx -fixed
place_inst {trace_o_reg[3]} 0.460 12.650 r0 -fixed
place_inst {g190__4319} 9.660 12.650 r0 -fixed
place_inst {g192__8428} 11.960 12.650 r0 -fixed
place_inst {g194__5526} 14.260 12.650 r0 -fixed
place_inst {g184__2398} 2.300 16.790 mx -fixed
place_inst {g186__5107} 4.600 16.790 mx -fixed
place_inst {g188__6260} 6.900 16.790 mx -fixed
place_inst {trace_o_reg[7]} 9.200 16.790 mx -fixed
place_inst {trace_o_reg[1]} 0.000 20.930 r0 -fixed
place_inst {g199} 9.200 20.930 r0 -fixed
place_inst {g198__3680} 10.580 20.930 r0 -fixed
place_inst {g196__6783} 14.260 20.930 r0 -fixed
place_inst {rst_local} 0.000 16.790 mx -fixed
#@ End verbose source exact.tcl
if {[catch build msg opts]} {...}
exit 0
