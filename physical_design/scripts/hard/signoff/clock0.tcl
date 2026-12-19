set_interactive_constraint_modes {cons}
foreach e {-early -late} {
 foreach t {-min -max} {
  foreach p {-rise -fall} {
   set_clock_latency -source $e $t $p -clock clk 0.0 [get_ports clk]
  }
 }
}
set_propagated_clock [all_clocks]
