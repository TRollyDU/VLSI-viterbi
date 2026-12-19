set_multi_cpu_usage -local_cpu 4
read_db database
source $::env(PROJECT)/physical_design/scripts/views.tcl
exit
