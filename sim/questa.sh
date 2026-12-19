#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
R=$PWD
mkdir -p work
Q=$(mktemp -d "$R/work/questa.XXXXXX")
echo "$Q"
cd "$Q"
cp "$R"/02_test/*.hex .
vlib work
vlog +cover=bcesft "$R"/01_inputs/rtl/*.v
vlog "$R"/02_test/tb_external.v
vsim -c -coverage -voptargs=+acc work.tb_external -do "onerror {quit -code 2}; onfinish stop; run -all; coverage save rtl.ucdb; quit -f" | tee run.log
grep 'PASS: EXT_CONTRACT.*frames=65814' run.log
if grep -q 'FAIL: EXT_CONTRACT' run.log; then exit 1; fi
vcover report -details -output coverage.txt rtl.ucdb
vcover report -html -output html rtl.ucdb
vcover report rtl.ucdb |tee summary.txt
