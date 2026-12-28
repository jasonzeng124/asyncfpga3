#!/bin/bash
# run_resume.sh TAG TASK -- the resumed-search test of the re-pinned vdynr.sh (local VR_TAG, its own state dir):
#  start 1: vdynr.sh on ONE CPU; as soon as its saver has saved the sweep once ($ST/sweep/sweep.tsv), the timeout process is
#           sent SIGTERM (what the 690-min limit does: timeout signals its whole process group) -> NO-RESULT, state kept;
#  start 2: vdynr.sh again (3 CPUs): the saver must find the state, check the rebuilt route's md5 and hand the rows to edge38's
#           cache (resume=yes(N)); edge38 replays the search from the top, taking the saved rows from the cache.
set -uo pipefail
TAG=$1; TASK=$2
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/dynrepin; S=$WD/scripts
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared
cd $WD/wt; . research/tools/dyn38c/pin38.sh
read -r K SD F < <(grep -v '^#' research/data/validation/tasks_dyn.txt | sed -n "${TASK}p")
ST=$SHARED/local_parts/val_dyn/dynstate/${TAG}_${K}_s${SD}_${F}_$PIN38_TAG
L=$WD/out/${TAG}_driver.log; : > $L
log() { echo "$(date -u +%FT%TZ) $*" | tee -a $L; }
[ -e $ST ] && { log "state $ST exists: refusing to start (clean it first)"; exit 1; }
log "start 1: $K s$SD $F, state $ST"
( sed "s/taskset -c 13-15/taskset -c 15/" $S/run_body.sh > $S/run_body_1cpu.sh; chmod +x $S/run_body_1cpu.sh )
RB_RUNS=/tmp/bot/tmp/dynrepin/runs/${TAG}_r $S/run_body_1cpu.sh ${TAG}_start1 research/data/validation/vdynr.sh $TASK VR_TAG=$TAG VR_TIMEOUT=7777 &
P1=$!
while kill -0 $P1 2>/dev/null; do
  if [ -s $ST/sweep/sweep.tsv ]; then
    n=$(wc -l < $ST/sweep/sweep.tsv)
    TP=$(ps -eo pid,args | awk '$2 == "timeout" && $3 == "-k" && $4 == "120" && $5 == "7777" {print $1}')
    log "saved sweep seen ($n rows); timeout pid(s) '$TP': SIGTERM"
    for p in $TP; do kill -TERM $p; done
    break
  fi
  sleep 2
done
wait $P1
log "start 1 ended: $(cat $WD/out/${TAG}_start1/result_line.txt 2>/dev/null); state rows $(wc -l < $ST/sweep/sweep.tsv 2>/dev/null), sim.txt '$(cat $ST/sweep/sim.txt 2>/dev/null)'"
cp $ST/sweep/sweep.tsv $WD/out/${TAG}_saved_sweep.tsv 2>/dev/null; cp $ST/route.md5 $WD/out/${TAG}_saved_route.md5 2>/dev/null
[ "${STOP_AFTER_1:-0}" = 1 ] && exit 0
log "start 2"
RB_RUNS=/tmp/bot/tmp/dynrepin/runs/${TAG}_r $S/run_body.sh ${TAG}_start2 research/data/validation/vdynr.sh $TASK VR_TAG=$TAG VR_TIMEOUT=7778
log "start 2 ended: $(cat $WD/out/${TAG}_start2/result_line.txt 2>/dev/null)"
