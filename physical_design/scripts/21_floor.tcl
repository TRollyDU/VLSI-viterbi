source $::env(GEOMETRY)
create_floorplan -no_snap_to_grid -site $site -die_size $fp_die
lassign $fp_die width height
source $root/pins.tcl
puts "DIE [get_db current_design .bbox]"
