set S $::env(S)
set root $::env(ROOT)
set ::env(COMPACT_SOURCE_ONLY) 1
set ::lab_mode 1
proc begin_block {name} {
    if {$name ni {controller history io_reset metric_norm traceback}} {error "Unknown block"}
    if {[llength [get_db designs]]} {error "Save and reset_design first"}
    cd $::env(BLOCKS)/$name
    if {[file exists database]} {error "Existing database. Use a fresh working directory"}
    if {![file exists netlist.v]} {error "Run eco.sh first"}
    set ::block $name
    file mkdir reports
    puts "BEGIN $name [pwd]"
}
proc see {path {count 15}} {
    set fp [open $path r]
    while {$count>0 && [gets $fp line]>=0} {puts $line; incr count -1}
    close $fp
}
proc step {name} {
    puts ">>> $name"
    uplevel #0 [list source $::env(S)/$name.tcl]
    puts "DONE $name"
}
proc snap {name} {
    gui_fit
    update
    after 400
    update
    set image $::env(W)/images/$name.png
    if {[info exists ::env(LAB_CAPTURE)]} {
        exec import -window root $image
    } else {
        gui_dump_picture $image
    }
    puts "IMAGE $image"
}
puts "READY: begin_block controller"
