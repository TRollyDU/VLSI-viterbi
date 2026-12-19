write_lef_abstract abstract.lef -top_layer met4 -obs_above_top_layer {met5}
write_db database -def -verilog
foreach f {abstract.lef database/root.init routed.v routed.def reports/native.sdc} {
    if {![file size $f]} {error "Missing $f"}
}
puts "BLOCK_READY $block"
