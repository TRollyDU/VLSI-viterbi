# tclsh physical_design/scripts/audit.tcl final01
set pd [file dirname [file dirname [file normalize [info script]]]]
set root [file dirname $pd]
set tag [lindex $argv 0]
if {![regexp {^[A-Za-z0-9][A-Za-z0-9_-]*$} $tag]} {error "Specify a run name"}
set dir $pd/reports/$tag
set period 5.000
proc contents {path} {
    set f [open $path r]
    set s [read $f]
    close $f
    return $s
}
proc number {path pattern} {
    if {![regexp -line $pattern [contents $path] -> val]} {error "Missing number in $path"}
    return $val
}
proc metrics {d} {
    set m [dict create]
    foreach mode {setup hold} {
        dict set m ${mode}_ns [number $d/$mode.rpt {Slack:=\s*([-0-9.]+)}]
    }
    dict set m cell_um2 [number $d/area.rpt {^viterbi_top\s+[0-9]+\s+([0-9.]+)}]
    dict set m instances [number $d/area.rpt {^viterbi_top\s+([0-9]+)}]
    foreach view {ss tt ff} {
        set p $d/power_${view}_view.rpt
        if {![regexp {Power Units\s*=\s*1mW} [contents $p]]} {error "Check units: $p"}
        dict set m ${view}_mW [number $p {^Total Power:\s+([0-9.eE+-]+)}]
    }
    if {[file exists $d/geometry.txt]} {
        foreach line [split [string trim [contents $d/geometry.txt]] "\n"] {
            lassign $line attr bounds
            lassign $bounds x0 y0 x1 y1
            set key [expr {$attr eq "core_bbox" ? "core_um2" : "die_um2"}]
            dict set m $key [format %.4f [expr {($x1-$x0)*($y1-$y0)}]]
        }
    }
    return $m
}
foreach {r pattern} {
    drc_details {No DRC violations}
    connectivity_details {Found no problems}
    signal_details {Found no problems}
    power_ground_details {Found no problems}
    placement_details {No violations found}
    antenna {Complete:\s+0 Violations}
} {
    if {![regexp -nocase $pattern [contents $dir/$r.rpt]]} {error "Inspect $dir/$r.rpt"}
}
set constraints [contents $dir/constraints.rpt]
foreach kind {max_transition max_capacitance max_fanout pulse_width} {
    set i [string first "Check type : $kind" $constraints]
    set j [string first "Check type :" $constraints [expr {$i+1}]]
    if {$j<0} {set j [string length $constraints]}
    set part [string range $constraints $i [expr {$j-1}]]
    if {$i<0 || ![regexp -nocase {no violat} $part] || [string match *VIOLATED* $part]} {
        error "Inspect $kind in constraints.rpt"
    }
}
set clock [number $dir/clocks.rpt {clk\s+clk\s+\S+\s+([0-9.]+)}]
if {$clock != $period} {error "Unexpected clock period: $clock"}
# Check TT after explicit timing update. Only asynchronous RN pins are excepted.
set coverage [contents $dir/check_views.rpt]
if {[string match *clock_expected* $coverage]} {error "Missing clock after view refresh"}
foreach line [split $coverage "\n"] {
    if {[string match "*Unconstrained signal arriving*" $line] &&
        ![regexp {^\s*(uncons_endpoint|u_reset_(meta|sync)_n_reg/RN)\s} $line]} {
        error "Unexpected endpoint: $line"
    }
}
foreach view {ss_view tt_view ff_view} {
    set slack [number $dir/$view.rpt {Slack:=\s*([-0-9.]+)}]
    if {$slack < 0} {error "Negative slack in $view"}
    puts "$view slack $slack ns"
}
set metrics [metrics $dir]
foreach stage {rtl syn layout} {
    foreach {bench mark} {
        tb_external {PASS: EXT_CONTRACT.*frames=65814}
        tb_viterbi_control {PASS: N02 .*completed=31}
        tb_viterbi_exhaustive {PASS: N01 four file pairs; total=178432}
    } {
        set text [contents $root/sim/logs/$tag/$stage.$bench.log]
        if {![regexp $mark $text] || [regexp {FAIL:|\*[EF],} $text]} {error "Check $stage $bench"}
    }
}
foreach key {setup_ns hold_ns} {
    if {[dict get $metrics $key]<0} {error "$key failed"}
}
set rtl [contents $root/synthesis/outputs/$tag/viterbi_netlist.v]
if {[regexp -all -line {^\s*module\s+} $rtl]!=1} {error "Expected one flattened module"}
if {![regexp {Total annotation coverage.*= 100%} [contents $pd/logs/$tag/power.log]]} {error "Check VCD annotation"}
foreach name {innovus power} {
    if {[regexp -line {^\*\*ERROR|^ERROR:} [contents $pd/logs/$tag/$name.log]]} {error "Inspect $name.log"}
}
set f [open $dir/summary.csv w]
puts $f "metric,value"
dict for {name val} $metrics {
    puts $f "$name,$val"
    puts "$name = $val"
}
close $f
puts "FLAT_CHECKS_PASS"

