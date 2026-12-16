#!/usr/bin/env bash
# dyn_launch.sh FRONT_ROOT ROOT CPUSET:KERNEL:SEED... -- one research/tools/dyn38/run38.sh (build38 + gls38 + edge38,
# used as is) per (kernel, placer seed), in the background, each pinned to its CPU set (taskset) with DYN38_J = the
# set's CPU count, so the edge search's parallel periods stay on its own cores. Logs: ROOT/KERNEL_sSEED.out; pids:
# ROOT/pids.txt. (PROGRAM 2026-12-04 16:00 item 3: Dynamatic on the predicated collatz sources.)
set -euo pipefail
FR=$(cd "$1" && pwd); mkdir -p "$2"; RT=$(cd "$2" && pwd); shift 2
R=$(cd "$(dirname "$0")/../../.." && pwd)
for a in "$@"; do
  IFS=: read -r cs k s <<< "$a"
  n=$(python3 -c "import sys; print(sum(int(b) - int(a) + 1 for a, b in (x.split('-') if '-' in x else (x, x) for x in sys.argv[1].split(','))))" "$cs")
  nohup taskset -c "$cs" env DYN38_J="$n" "$R/research/tools/dyn38/run38.sh" "$k" "$s" "$FR" "$RT" > "$RT/${k}_s$s.out" 2>&1 < /dev/null &
  echo "$! $k $s cpus=$cs J=$n $(date -u +%H:%M:%S)" | tee -a "$RT/pids.txt"
  disown
done
