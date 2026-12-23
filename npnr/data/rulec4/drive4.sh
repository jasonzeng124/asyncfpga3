#!/bin/bash
# drive4.sh LANE -- M4's test runs, two lanes of one core each (the task's 2-core budget), detached.
#   lane 0: M2/M3 regression (114 band audits) -> pass A part 0/2 -> pass C part 0/2 -> pass B part 0/2
#   lane 1: horner x8: corner_audit.py per band + merge_rules.py (timed), rulec_size on it -> A 1/2 -> C 1/2 -> B 1/2
# pass A: py-round, CPython line/set order, INCR with every 8th sensitivity run and every verify run also made FULL and
#         compared row by row (CHECK); the sensitivities cached.   pass B: as A with the canonical line order, from A's
#         cache.   pass C: full precision (no --py-round), INCR.
set -u
L=$1
N=~/dev2/proj/afpga-npnr
S=$N/scratch/rulec4
W=$N/runs/rulec4
BIN=$W/rulec_size.v3
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
log() { echo "$(date +%H:%M:%S) lane $L: $*" >> $W/drive.log; }
A=(--mode check --check-every 8 --threads 1 --py-round --line-order cpython --set-order cpython)
B=(--mode incr --threads 1 --py-round --line-order canonical --set-order cpython)
C=(--mode incr --threads 1 --line-order cpython --set-order cpython)
if [ "$L" = 0 ]; then
  log "regress3 start"; $S/regress3.sh $W/rulec_cli.v3 $W/regress3; log "regress3 done: $(grep -c ' SAME$' $W/regress3/summary.txt) SAME of $(wc -l < $W/regress3/summary.txt)"
else
  H=$W/horner
  for b in 0.20 0.31; do
    log "horner python $b start"
    rm -rf $H/py/rule_$b; mkdir -p $H/py
    env BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 \
      BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 \
      CA_PAD_STALL_PS=10 CA_JOBS=1 \
      /usr/bin/time -f "wall %e user %U sys %S maxrss_kb %M" -o $H/py/time_$b.txt \
      nice -n 10 python3 $W/src/research/tools/corner_audit.py $H/in/seed1 --prefix bridge_i.udut. --band $b \
        --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out $H/py/rule_$b > $H/py/stdout_$b.txt 2>&1 < /dev/null
    log "horner python $b done: $(cat $H/py/time_$b.txt | tail -1)"
  done
  python3 $W/src/research/tools/auto/merge_rules.py $H/py/rule $H/py/rule_0.20 $H/py/rule_0.31
  printf 'name horner_u8\nrun_root %s\nreference_tree %s\nbands 0.20 0.31\n' "$H/in" "$W/src" > $H/py/knobs.txt
  mkdir -p $H/rc
  for b in 0.20 0.31; do
    log "horner rulec $b start"
    nice -n 10 $BIN --sdf $H/py/rule_$b/soak.sdf --json $H/in/seed1/pnr/soak_routed.json --sizes $H/in/seed1/pnr/sizes.vh \
      --band $b --out $H/rc/rule_$b --route $H/rc/seed1 --sens-cache $H/rc/sens_$b.sens "${A[@]}" > $H/rc/stdout_$b.err 2>&1
    log "horner rulec $b done: $(grep '^total' $H/rc/rule_$b/timing.txt) $(tail -1 $H/rc/stdout_$b.err)"
  done
  $BIN --merge $H/rc/rule $H/rc/rule_0.20 $H/rc/rule_0.31
  { python3 $S/rulec_cmp.py $H/py $H/rc -v; python3 $S/cmp4.py $H/py $H/rc; } > $H/rc/cmp.txt 2>&1
  log "horner cmp: $(grep OUTCOME $H/rc/cmp.txt | tail -1 | cut -c1-200) | $(tail -1 $H/rc/cmp.txt)"
fi
log "pass A start"; PART=$L/2 SENS=$W/sens_py $S/corpus4.sh $BIN $W/A "${A[@]}"; log "pass A done"
log "pass C start"; PART=$L/2 SENS=$W/sens_fp $S/corpus4.sh $BIN $W/C "${C[@]}"; log "pass C done"
log "pass B start"; PART=$L/2 SENS=$W/sens_py $S/corpus4.sh $BIN $W/B "${B[@]}"; log "pass B done"
log "LANE DONE"
