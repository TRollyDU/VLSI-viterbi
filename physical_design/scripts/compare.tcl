# Run after the stage audit: tclsh physical_design/scripts/compare.tcl check01
set pd [file dirname [file dirname [file normalize [info script]]]]
set tag [lindex $argv 0]
if {![regexp {^[A-Za-z0-9][A-Za-z0-9_-]*$} $tag]} {error "Specify a run name"}
set w [file dirname $pd]/work/$tag
set ref $pd/reports
if {[file isdirectory $w/03_scripts]} {
    set variant Gate5
    set dir $w/work/cadence/sim/layout/reports
    set net $w/work/cadence/post_syn.v
    set period 5.000
} else {
    set variant [file tail [lindex [glob -type d $w/hard/A?] 0]]
    set dir $w/hard/signoff/$variant/reports
    set net $w/hard/$variant/synth.v
    set period 3.571
}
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
proc net_body {path} {
    set s [regsub -all -line {//.*$} [contents $path] ""]
    return [regsub -all {\s+} [string trim $s] " "]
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
set old [metrics $ref]
set new [metrics $dir]
set same [expr {[net_body $net] eq [net_body $pd/viterbi_netlist.v]}]
puts "Netlist text matches after whitespace and line-comment normalization: $same"
file mkdir $ref/$tag
set f [open $ref/$tag/comparison.csv w]
puts $f "metric,reference,new,delta"
set changed 0
dict for {k val} $new {
    if {[dict exists $old $k]} {
        set prev [dict get $old $k]
        set diff [format %.10g [expr {$val-$prev}]]
        if {$val != $prev} {incr changed}
    } else {
        set prev ""
        set diff ""
    }
    puts $f "$k,$prev,$val,$diff"
    puts [format "%-12s %12s %12s %12s" $k $prev $val $diff]
}
puts $f "netlist_text_match,1,$same,[expr {$same-1}]"
close $f
if {[dict get $new setup_ns]<0 || [dict get $new hold_ns]<0} {error "Timing failed"}
puts "$variant $tag: physical checks passed, $changed numerical differences"

