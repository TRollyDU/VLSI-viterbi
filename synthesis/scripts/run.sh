#!/usr/bin/env bash
source "$(dirname "$0")/../../sim/env.sh" "$1"
cd "$PROJECT"
sha256sum -c docs/rtl.sha256
mkdir -p work
mkdir "$W" "$S/logs/$TAG" "$S/reports/$TAG" "$S/outputs/$TAG" "$W/genus"
bash sim/check.sh "$TAG" rtl
cd "$W/genus"
ln -s "$S/reports/$TAG" reports
ln -s "$S/outputs/$TAG" outputs
genus -no_gui -files "$S/scripts/synthesis.tcl" </dev/null > "$S/logs/$TAG/genus.log" 2>&1
grep '^SYNTH_DONE' "$S/logs/$TAG/genus.log"
bash "$PROJECT/sim/check.sh" "$TAG" syn
touch "$W/syn_ok"
