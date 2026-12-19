#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
mkdir -p "$W/sim/$1"
cd "$W/sim/$1"
cp "$LAB"/02_test/*.hex .
models=("$LAB"/02_test/models/*.v)
case "$1" in
  rtl) files=("$LAB"/01_inputs/rtl/*.v) ;;
  raw) files=("${models[@]}" "$W"/syn/*/mapped.v "$LAB/01_inputs/rtl/viterbi_top.v") ;;
  syn) files=("${models[@]}" "$W/post_syn.v") ;;
  layout) files=("${models[@]}" "$ROOT/top/routed.v") ;;
  *) exit 2 ;;
esac
xrun -64bit -access +r -timescale 1ns/1ps -top tb_external "${files[@]}" "$LAB/02_test/tb_external.v" |tee simulation.log
grep 'PASS: EXT_CONTRACT.*frames=65814' simulation.log
if grep -q 'FAIL: EXT_CONTRACT' simulation.log; then exit 1; fi
