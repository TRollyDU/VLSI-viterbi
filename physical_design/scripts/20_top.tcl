if {[llength [get_db designs]]} {error "Save then reset_design"}
cd $::env(ROOT)/top
source ../seed.tcl

set family $::env(FAMILY)
set root $::env(ROOT)
set fdir $root
lassign [setup $family $root] site p g files dirs
set_multi_cpu_usage -local_cpu 4
set_db init_power_nets [list $p]
set_db init_ground_nets [list $g]
read_mmmc [file join $fdir mmmc.tcl]
read_physical -lef $files
read_netlist [file join $fdir wrapper.v]
init_design
puts "Top instances [get_db insts .name]"
