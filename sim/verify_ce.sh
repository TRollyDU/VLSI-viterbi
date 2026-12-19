#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
root=$PWD
run=${1:-fsm01}
[[ $run =~ ^[a-zA-Z0-9_]+$ ]]
cov=$root/cov_store/$run
log=$root/sim/logs/$run
wave=$root/sim/waves/$run
html=$root/coverage_html/$run
mkdir -p work "$cov" "$log" "$wave" "$html"
mkdir work/$run
cd work/$run
python3 "$root/tb/tests/oracle.py" .
vlib work
vlog -sv +define+FCOV +define+CHECK_FRAME "$root/tb/tb_top/tb_top.sv" >"$log/compile.log"
vlog +cover=bcesft "$root"/rtl/*.v >>"$log/compile.log"
vsim -c -coverage -voptargs=+acc -onfinish stop -do "run -all; coverage save $cov/dut.ucdb; quit -f" work.tb +N=65536 +DUMP >"$log/rtl.log" 2>&1
grep -E 'FCOV decode|UNIQUE|PASS frames' "$log/rtl.log"
grep -Eq 'PASS frames= *65536 max= *43' "$log/rtl.log"
mv wave.vcd "$wave/"
vcover report -details -output "$cov/detail.txt" "$cov/dut.ucdb"
vcover report -codeAll -output "$cov/code.txt" "$cov/dut.ucdb"
vcover report -html -annotate -details -output "$html" "$cov/dut.ucdb"
vsim -c -voptargs=+acc -onfinish stop -do "run -all; quit -f" work.tb +N=16 +DUMP >"$log/quick.log"
mv wave.vcd "$wave/quick.vcd"
grep -q 'FCOV decode=100.000000 reset=100.000000' "$log/rtl.log"
grep -q 'Total Coverage By Instance .*100.00%' "$cov/code.txt"
test -s "$html/files/src2.js"
vlog -sv "$root/tb/tests/tb_blocks.sv" >>"$log/compile.log"
vsim -c -voptargs=+acc -onfinish stop -do "run -all; quit -f" tb_blocks >"$log/blocks.log"
grep -q BLOCK_PASS "$log/blocks.log"
mv blocks.vcd "$wave/"
python3 "$root/sim/six_metrics.py" "$cov"
