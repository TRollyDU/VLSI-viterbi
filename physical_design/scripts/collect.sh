#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
cd "$LAB"
test -s work/cadence/sim/layout/metrics.json
test -s work/cadence/flow/top/top.sdf
test -s work/cadence/flow/top/top.spef
tar --exclude='*/xcelium.d' --exclude='*/fv' --exclude='*/.nfs*' -czf results.tgz 01_inputs 02_test 03_scripts 04_recipe SHA256SUMS work/cadence
tar tzf results.tgz > results.list
