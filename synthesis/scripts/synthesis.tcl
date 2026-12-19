# Block synthesis before clock gating
set root $::env(LAB)
set block $::env(BLOCK)
set_db max_cpus_per_server 4
read_libs $root/01_inputs/lib/sky130_ss_1.62_125_nldm.lib
if {$block eq "controller"} {
    read_hdl $root/01_inputs/rtl/controller.v
} else {
    read_hdl -sv [lsort [glob $root/01_inputs/rtl/*.v]]
    set_db auto_ungroup none
}
elaborate $block
read_sdc $root/01_inputs/sdc/$block.sdc
set_db [get_db lib_cells *SDFF*] .dont_use true
set_db syn_generic_effort high
set_db syn_map_effort high
set_db syn_opt_effort high
syn_generic
syn_map
syn_opt
write_hdl > mapped.v
write_sdc > mapped.sdc
report_area > area.rpt
report_timing > timing.rpt
puts "GENUS_DONE $block"
if {[info exists ::env(BATCH)]} {exit}
