# Reconnect all signal nets involved in the initial block DRC report.
set f [open reports/drc_details.rpt r]
set repair {}
while {[gets $f line] >= 0} {
    foreach {token name} [regexp -all -inline {Regular Wire of Net (\S+)} $line] {
        lappend repair $name
    }
}
close $f
if {[llength $repair]} {
    foreach n [lsort -unique $repair] {delete_routes -type regular -net $n}
    set_db route_design_detail_end_iteration 32
    route_eco
    route_eco -fix_drc
    extract_rc
    audit
}
