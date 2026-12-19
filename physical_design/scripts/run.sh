#!/usr/bin/env bash
source "$(dirname "$0")/../../sim/env.sh" "$1"
test -f "$W/syn_ok"
mkdir "$W/pd" "$P/logs/$TAG" "$P/reports/$TAG" "$P/outputs/$TAG"
cd "$W/pd"
ln -s "$P/reports/$TAG" reports
innovus -stylus -no_gui -files "$P/scripts/flat.tcl" </dev/null > "$P/logs/$TAG/innovus.log" 2>&1
grep '^PNR_DONE' "$P/logs/$TAG/innovus.log"
cp routed.v routed.def top.spef postroute.sdf reports/native.sdc "$P/outputs/$TAG/"
bash "$PROJECT/sim/check.sh" "$TAG" layout
innovus -stylus -no_gui -files "$P/scripts/power.tcl" </dev/null > "$P/logs/$TAG/power.log" 2>&1
grep '^POWER_DONE' "$P/logs/$TAG/power.log"
# Re-evaluate all active corners from the saved post-route database.
xmsdfc postroute.sdf > "$P/logs/$TAG/compile_sdf.log" 2>&1
test -s postroute.sdf.X
innovus -stylus -no_gui -files "$P/scripts/recheck.tcl" </dev/null > "$P/logs/$TAG/views.log" 2>&1
grep ^VIEWS_DONE "$P/logs/$TAG/views.log"
tclsh "$P/scripts/audit.tcl" "$TAG" | tee "$P/logs/$TAG/audit.log"
