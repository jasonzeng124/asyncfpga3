#!/usr/bin/env bash
# run_so.sh ROUTEDIR OUT [TOOL] -- signoff_audit.py (both corners) on one route dir, timed
set -uo pipefail
. /tmp/bot/tmp/ss/tools/so_env.sh
R=/tmp/bot/tmp/wt_sosize; T=${3:-$R/research/tools/signoff_audit.py}
mkdir -p "$2"
/usr/bin/time -o "$2/time.txt" -f "%e s wall %U+%S cpu %M KB" python3 "$T" "$1" --out "$2" --corners slow,fast --jobs 1 \
  --prjxray "$TC/openxc7-src/prjxray" > "$2/log.txt" 2>&1; echo "rc $?" >> "$2/time.txt"
