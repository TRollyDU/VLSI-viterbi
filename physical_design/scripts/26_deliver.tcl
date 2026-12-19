write_sdf -version 3.0 -min_view ff_view -max_view ss_view top.sdf
write_parasitics -rc_corner rc -spef_file top.spef
write_netlist top_hier.v
foreach f {top.sdf top.spef top_hier.v routed.v routed.def reports/native.sdc database/root.init} {
    puts "$f [file size $f] bytes"
}
