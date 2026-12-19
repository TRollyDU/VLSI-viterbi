#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
test -s oracle.hex || python3 oracle.py .
base=$PWD
for a in A1;do
 (
 mkdir -p q_$a
 cd q_$a
 cp ../oracle.hex .
 test -d work || vlib work
 f=""
 if [[ $a == A1 ]];then f=+define+CHECK_FRAME;fi
 vlog -sv +define+FCOV $f ../tb_top.sv ../ICGX1.v >compile.log
 vlog +cover=bcesft ../rtl/*.v >>compile.log
 vsim -c -coverage -voptargs=+acc -onfinish stop -do 'onerror {quit -code 2}; run -all; coverage save dut.ucdb; quit -f' work.tb +N=65536 >run.log 2>&1
 grep -E 'FCOV decode=|UNIQUE|PASS frames=' run.log
 grep -q 'PASS frames= *65536' run.log
 vcover report -codeAll -details -output detail.txt dut.ucdb
 vcover report -codeAll -output code.txt dut.ucdb
 grep -q 'FCOV decode=100.000000 reset=100.000000' run.log
 grep -q 'Total Coverage By Instance .*100.00%' code.txt
 awk '/^ +(Branches|Statements|Expressions|Conditions|Toggles|FSM)/{if($4!=0) exit 1}' code.txt
 tail -25 code.txt
 )
done
