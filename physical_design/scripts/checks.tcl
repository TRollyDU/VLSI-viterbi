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
    write_netlist routed.v -flat
    write_def routed.def -routing
    puts AUDIT_DONE
}
