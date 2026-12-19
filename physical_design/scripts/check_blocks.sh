#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
cd "$ROOT"
export EXPORT=yes
for b in controller history io_reset metric_norm traceback; do
    export BLOCK_DB="$BLOCKS/$b/database"
    mkdir -p "audit/small/$b"
    (cd "audit/small/$b" && innovus -stylus -no_gui -files "$ROOT/standalone.tcl" > verify.log 2>&1 && test -d ilm)
    python3 - "$b" <<'PY'
from validate import status, P
import sys
r=status(P('audit/small')/sys.argv[1])
print(sys.argv[1],r)
assert r['pass']
PY
done
