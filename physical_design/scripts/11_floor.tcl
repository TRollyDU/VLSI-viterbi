set chan [open floor.tcl r]
gets $chan first
set placement [read $chan]
close $chan
if {![string match "create_floorplan *" $first]} {error "Check floor.tcl"}
puts $first
eval $first
puts "DIE [get_db current_design .bbox] CORE [get_db current_design .core_bbox]"
