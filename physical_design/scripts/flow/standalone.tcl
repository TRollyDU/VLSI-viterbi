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
if {[catch check msg opts]} {puts stderr [dict get $opts -errorinfo]; exit 1}
exit 0
