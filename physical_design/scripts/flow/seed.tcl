proc setup {family root} {
    set lib $::env(LAB)/01_inputs/lef
    set files [list $lib/sky130_scl_9T.tlef $lib/sky130_scl_9T.lef $lib/sky130_scl_9T_phyCells.lef]
    set dirs {}
    foreach b {controller history io_reset metric_norm traceback} {
        set d $::env(BLOCKS)/$b
        lappend dirs -block_dir $d/database
        lappend files [lindex [glob $d/abstract.lef $d/outputs_hybrid.lef] 0]
    }
    return [list CoreSite VDD VSS $files $dirs]
}
proc power_bind {family p g} {
    if {$family eq "hd"} {
        foreach {pin net} [list VPWR $p VPB $p VGND $g VNB $g] {
            connect_global_net $net -type pg_pin -pin_base_name $pin -inst_base_name * -override -netlist_override
        }
    } else {
        foreach net [list $p $g] {connect_global_net $net -type pg_pin -pin_base_name $net -inst_base_name * -override -netlist_override}
    }
}
