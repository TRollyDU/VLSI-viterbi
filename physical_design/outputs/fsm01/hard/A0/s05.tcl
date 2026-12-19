set b viterbi_top
opt_design -post_cts -hold
report_timing -early > opt_hold.rpt
report_timing -late > opt_setup.rpt
puts DONE_s05
flush stdout
