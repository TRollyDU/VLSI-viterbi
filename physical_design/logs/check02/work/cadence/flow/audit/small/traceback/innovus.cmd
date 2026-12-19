#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Sat Dec 19 16:27:17 2026                
#                                                     
#######################################################

#@(#)CDS: Innovus v21.19-s058_1 (64bit) 04/04/2024 09:59 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 21.19-s058_1 NR231113-0413/21_19-UB (database version 18.20.605) {superthreading v2.17}
#@(#)CDS: AAE 21.19-s004 (64bit) 04/04/2024 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 21.19-s010_1 () Mar 27 2024 01:55:37 ( )
#@(#)CDS: SYNTECH 21.19-s002_1 () Sep  6 2023 22:17:00 ( )
#@(#)CDS: CPE v21.19-s026
#@(#)CDS: IQuantus/TQuantus 21.1.1-s966 (64bit) Wed Mar 8 10:22:20 PST 2023 (Linux 3.10.0-693.el7.x86_64)

#@ source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/work/cadence/flow/standalone.tcl
#@ Begin verbose source (pre): source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/work/cadence/flow/standalone.tcl
proc check {} {
    set_multi_cpu_usage -local_cpu 3
    read_db $::env(BLOCK_DB)
    set_interactive_constraint_modes {cons}
    # Mark the existing locations as placed for ILM export. Do not run placement.
    if {$::env(EXPORT) eq "yes"} {
        foreach i [get_db insts] {set_db $i .place_status placed}
    }
    set_propagated_clock [all_clocks]
    extract_rc
    source $::env(ROOT)/audit_body.tcl
    audit
    if {$::env(EXPORT) eq "yes"} {
        write_ilm -to_dir ilm -model_type timing -opt_stage postcts
    }
}
#@ Begin verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/work/cadence/flow/audit_body.tcl (pre)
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
#@ End verbose source /home/tdung_k68/Desktop/PhDung/check_1912a/viterbi_project_v1_5_final/work/check02/work/cadence/flow/audit_body.tcl
if {[catch check msg opts]} {...}
exit 0
