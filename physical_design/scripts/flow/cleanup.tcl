# Trim power stubs at the nearest connected via and remove residual pin tails.
file mkdir reports
redirect -file reports/grid.rpt {check_connectivity -type special -check_pg_ports -out_file reports/power_ground_details.rpt}
write_def routed.def -routing
puts [exec python3 ../trim_pg.py . scl]
read_def trim_pg.def -special_nets -delete_special_route
set nets [get_db [get_db nets -if {.is_power == false && .is_ground == false}] .name]
foreach status {fixed routed} {edit_trim_routes -nets $nets -status $status}
redirect -file reports/initial.rpt {check_drc -out_file reports/initial_details.rpt}
redirect -file reports/stubs.rpt {check_connectivity -type regular -out_file reports/stubs_details.rpt}
set repair {}
foreach report {initial stubs} {
    set f [open reports/${report}_details.rpt]
    while {[gets $f line]>=0} {
        if {[regexp {^Net (\S+): dangling} $line -> n] || [regexp {Regular Wire of Net (\S+)} $line -> n]} {lappend repair $n}
    }
    close $f
}
foreach n [lsort -unique $repair] {delete_routes -type regular -net $n}
route_eco
route_eco -fix_drc
# Check all remaining route violations together at the end of detail routing.
redirect -file reports/route_check.rpt {check_drc -out_file reports/drc_details.rpt}
redirect -file reports/antenna_check.rpt {check_process_antenna}
set f [open viterbi_top.antenna.rpt r]
set ant {}
while {[gets $f line]>=0} {
    if {[regexp {^(\S+) \([0-9]+\)} $line -> n]} {lappend ant $n}
}
close $f
set f [open reports/drc_details.rpt a]
foreach n $ant {puts $f "Regular Wire of Net $n "}
close $f
source ../audit_body.tcl
source ../recover.tcl
