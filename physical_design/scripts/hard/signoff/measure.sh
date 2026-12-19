#!/bin/bash
set -eu
cd "$1"
mkdir -p reports
test -e oracle.hex || ln -s ../oracle.hex oracle.hex
sed 's/dumpvars(1,/dumpvars(2,/' tb_top.sv > power_tb.sv
f=""
if [[ $1 == A1 ]];then f=+define+CHECK_FRAME;fi
xrun -64bit $f -access +r -v200x +define+GATE power_tb.sv cells.v routed.v +VCD +N=1024 > gate.log 2>&1
grep '^PASS' gate.log
grep -q 'scope module' activity.vcd
innovus -stylus -no_gui -files ../power.tcl </dev/null >power.log 2>&1
grep 'Total annotation coverage for all' power.log
grep 'Total Power:' reports/power*view.rpt
