#!/usr/bin/env bash
# lanes_rw.sh -- rw check 4: test_memory_10 s2 (4 bd_muxes: 8 W rows per audit run) at research 203da2033c2 + v34.1c parts
# (runs/rw/res), no environment, twice, each under scratch/arm.lock (lane_rw.sh), CPUs 6-7, nice 10:
#   tm_m11  tc/m11: its REV34 is c2d4f478bc3's, so every round refuses the patched tree by hash and falls back to the
#           step command, research's size_step.sh at the patched tree (the Python round, rule W in it);
#   tm_rwc  tc/rwc (npnr-rw, compat): every round in-process.
# Then: rounds / fell back, the final route md5s, cmp_round.py between the two sizer trees, each round's ca/rule*/sizes.vh
# whole files; prune both lanes (prune_lane.sh) after the rows are written.  Log runs/rw/lanes.log.
set -u
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/rw; O=$D/runs/rw; R=$O/res
log() { echo "$(date -u +%T) $*" >> $O/lanes.log; }
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONDONTWRITEBYTECODE=1
TMSPEC=$R/research/data/suite/board/tree/test_memory_10_s2.spec
lanesum() { # NAME
  local L=$O/$1; log "$1: $(tail -1 $L/info.txt | cut -c1-200)"; grep -E "^final|^round" $L/info.txt | while read -r l; do log "  $l"; done
  log "  $(grep -h -E 'in-process rounds: ' $L/pnr.log | tail -1 | cut -c1-200)"
  grep -h -E "IN-PROCESS ROUND FAILED" $L/pnr.log | cut -c1-400 | while read -r l; do log "  $l"; done
  log "  residue lines: pnr.log $(grep -c 'floating-point residue' $L/pnr.log), report.txt $(cat $L/lane/sizer/*/r*/ca/rule_*/report.txt 2>/dev/null | grep -c 'residue (full precision)')"
}
for v in m11:tm_m11 rwc:tm_rwc; do
  t=${v%%:*}; n=${v#*:}
  [ $t = rwc ] && while ! grep -q "rwc rc=0" $O/build_rwc.out 2>/dev/null; do grep -q "rwc rc=" $O/build_rwc.out 2>/dev/null && { log "build rwc failed"; exit 1; }; sleep 30; done
  log "#### $n start (tc/$t; $(uptime | sed 's/.*load/load/'))"
  bash $S/lane_rw.sh $TMSPEC $n $D/tc/$t $R > $O/${n}_lane.out 2>&1; log "$n lane rc=$?"; lanesum $n
done
A=$O/tm_m11/lane/sizer/bq_test_memory_10_2; B=$O/tm_rwc/lane/sizer/bq_test_memory_10_2
python3 $D/scratch/m5b/cmp_round.py $A $B > $O/tm_cmp.txt 2>&1
log "cmp_round tm_m11 (Python step) vs tm_rwc: rc=$? $(grep -c -i 'differ\|only in' $O/tm_cmp.txt) differ/only lines; $(tail -1 $O/tm_cmp.txt | cut -c1-200)"
grep -i "differ\|only in" $O/tm_cmp.txt | head -20 | while read -r l; do log "    $l"; done
m() { sed -E 's#corner_audit.py [^:]*:#corner_audit.py <RD>:#' "$1"; }
for r in 1 2 3 4 5 6; do [ -d $A/r$r ] || [ -d $B/r$r ] || continue; for f in rule/sizes.vh rule_slow/sizes.vh rule_fast/sizes.vh; do
  log "  r$r ca/$f (round dir masked): $(diff <(m $A/r$r/ca/$f 2>/dev/null) <(m $B/r$r/ca/$f 2>/dev/null) > /dev/null && echo SAME || echo DIFFER)"; done
  log "  r$r status: py '$(cat $A/r$r/status.txt 2>/dev/null)' rwc '$(cat $B/r$r/status.txt 2>/dev/null)'; W rows in rwc's verdict / negative_sized: $(cat $B/r$r/ca/rule_*/negative_sized.tsv 2>/dev/null | grep -c '^W')"
done
for n in tm_m11 tm_rwc; do bash $D/repo/npnr/tools/prune_lane.sh $O/$n 2>&1 | while read -r l; do log "  $l"; done; done
log "#### lanes done"
