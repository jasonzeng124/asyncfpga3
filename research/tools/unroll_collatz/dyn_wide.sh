#!/usr/bin/env bash
# dyn_wide.sh ROOT CPUSET:NAME... -- research/tools/dyn38/edge38.sh (used as is) on dyn_vecset.sh directories ROOT/NAME/
# (a second call set on an existing dyn38 route and GLS image), each in the background, pinned to its CPU set with
# DYN38_J = the set's CPU count. Each writes ROOT/NAME/edge/ and one status line in ROOT/NAME/result.txt in run38.sh's
# form (status=OK|NO-EDGE|CONTROL-FAILED ...). Logs: ROOT/NAME/edge.log; pids: ROOT/pids.txt.
set -euo pipefail
RT=$(cd "$1" && pwd); shift
R=$(cd "$(dirname "$0")/../../.." && pwd)
one() {   # W J
  local W=$1 row st rc
  "$R/research/tools/dyn38/edge38.sh" "$W" "$W/edge" > "$W/edge.log" 2>&1; rc=$?
  row=$(tail -1 "$W/edge/edge.txt" 2>/dev/null)
  if [ $rc != 0 ] || [ -z "$row" ]; then echo "status=NO-EDGE $(basename "$W") $(tail -1 "$W/edge.log")" > "$W/result.txt"; return; fi
  st=OK; case "$row" in *negctl_PASS*|*flip_BAD*) st=CONTROL-FAILED;; esac
  read -r K S pn sn sm ma mb E FF r n NM neg flip runs wall cs <<< "$row"
  echo "status=$st kernel=$K seed=$S vec=$(cat "$W/vec.src") nextpnr_ps=$pn sta_meas_ps=$ma sta_gls_ps=$mb edge_ps=$E first_fail_ps=$FF ratio=$r calls=$n cycles=$cs $neg $flip runs=$runs sim_wall_s=$wall" > "$W/result.txt"
}
export -f one; export R
for a in "$@"; do
  IFS=: read -r cs nm <<< "$a"
  n=$(python3 -c "import sys; print(sum(int(b) - int(a) + 1 for a, b in (x.split('-') if '-' in x else (x, x) for x in sys.argv[1].split(','))))" "$cs")
  rm -f "$RT/$nm/result.txt"
  nohup taskset -c "$cs" env DYN38_J="$n" bash -c 'one "$0"' "$RT/$nm" > /dev/null 2>&1 < /dev/null &
  echo "$! $nm cpus=$cs J=$n $(date -u +%H:%M:%S)" | tee -a "$RT/pids.txt"
  disown
done
