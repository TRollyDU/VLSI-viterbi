set f [open extents.tsv w]
foreach {b x y} $fp_blocks {
    place_inst $b $x $y r0 -fixed
    set inst [get_db insts $b]
    puts $f "$b\t[get_db $inst .location]\t[get_db $inst .bbox]"
}
puts $f "die\t[get_db current_design .bbox]"
puts $f "core\t[get_db current_design .core_bbox]"
close $f
power_bind $family $p $g
if {$family eq "hd"} {
    set std [get_db [get_db insts -if {.place_status == unplaced}] .name]
    set x 11.5
    foreach name $std {
        place_inst $name $x 1.36 r0 -fixed
        set x [expr {$x+9.2}]
    }
} else {
    foreach {n x} {shift_gate 1.38 drive_s2 9.20 result_west 14.26 drive_s3 22.08 shift_east 27.14 result_gate 34.96 result_request 42.78 finish_inv 44.62 top_step 46.00 top_clk_tail 55.20 top_finish 60.26} {
        set inst [get_db insts $n]
        if {[llength $inst] != 1} {error "Missing top drive cell $n"}
        set_db $inst .dont_touch true
        place_inst $n $x 0.46 mx -fixed
    }
}
redirect -file placement.rpt {check_place placement_details.rpt}
redirect -file fp_tracks.rpt {check_floorplan}
write_db seed -def -verilog
write_def seed.def -floorplan
puts SEED_DONE
see extents.tsv
