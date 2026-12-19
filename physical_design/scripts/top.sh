set -euo pipefail
cd "$(dirname "$0")"
a=$1
[[ $a == A1 ]]
cd hard
s=signoff
mkdir -p "$s/$a" "$s/macro/$a"
cp "$a"/{top.sdc,blocks.txt,synth.v} "$s/$a/"
cp "$s/mmmc.tcl" "$s/$a/"
cp ../tb_top.sv "$s/$a/tb_top.sv"
f=""
if [[ $a == A1 ]];then f=+define+CHECK_FRAME;fi
cp "$s/oracle.hex" "$s/$a/"
(cd "$s/$a"
 cp synth.v routed.v
 python3 ../gate.py
 xrun -64bit -v200x +define+GATE $f tb_top.sv cells.v synth.v +N=65536 </dev/null >synth.log 2>&1
 grep '^PASS frames= *65536' synth.log)
(cd "$s";bash gencheck "$a")
(cd "$a";mkdir -p reports;innovus -stylus -no_gui -files ../quick.tcl </dev/null >route.log 2>&1
 grep '^EXPORT_OK' route.log
 grep -hE 'Total Violations|No DRC|Complete:' reports/{drc_details,antenna}.rpt)
cp "$a"/{routed.v,postroute.sdf} "$s/macro/$a/"
cp "$s/$a/cells.v" "$s/macro/$a/"
while read -r b;do cat "../blocks/$b/routed.v";done <"$a/blocks.txt" >"$s/macro/$a/macros.v"
cd "$s"
(cd macro;bash sim.sh "$a" 65536) >"$a/macro.log" 2>&1 &
pid=$!
(cd "$a";innovus -stylus -no_gui -files ../keep.tcl </dev/null >extract.log 2>&1
 grep '^EXTRACT_OK' extract.log)
bash simulate.sh "$a" 65536 >"$a/sdf.log" 2>&1 &
sim=$!
bash measure.sh "$a" >"$a/measure.log" 2>&1
wait "$pid"
wait "$sim"
cat "$a/macro.log" "$a/sdf.log"
echo FINISHED "$a"

