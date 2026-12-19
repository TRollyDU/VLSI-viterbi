proc build {} {
set b result_bank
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
if {[catch build msg opts]} {puts stderr [dict get $opts -errorinfo];exit 1}
exit 0
