#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Sat Dec 19 16:17:45 2026                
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
set b bmu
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
set dx 13.340
set dy 17.020
#@ End verbose source dims.tcl
#@ Begin verbose source pins.tcl (pre)
edit_pin -pin {hit_i[0]} -assign {2.300 0.000} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {hit_i[2]} -assign {4.600 0.000} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {hit_i[4]} -assign {6.440 0.000} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {hit_i[6]} -assign {8.740 0.000} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {rst_n} -assign {11.040 0.000} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {hit_i[1]} -assign {2.760 17.020} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {hit_i[3]} -assign {5.520 17.020} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {hit_i[5]} -assign {7.820 17.020} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {clk} -assign {10.580 17.020} -layer met2 -pin_depth 0.46 -pin_width 0.18 -snap track -fixed_pin true
edit_pin -pin {frame_i[0]} -assign {0.000 1.450} -layer met3 -pin_depth 0.46 -pin_width 0.30 -snap track -fixed_pin true
edit_pin -pin {frame_i[1]} -assign {0.000 2.670} -layer met3 -pin_depth 0.46 -pin_width 0.30 -snap track -fixed_pin true
edit_pin -pin {frame_i[2]} -assign {0.000 3.280} -layer met3 -pin_depth 0.46 -pin_width 0.30 -snap track -fixed_pin true
edit_pin -pin {frame_i[3]} -assign {0.000 4.500} -layer met3 -pin_depth 0.46 -pin_width 0.30 -snap track -fixed_pin true
edit_pin -pin {frame_i[4]} -assign {0.000 5.720} -layer met3 -pin_depth 0.46 -pin_width 0.30 -snap track -fixed_pin true
edit_pin -pin {frame_i[5]} -assign {0.000 6.940} -layer met3 -pin_depth 0.46 -pin_width 0.30 -snap track -fixed_pin true
edit_pin -pin {frame_i[6]} -assign {0.000 8.160} -layer met3 -pin_depth 0.46 -pin_width 0.30 -snap track -fixed_pin true
edit_pin -pin {frame_i[7]} -assign {0.000 8.770} -layer met3 -pin_depth 0.46 -pin_width 0.30 -snap track -fixed_pin true
edit_pin -pin {frame_i[8]} -assign {0.000 9.990} -layer met3 -pin_depth 0.46 -pin_width 0.30 -snap track -fixed_pin true
edit_pin -pin {frame_i[9]} -assign {0.000 11.210} -layer met3 -pin_depth 0.46 -pin_width 0.30 -snap track -fixed_pin true
edit_pin -pin {frame_i[10]} -assign {0.000 12.430} -layer met3 -pin_depth 0.46 -pin_width 0.30 -snap track -fixed_pin true
edit_pin -pin {frame_i[11]} -assign {0.000 13.650} -layer met3 -pin_depth 0.46 -pin_width 0.30 -snap track -fixed_pin true
edit_pin -pin {frame_i[12]} -assign {0.000 14.870} -layer met3 -pin_depth 0.46 -pin_width 0.30 -snap track -fixed_pin true
edit_pin -pin {frame_i[13]} -assign {0.000 15.480} -layer met3 -pin_depth 0.46 -pin_width 0.30 -snap track -fixed_pin true
edit_pin -pin {rx_o} -assign {13.340 4.500} -layer met3 -pin_depth 0.46 -pin_width 0.30 -snap track -fixed_pin true
edit_pin -pin {parity_o} -assign {13.340 8.770} -layer met3 -pin_depth 0.46 -pin_width 0.30 -snap track -fixed_pin true
edit_pin -pin {parity_n_o} -assign {13.340 12.430} -layer met3 -pin_depth 0.46 -pin_width 0.30 -snap track -fixed_pin true
#@ End verbose source pins.tcl
#@ Begin verbose source exact.tcl (pre)
place_inst {g468__4319} 0.000 0.230 mx -fixed
place_inst {g471__6783} 4.140 0.230 mx -fixed
place_inst {g473__1617} 6.900 0.230 mx -fixed
place_inst {g467__5107} 9.660 0.230 mx -fixed
place_inst {g470__5526} 0.000 4.370 r0 -fixed
place_inst {g472__3680} 2.760 4.370 r0 -fixed
place_inst {g466__6260} 5.520 4.370 r0 -fixed
place_inst {g464__2398} 9.200 4.370 r0 -fixed
place_inst {g469__8428} 0.000 8.510 mx -fixed
place_inst {rx_o_reg} 4.140 8.510 mx -fixed
place_inst {parity_o_reg} 0.460 12.650 r0 -fixed
#@ End verbose source exact.tcl
if {[catch build msg opts]} {...}
exit 0
