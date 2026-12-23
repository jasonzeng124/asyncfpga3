#!/bin/bash
# lane2.sh -- the freed core (lane 0 done) takes lane 1's pass C now (into C2/, moved into C/ when done); when lane 1
# reports "pass A done" its driver (process group) is stopped before its own pass C, and pass B part 1/2 runs here.
set -u
N=~/dev2/proj/afpga-npnr
S=$N/scratch/rulec4
W=$N/runs/rulec4
BIN=$W/rulec_size.v3
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
log() { echo "$(date +%H:%M:%S) lane 2: $*" >> $W/drive.log; }
PG=$1   # lane 1's process group
( until grep -q "lane 1: pass A done" $W/drive.log; do sleep 3; done; kill -TERM -- -$PG; echo "$(date +%H:%M:%S) lane 2: stopped lane 1 (pgid $PG) after its pass A" >> $W/drive.log ) &
C=(--mode incr --threads 1 --line-order cpython --set-order cpython)
B=(--mode incr --threads 1 --py-round --line-order canonical --set-order cpython)
log "pass C part 1/2 start"; PART=1/2 SENS=$W/sens_fp $S/corpus4.sh $BIN $W/C2 "${C[@]}"; log "pass C part 1/2 done"
wait
for d in $W/C2/*/; do mv "$d" $W/C/; done; mv $W/C2/summary_1of2.txt $W/C/summary_1of2.txt; rmdir $W/C2
log "pass B part 1/2 start"; PART=1/2 SENS=$W/sens_py $S/corpus4.sh $BIN $W/B "${B[@]}"; log "pass B part 1/2 done"
log "LANE DONE"
