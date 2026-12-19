eval $placement
# floor.tcl fixes all instances. Run placement before releasing them for routing.
set_db place_global_ignore_scan true
set_db place_global_place_io_pins false
place_design
foreach i [get_db insts] {set_db $i .place_status placed}
redirect -file reports/placed.rpt {check_place reports/placed_details.rpt}
see reports/placed_details.rpt 10
