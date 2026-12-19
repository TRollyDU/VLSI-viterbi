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
if {[catch build msg opts]} {puts stderr [dict get $opts -errorinfo]; exit 1}
exit
