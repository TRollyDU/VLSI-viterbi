#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
bash synthesis/scripts/run.sh "$1"
bash physical_design/scripts/run.sh "$1"
