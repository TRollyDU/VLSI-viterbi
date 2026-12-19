cd $::env(ROOT)/top
puts [exec python3 ../pg_plan.py scl]

set_multi_cpu_usage -local_cpu 4
set root $::env(ROOT)
set ::env(COMPACT_SOURCE_ONLY) 1
source [file join $root seed.tcl]
set family $::env(FAMILY)
read_db imported
set_interactive_constraint_modes {cons}
lassign [setup $family $root] site p g files dirs
delete_routes -type special -use signal
delete_routes -type special -use clock
if {$family eq "hd"} {
    foreach n {CTS_ccl_a_buf_00001 CTS_ccl_a_buf_00002} {
        set inst [get_db insts $n]
        lassign [lindex [get_db $inst .bbox] 0] lx ly rx ry
        create_inst -physical -name "ROOT_TAP_$n" -base_cell sky130_fd_sc_hd__tapvpwrvgnd_1 -location [list $rx $ly] -orient mx -place_status fixed
    }
    power_bind $family $p $g
}
source pg.tcl
set band [expr {$family eq "hd" ? 4.08 : 4.60}]
lassign [lindex [get_db current_design .bbox] 0] x0 y0 x1 y1
route_special -nets [list $p $g] -connect {core_pin} -area [list $x0 $y0 $x1 $band] -layer_change_range {met1 met4} -allow_jogging 1 -allow_layer_change 1 -crossover_via_layer_range {met1 met4} -target_via_layer_range {met1 met4}
if {$family eq "hd"} {
    route_special -nets [list $p $g] -connect {secondary_power_pin} -secondary_pin_net [list $p $g] -area [list $x0 $y0 $x1 $band] -layer_change_range {li1 met4} -allow_jogging 1 -allow_layer_change 1
}
file mkdir reports
redirect -file reports/pre_signal_pg.rpt {check_connectivity -type special -check_pg_ports}
write_db power_grid -def -verilog

see reports/pre_signal_pg.rpt
