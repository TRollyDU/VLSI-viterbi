# Report the enable timing of each physically present clock gate.
foreach gate {result_gate result_west shift_gate shift_east} {
    if {![llength [get_db insts $gate]]} { continue }
    foreach {mode analysis} {setup -late hold -early} {
        redirect -file reports/${gate}_${mode}.rpt {
            report_timing $analysis -to [get_pins $gate/E]
        }
    }
}
