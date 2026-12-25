#!/usr/bin/env bash
# smoke.sh NAME TASK [VAR=VALUE...] -- s11ab helper: np_s11a.sh's body run locally as a farm task would run it.
# The task's checkout = a worktree of claude/npnr (runs/s11ab/task, made once; the body moves it to research's pins
# itself); RUNS / OUT fresh in runs/s11ab/smoke/NAME; SHARED = runs/s11ab/shared with npnr/tc/m13 -> tc/m13 (the farm's
# m13 is byte-identical, 9bddef0ae9102339); the pack S11_PACK (default scratch/s11ab/smoke_pack.tsv), S11_P=1;
# VAR=VALUE extra (e.g. S11T_REQUIRE=0, S11T_SRC=<dir with the s11t patches>).  Under the lane lock, CPUs 6-7, nice 10, its own session.
set -u
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/s11ab; B=$D/runs/s11ab; NAME=$1; T=$2; shift 2
WT=$B/task
[ -d "$WT" ] || git -C "$D/repo" worktree add -q --detach "$WT" claude/npnr || exit 1
# the toolchain: tc/m13 unless S11_NPV=... S11_NPW=... S11_NPLIT=... are given (np_s11a.sh's smoke override)
export S11_NPV=${S11_NPV:-m13} S11_NPW=${S11_NPW:-9bddef0ae9102339} S11_NPLIT=${S11_NPLIT:-W-unmeasured}
mkdir -p "$B/shared/npnr/tc" "$B/t"; [ -e "$B/shared/npnr/tc/$S11_NPV" ] || ln -s "$D/tc/$S11_NPV" "$B/shared/npnr/tc/$S11_NPV"
O=$B/smoke/$NAME; rm -rf "$O"; mkdir -p "$O/RUNS" "$O/OUT"
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/$S11_NPV RUNS=$O/RUNS OUT=$O/OUT SHARED=$B/shared TASK=$T JOBS=2 \
  S11_PACK=${S11_PACK:-$S/smoke_pack.tsv} S11_P=${S11_P:-1} S11_TMPROOT=$B/t PYTHONDONTWRITEBYTECODE=1
for kv in "$@"; do export "$kv"; done
cd "$WT" || exit 1
echo "$NAME task $T start $(date -u +%FT%TZ) wt head $(git rev-parse --short HEAD) extra: $*" > "$O/drive.txt"
# S11T_SRC=DIR: its sdf_unescape_all.patch / kwin_start.patch are put into the task checkout's npnr/data/s11t (untracked)
# (and S11_NPA="FILE..." into npnr/data/s11ab/) for this run only, under the lock (as the farm checkout of claude/npnr will have them once committed)
flock "$D/scratch/arm.lock" bash -c '
  if [ -n "${S11T_SRC:-}" ]; then mkdir -p npnr/data/s11t && cp "$S11T_SRC"/sdf_unescape_all.patch "$S11T_SRC"/kwin_start.patch npnr/data/s11t/; fi
  if [ -n "${S11_NPA:-}" ]; then mkdir -p npnr/data/s11ab && cp $S11_NPA npnr/data/s11ab/; fi
  setsid nice -n 10 taskset -c 6,7 /usr/bin/time -o "$1/time.txt" -f "wall %e s, user %U s, sys %S s, max RSS (one process) %M KB" \
    bash "$2/${S11_BODY:-np_s11a.sh}" > "$1/task.log" 2>&1
  rc=$?; rm -rf npnr/data/s11t npnr/data/s11ab; exit $rc' _ "$O" "$S"
echo "$NAME end $(date -u +%FT%TZ) rc $?" >> "$O/drive.txt"
cat "$O/OUT/task_s11.txt" 2>/dev/null | tail -5
