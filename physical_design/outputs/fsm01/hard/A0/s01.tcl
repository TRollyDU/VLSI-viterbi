set b viterbi_top
set_multi_cpu_usage -local_cpu 1
set_db init_power_nets VDD
set_db init_ground_nets VSS
read_mmmc mmmc.tcl
set lib ../pdk/lef
read_physical -lef [list $lib/sky130_scl_9T.tlef $lib/sky130_scl_9T.lef $lib/sky130_scl_9T_phyCells.lef]
read_netlist mapped.v -top $b
init_design
set_dont_touch [get_cells {rstctrl rstou reset_gate}] true
puts DONE_s01
flush stdout
