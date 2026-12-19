# Keep regular geometry imported from the five routed blocks.
foreach kind {wires vias} {
    set objects [get_db nets .$kind]
    if {[llength $objects]} {set_db $objects .status fixed}
}
set_db design_bottom_routing_layer met1
set_db design_top_routing_layer met5
set_db route_design_detail_end_iteration 20
set_db route_design_detail_fix_antenna true
set_db route_design_antenna_diode_insertion false
set_db route_design_with_timing_driven true
# Remove temporary block port stubs and route inter-block nets end to end.
foreach n [get_db [get_db nets -if {.is_power == false && .is_ground == false}] .name] {
    if {[string first "/" $n] < 0} {delete_routes -type regular -net $n}
}
route_design
route_eco -fix_drc
source ../cleanup.tcl
set_propagated_clock [all_clocks]
extract_rc
source [file join $root audit_body.tcl]
audit
write_db database -def -verilog
puts COMPACT_ROUTE_DONE
see reports/geometry.txt
see reports/setup.rpt 42
see reports/hold.rpt 42
