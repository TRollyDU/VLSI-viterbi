#!/usr/bin/env bash
source "$(dirname "$0")/env.sh" "$1"
cd "$W"
mkdir "$2"
cd "$2"
mkdir data
for f in "$PROJECT"/tb/tests/data/*.txt; do tr -d "\r" < "$f" > "data/$(basename "$f")"; done
cp "$PROJECT/tb/tests/"*.hex .
case "$2" in
rtl) files=("$PROJECT"/rtl/*.v);;
syn) files=("$PROJECT"/tb/tests/models/*.v "$S/outputs/$TAG/viterbi_netlist.v");;
layout) files=("$PROJECT"/tb/tests/models/*.v "$P/outputs/$TAG/routed.v");;
*) exit 2;;
esac
for top in tb_external tb_viterbi_control tb_viterbi_exhaustive; do
    log="$L/$2.$top.log"
    xrun -64bit -access +r -timescale 1ns/1ps -top "$top" "$PROJECT/tb/tb_top/$top.v" "${files[@]}" > "$log" 2>&1
    grep '^PASS:' "$log"
    if grep -E '^FAIL:|\*[EF],' "$log"; then exit 2; fi
done
