set -euo pipefail
cd "$(dirname "$0")"
one(){
 (cd blocks/"$1"
  innovus -stylus -no_gui -files run.tcl </dev/null >build.log 2>&1
  grep -q '^BLOCK_DONE' build.log
  if grep -E '^MODEL_ERR|^\*\*ERROR' build.log;then exit 2;fi
  for v in ss tt ff;do test -s "$v"_view.lib;done
  grep -q 'No DRC' drc.rpt
  grep -q 'Found no' conn.rpt
  grep -q 'Complete: 0' antenna.rpt
  grep -q 'No violations' place.rpt
  echo "BLOCK_OK $1")
}
pids=()
for b in aspx0 aspd1 aspl2 aspn3 aspd5 aspi5;do
 one "$b" &
 pids+=("$!")
done
for p in "${pids[@]}";do wait "$p";done
cd hard
for b in aspx0 aspd1 aspl2 aspn3 aspd5 aspi5;do
 mkdir -p "$b";cp "../blocks/$b/cut.lef" "$b/"
done
python3 abstract.py
for b in aspx0 aspd1 aspl2 aspn3 aspd5 aspi5;do test -s "$b/antenna.lef";done
echo ABSTRACT_OK

