# Reserve external tracks before fixing the five macro rectangles.
set_db assign_pins_edit_in_batch true
proc bus_pin {name x y} {
    edit_pin -pin $name -assign [list $x $y] -layer met2 -pin_depth 0.34 -pin_width 0.24 -snap track -fixed_pin true
}
proc side_pin {name x y} {
    edit_pin -pin $name -assign [list $x $y] -layer met3 -pin_depth 0.64 -pin_width 0.4 -snap track -fixed_pin true
}
foreach {i x} {5 15 9 22 10 11 11 20 12 35 13 33 14 31 15 29} {
    bus_pin [format {input_data[%d]} $i] $x $height
}
foreach {i y} {0 31 1 42 2 27 3 45 4 29 6 35 7 39 8 25} {
    side_pin [format {input_data[%d]} $i] 0 $y
}
foreach {i x} {0 8 1 4 2 26 3 30 4 24 5 18 6 14 7 11} {
    bus_pin [format {output_data[%d]} $i] $x 0
}
foreach {name y} {output_done 6 rstn 10 viterbi_enable 15} {
    side_pin $name $width $y
}
bus_pin clk 42 0
set_db assign_pins_edit_in_batch false
