export LAB=$(cd "$(dirname "$BASH_SOURCE")/.." && pwd)
export W="$LAB/work/cadence"
export ROOT="$W/flow" FAMILY=scl
export BLOCKS="$ROOT/small" SEED_DB="$ROOT/top/seed" GEOMETRY="$ROOT/top/geometry.tcl"
export S="$LAB/03_scripts"
unset PYTHONOPTIMIZE
