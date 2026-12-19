#!/usr/bin/env bash
set -eu
source "$(dirname "$0")/env.sh"
mkdir -p "$LAB/work"
mkdir "$W"
cp -r "$LAB/04_recipe/flow" "$ROOT"
mkdir -p "$W/syn" "$W/images" "$W/sim"
for b in controller history io_reset metric_norm traceback; do mkdir "$W/syn/$b"; done
echo "$W"
