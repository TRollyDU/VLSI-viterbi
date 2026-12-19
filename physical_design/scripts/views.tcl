# Initialize each timing graph explicitly before checking endpoint coverage.
set_analysis_view -setup {ss_view tt_view} -hold ff_view
set_interactive_constraint_modes {cons}
set_propagated_clock [all_clocks]
set_db timing_analysis_type ocv
set_db timing_analysis_cppr both
foreach c {ss_dc tt_dc ff_dc} {
    set_timing_derate -delay_corner $c -early 0.95
    set_timing_derate -delay_corner $c -late 1.05
}
set_db delaycal_enable_si true
set_db extract_rc_engine post_route
set_db extract_rc_effort_level medium
extract_rc
foreach {view mode} {ss_view -late tt_view -late ff_view -early} {
    redirect -file reports/$view.rpt {report_timing $mode -view $view -max_paths 100}
}
redirect -file reports/check_views.rpt {check_timing -verbose}
puts VIEWS_DONE
