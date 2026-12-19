#!/usr/bin/env bash
set -euo pipefail
project=$(cd "$(dirname "$0")/../.." && pwd)
name=run01
if (( $# )); then name="$1"; fi
[[ "$name" =~ ^[a-zA-Z0-9][a-zA-Z0-9_-]*$ ]] || exit 2
log="$project/synthesis/logs/$name.console.log"
( set -o noclobber; : > "$log" ) || { echo "Existing log: $log" >&2; exit 1; }
python3 -u "$project/run_stage.py" synthesis "$name" 2>&1 | tee -a "$log"
