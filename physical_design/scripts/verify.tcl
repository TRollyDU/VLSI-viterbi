# Restore the exact selected database. All writes go to the work directory.
set script_dir [file dirname [file normalize [info script]]]
set_multi_cpu_usage -local_cpu 4
read_db $::env(DESIGN_DB)
set_interactive_constraint_modes {cons}
set_propagated_clock [all_clocks]
extract_rc
source [file join $script_dir checks.tcl]
audit
source [file join $script_dir gates.tcl]

# Read the entire external test, including the reset and hold sequences.
set_analysis_view -setup {ss_view tt_view} -hold ff_view
set_propagated_clock [all_clocks]
extract_rc
read_activity_file -format VCD -scope tb_external/dut activity.vcd
foreach view {ss_view tt_view ff_view} {
    redirect -file reports/power_$view.rpt {report_power -view $view}
}
puts VERIFY_COMPLETE
exit 0
