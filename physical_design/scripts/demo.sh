#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
cd "$W"
demo(){
  export PHASE="$1" LIST="$2"
  innovus -stylus -files "$S/demo.tcl" > "$PHASE.log" 2>&1
  grep '^LAB_COMPLETE' "$PHASE.log"
}
case "$1" in
  blocks) demo blocks "${2:-controller history io_reset metric_norm traceback}" ;;
  seed) demo seed "20_top 21_floor 22_seed" ;;
  assemble) demo assemble "23_assemble" ;;
  route) demo route "24_power 25_route 26_deliver" ;;
esac
