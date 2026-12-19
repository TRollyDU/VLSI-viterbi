source $::env(S)/lab.tcl
if {[catch {
    gui_show
    if {$::env(PHASE) eq "blocks"} {
        foreach name $::env(LIST) {
            begin_block $name
            step 10_init
            step 11_floor
            snap ${name}_floor
            step 12_place
            snap ${name}_place
            step 13_pg
            snap ${name}_pg
            step 14_route
            snap ${name}_route
            step 15_export
            reset_design
        }
    } else {
        foreach part $::env(LIST) {
            step $part
            if {$part ne "26_deliver"} {snap top_$part}
        }
    }
} msg opts]} {
    puts stderr "LAB_ERROR [dict get $opts -errorinfo]"
    exit 1
}
puts LAB_COMPLETE
exit 0
