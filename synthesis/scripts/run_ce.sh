#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
root=$PWD
run=${1:?new run name}
[[ $run =~ ^[a-zA-Z0-9_]+$ ]]
log=$root/sim/logs/$run
wave=$root/sim/waves/$run
out=$root/synthesis/outputs/$run
rpt=$root/synthesis/reports/$run
syn=$root/synthesis/logs/$run
mkdir -p work "$log" "$wave" "$out" "$rpt" "$syn"
mkdir work/$run
cd work/$run
ln -s "$root/rtl" rtl
ln -s "${PDK:-$root}" pdk
python3 "$root/tb/tests/oracle.py" .
xrun -64bit -timescale 1ns/100fs -sv +define+CHECK_FRAME -access +r rtl/*.v "$root/tb/tb_top/tb_top.sv" -top tb +N=65536 +DUMP >"$log/xrun.log" 2>&1
grep -Eq "PASS frames= *65536 max= *43 sum= *2818048" "$log/xrun.log"
mv wave.vcd "$wave/xrun.vcd"
xrun -64bit -timescale 1ns/1ps -sv -access +r rtl/*.v "$root/tb/tests/tb_blocks.sv" -top tb_blocks >"$log/xrun_blocks.log" 2>&1
grep BLOCK_PASS "$log/xrun_blocks.log"
mv blocks.vcd "$wave/xrun_blocks.vcd"
cp "$root/synthesis/scripts/synthesis.tcl" map.tcl
for b in acs_pmu bmu decision_re result_bank controller reset_sync iu; do
  mkdir "$b"
  (cd "$b"
   BLOCK=$b genus -no_gui -files ../map.tcl </dev/null >"$syn/$b.log" 2>&1
   grep -q '^SYNTH_OK' "$syn/$b.log"
   cp genus.v "$out/$b.v"
   cp genus.sdc "$out/$b.sdc"
   for r in area timing; do cp "$r.rpt" "$rpt/$b.$r.rpt"; done)
done
