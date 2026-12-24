#!/usr/bin/env bash
# drive.sh -- lfsr helper (2026-12-24): research's request v34w1p_m.sh task 7 (lfsrfind x2 s1, row 35) run locally in the
# research worktree runs/lfsr/res (4d110da4e74; only research/data/v32/v32_code.sh changed: v32_tc -> tc/m11, sha
# 3063c85359a5dc7d), with the farm's variables pointed at runs/lfsr/{RUNS,out,shared}, under the lane lock, CPUs 6-7, nice 10.
# While it runs (every 0.5 s): the sizer dir of iteration 1 (RUNS/sizer/su_lfsrfind_1_1) is mirrored by hard links into
# runs/lfsr/keep/sizer1 (auto_size.sh's inplace_done deletes each round's routed.json / arcs.tsv / ca after the iteration;
# a hard link keeps the file), the round-common files (dip.tsv, race_lines.txt) are copied on each change into
# keep/snap with an index of the round dirs present, and nextpnr's sizer-relevant environment (CA_ BD_ AUTO_ SZ_ NEXTPNR_
# PYTHON RULEC_ XRAY_RC_ TC XRAY_DB; names only for the rest) is saved once.  Stops the task once iteration 1's rule step is
# logged ("it 1 su_lfsrfind_1_1 ...") -- iterations 2+ are not needed.
set -u
D=$HOME/dev2/proj/afpga-npnr; L=$D/runs/lfsr; RES=$L/res
export RUNS=$L/RUNS OUT=$L/out SHARED=$L/shared TASK=7 JOBS=2 PYTHONDONTWRITEBYTECODE=1
mkdir -p "$RUNS" "$OUT" "$SHARED" "$L/keep/sizer1" "$L/keep/snap"
[ -d "$RES/build/frontend" ] || { mkdir -p "$RES/build" && cp -r "$D/runs/v341b/res/build/frontend" "$RES/build/"; }
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/m11
cd "$RES" || exit 1
echo "start $(date -u +%FT%TZ) head $(git rev-parse --short=11 HEAD)" > "$L/drive.txt"
setsid flock "$D/scratch/arm.lock" nice -n 10 taskset -c 6,7 bash research/cluster/requests/v34w1p_m.sh > "$L/task.log" 2>&1 &
P=$!
echo "task session $P" >> "$L/drive.txt"
SD=$RUNS/sizer/su_lfsrfind_1_1; LOG=$RUNS/auto/su_lfsrfind_1/log.txt; K=$L/keep; n=0; envd=0
declare -A last
step() {
  if [ -d "$SD" ]; then
    rsync -a --link-dest="$SD" "$SD/" "$K/sizer1/" 2>/dev/null
    for f in dip.tsv race_lines.txt; do
      [ -f "$SD/$f" ] || continue
      m=$(md5sum < "$SD/$f" | cut -c1-32)
      if [ "${last[$f]:-}" != "$m" ]; then
        last[$f]=$m; n=$((n + 1)); cp "$SD/$f" "$K/snap/$(printf %03d $n)_$f"
        echo "$(printf %03d $n) $(date -u +%T) $f $m rounds=$(cd "$SD" && ls -d r* 2>/dev/null | tr '\n' ,) status=$(cd "$SD" && ls r*/status.txt 2>/dev/null | cut -d/ -f1 | tr '\n' ,)" >> "$K/snap/index.txt"
      fi
    done
    if [ $envd = 0 ]; then
      for p in $(pgrep -x nextpnr-xilinx -u "$(id -u)"); do
        if tr '\0' '\n' < /proc/$p/environ 2>/dev/null | grep -qx "NEXTPNR_SIZER_DIR=$SD"; then
          tr '\0' '\n' < /proc/$p/environ | grep -E '^(CA_|BD_|AUTO_|SZ_|NEXTPNR_|PYTHON|RULEC_|XRAY_RC_|TC=|XRAY_DB=)' | sort > "$K/env_it1.txt"
          tr '\0' '\n' < /proc/$p/environ | cut -d= -f1 | sort > "$K/env_it1_names.txt"
          tr '\0' ' ' < /proc/$p/cmdline > "$K/cmdline_it1.txt"; echo "$p" > "$K/pid_it1.txt"
          envd=1; break
        fi
      done
    fi
  fi
}
stopped=0
while kill -0 $P 2>/dev/null; do
  step
  if [ $stopped = 0 ] && grep -q '^it 1 su_lfsrfind_1_1 ' "$LOG" 2>/dev/null; then
    sleep 2; step
    echo "stop $(date -u +%FT%TZ): iteration 1's rule step logged" >> "$L/drive.txt"
    pkill -TERM -s $P; stopped=1   # every process of the task session (timeout makes its own process group)
  fi
  sleep 0.5
done
wait $P; rc=$?; sleep 3; pkill -KILL -s $P 2>/dev/null
step
echo "end $(date -u +%FT%TZ) rc $rc stopped $stopped" >> "$L/drive.txt"
ps -eo pid,sid,cmd | awk -v s=$P '$2 == s' >> "$L/drive.txt"
