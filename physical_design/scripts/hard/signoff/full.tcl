set cnt 0
foreach n [get_db nets] {
 if {![regexp {^u_(bmu|pm|iu|ou|dec|re|ctrl|reset)/} [get_db $n .name]]} continue
 foreach w [concat [get_db $n .wires] [get_db $n .vias]] {set_db $w .status fixed; incr cnt}
}
puts "LOCKED $cnt"
