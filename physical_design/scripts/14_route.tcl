set_db design_bottom_routing_layer met1
set_db design_top_routing_layer met4
set_db route_design_detail_end_iteration 25
set_propagated_clock [all_clocks]
route_design
route_eco -fix_drc
extract_rc
source ../../audit_body.tcl
audit
source ../../recover.tcl
see reports/setup.rpt 28
see reports/hold.rpt 28
see reports/drc_details.rpt
