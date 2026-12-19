set_multi_cpu_usage -local_cpu 4
read_db database
set_analysis_view -setup {ss_view tt_view} -hold ff_view
set_interactive_constraint_modes {cons}
set_propagated_clock [all_clocks]
set_db extract_rc_engine post_route
set_db extract_rc_effort_level medium
extract_rc
read_activity_file -format VCD -scope tb_external/dut $::env(PROJECT)/work/$::env(TAG)/layout/activity.vcd
foreach view {ss_view tt_view ff_view} {
    redirect -file reports/power_$view.rpt {report_power -view $view}
}
puts POWER_DONE
exit
