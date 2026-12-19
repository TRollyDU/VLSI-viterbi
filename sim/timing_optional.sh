#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
: "${TIMING_MODELS:?Need absolute directory with matched timing cells}"
: "${TIMING_TB:?Need absolute path to timing-aware tb_external}"
cd "$W/sim"
mkdir -p timed
cd timed
cp "$LAB"/02_test/*.hex .
cat > max.cmd <<EOF
COMPILED_SDF_FILE = "$ROOT/top/top.sdf.X",
SCOPE = tb_external.dut,
MTM_CONTROL = "MAXIMUM",
LOG_FILE = "annotation.log";
EOF
xmsdfc "$ROOT/top/top.sdf"
xrun -64bit -access +r -timescale 1ns/1ps -top tb_external -sdf_cmd_file max.cmd -sdf_verbose "$TIMING_MODELS"/*.v "$ROOT/top/top_hier.v" "$TIMING_TB" | tee timed.log
echo "Check annotation.log and timed.log manually before accepting results."
