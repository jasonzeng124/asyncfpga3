#!/bin/bash
# e2e.sh MODE TAG CPUS -- resume across build directories, end to end, with vdynr.sh task 35 (fibcall s3 x2; its build38 sdf
# carries the build dir). MODE old = HEAD's vdynr.sh; patched = vdynr.sh + route_id.patch (worktree /tmp/bot/tmp/dynroute/wt).
# start 1 in RUNS=.../runsX until the saver's first save, then SIGTERM to its timeout (as the 690-min limit); start 2 in
# RUNS=.../runsY (ANOTHER build dir). old: start 2 stopped once the resume decision is logged; patched: start 2 runs to the end.
set -uo pipefail
MODE=$1; TAG=$2; CPUS=$3
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared TC=${TC:-$HOME/dev2/lib/fpgatoolchain} TMPDIR=/tmp/bot/tmp/dynroute/tmp
WD=$SHARED/helpers/dynroute; T=/tmp/bot/tmp/dynroute; E=$T/e2e/$TAG; O=$WD/out/e2e_$TAG
case $MODE in old) WR=$T/vdynr_old.sh;; patched) WR=$T/wt/research/data/validation/vdynr.sh;; *) exit 2;; esac
ST=$SHARED/local_parts/val_dyn/dynstate/${TAG}_fibcall_s3_x2; L=$O/driver.log
[ -e $ST ] && { echo "state $ST exists: refusing"; exit 1; }
rm -rf $E $O; mkdir -p $E $O; : > $L
log() { echo "$(date -u +%FT%TZ) $*" >> $L; }
tpid() { ps -eo pid,args | awk -v t=$1 '$2 == "timeout" && $3 == "-k" && $4 == "120" && $5 == t {print $1}'; }
start() {   # start N RUNS TIMEOUT
  mkdir -p $O/start$1 $2
  ( cd $T/wt && env VR_TAG=$TAG VR_TIMEOUT=$3 TASK=35 OUT=$O/start$1 RUNS=$2 JOBS=${E2E_JOBS:-3} taskset -c $CPUS bash $WR ) > $O/start$1/wrapper.log 2>&1
}
log "mode $MODE wrapper $WR state $ST"
start 1 $E/runsX 7701 & P=$!
while kill -0 $P 2>/dev/null; do
  if [ -s $ST/sweep/sweep.tsv ] && [ -s $ST/route.md5 ]; then log "start 1: saved ($(wc -l < $ST/sweep/sweep.tsv) rows); SIGTERM timeout $(tpid 7701)"; for p in $(tpid 7701); do kill -TERM $p; done; break; fi
  sleep 3
done
wait $P; log "start 1 ended: $(cat $O/start1/result_line.txt 2>/dev/null)"; cp $ST/route.md5 $O/saved_route.md5
start 2 $E/runsY 7702 & P=$!
if [ $MODE = old ]; then
  while kill -0 $P 2>/dev/null; do
    if grep -q "resume=" $ST/resume.log 2>/dev/null; then log "start 2 decided: $(grep 'resume=' $ST/resume.log | tail -1); SIGTERM timeout $(tpid 7702)"; for p in $(tpid 7702); do kill -TERM $p; done; break; fi
    sleep 3
  done
fi
wait $P; log "start 2 ended: $(cat $O/start2/result_line.txt 2>/dev/null)"
cp $ST/resume.log $O/resume.log 2>/dev/null; [ -f $O/resume.log ] || cp $SHARED/local_parts/val_dyn/dyn_${TAG}_fibcall_s3_x2/resume.log $O/ 2>/dev/null
for r in X Y; do ( cd $E/runs$r/jd/runs/dyn38/fibcall_s3/route 2>/dev/null && md5sum *.fasm *.sdf ) > $O/raw_md5_$r.txt; done
mv $ST $O/state_left 2>/dev/null; mv $SHARED/local_parts/val_dyn/dyn_${TAG}_fibcall_s3_x2 $O/result_dir 2>/dev/null
rm -rf $E; git -C /tmp/bot/repo worktree prune; log "done"
