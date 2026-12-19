#!/usr/bin/env bash
# Run on a complete, hierarchy-matched netlist and SDF including macro interiors.
set -euo pipefail
cd "$(dirname "$0")"
here=$PWD
run=${1:?run name}
[[ $run =~ ^[a-zA-Z0-9_]+$ ]]
inputs=$(realpath "${2:?directory with routed.v postroute.sdf timed_cells.v}")
for f in routed.v postroute.sdf timed_cells.v; do test -s "$inputs/$f"; done
mkdir "$run"
cd "$run"
python3 "$here/../tb/tests/oracle.py" .
for corner in FF TT SS; do
  case $corner in FF) sel=MINIMUM;; TT) sel=TYPICAL;; SS) sel=MAXIMUM;; esac
  mkdir "$corner"
  (
    cd "$corner"
    ln -s ../oracle.hex .
    ln -s "$inputs/postroute.sdf" .
    cat >annotate.sv <<EOF
\`timescale 1ns/100fs
module annotate;
  initial \$sdf_annotate("postroute.sdf",tb.dut,,"annotate.log","$sel");
endmodule
EOF
    xrun -64bit -access +r -v200x -timescale 1ns/100fs -top tb -top annotate \
      -sdf_verbose -sdfstats stats.txt -negdelay +define+GATE \
      "$here/../tb/tb_top/tb_top.sv" "$inputs/timed_cells.v" "$inputs/routed.v" \
      annotate.sv +N=65536 +DUMP </dev/null >run.log 2>&1
    test -s stats.txt && test -s annotate.log || exit 1
    grep -Eq '^PASS frames= +65536 max= +43 sum= +2818048' run.log
    if grep -iE 'Timing violation|\*[EF],|^FAIL|\*W,SDF' run.log annotate.log; then exit 1; fi
    test -s wave.vcd
    echo "$corner completed. Check annotation counts in stats.txt before power analysis."
  )
done
