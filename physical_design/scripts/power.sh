#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
cd "$W/sim/layout"
export DESIGN_DB="$ROOT/top/database"
test -s activity.vcd
innovus -stylus -no_gui -files "$S/verify.tcl" > innovus_console.log 2>&1
grep '^VERIFY_COMPLETE' innovus_console.log
python3 "$S/checkpins.py" routed.def
python3 "$S/report.py" . |tee metrics.json
