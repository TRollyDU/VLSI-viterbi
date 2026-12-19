#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
python3 "$S/generate.py" "$W/syn" "$ROOT" "$LAB/04_recipe/eco" "$W/controller_top_check.v" |tee "$W/eco.log"
cat "$BLOCKS"/{controller,history,io_reset,metric_norm,traceback}/netlist.v "$ROOT/wrapper.v" > "$W/post_syn.v"
