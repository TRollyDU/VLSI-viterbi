#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
for b in "$@"; do
  cd "$W/syn/$b"
  BLOCK="$b" BATCH=1 genus -no_gui -files "$S/genus.tcl" > genus.log 2>&1
  grep "^GENUS_DONE $b" genus.log
  if grep '^Error' genus.log; then exit 1; fi
  test -s mapped.v && test -s mapped.sdc || exit 1
done
