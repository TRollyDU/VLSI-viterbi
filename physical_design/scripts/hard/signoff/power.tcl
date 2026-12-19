set_multi_cpu_usage -local_cpu 2
read_db database
set_analysis_view -setup {ss_view tt_view} -hold ff_view
set_interactive_constraint_modes {cons}
set_propagated_clock [all_clocks]
set_db timing_analysis_type ocv
set_db timing_analysis_cppr both
foreach corner {ss_dc ff_dc tt_dc} {
 set_timing_derate -delay_corner $corner -early 0.95
 set_timing_derate -delay_corner $corner -late 1.05
}
set_db extract_rc_engine post_route
set_db extract_rc_effort_level medium
extract_rc
foreach view {ss_view tt_view ff_view} {
 if {$view eq "ff_view"} {set m -early} else {set m -late}
 redirect -file reports/reload_$view.rpt {report_timing $m -view $view -max_paths 20}
}
redirect -file reports/reload_check.rpt {check_timing -verbose}
puts RELOAD_OK
read_activity_file -format VCD -scope tb/dut activity.vcd
foreach view {ss_view tt_view ff_view} {
    redirect -file reports/power_$view.rpt {report_power -view $view}
}
puts POWER_DONE
exit 0
