foreach v {ss_view tt_view ff_view} {
 set_analysis_view -setup [list $v] -hold [list $v]
 set_interactive_constraint_modes {cons}
 set_propagated_clock [all_clocks]
 report_timing -late -max_paths 10 > reports/${v}_late.rpt
 report_timing -early -max_paths 10 > reports/${v}_early.rpt
 check_timing -verbose > reports/check_${v}.rpt
}
set_analysis_view -setup {ss_view tt_view} -hold ff_view
puts DONE_s14
flush stdout
