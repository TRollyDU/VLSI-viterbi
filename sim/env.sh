set -euo pipefail
export PROJECT=$(cd "$(dirname "$BASH_SOURCE")/.." && pwd)
export TAG=$1
[[ "$TAG" =~ ^[a-zA-Z0-9][a-zA-Z0-9_-]*$ ]]
export W="$PROJECT/work/$TAG"
export S="$PROJECT/synthesis"
export P="$PROJECT/physical_design"
export L="$PROJECT/sim/logs/$TAG"
mkdir -p "$L"
