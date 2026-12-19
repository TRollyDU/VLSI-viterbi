#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
cd "$ROOT"
python3 proof.py top small
python3 "$S/checkpins.py" top/routed.def
python3 "$S/compare_clock.py" "$W/controller_top_check.v" top/routed.v
