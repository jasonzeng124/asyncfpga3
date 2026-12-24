#!/usr/bin/env bash
# dack12.sh [IDS] -- dack's standalone checks on m12 (scratch/dack/README.md checks 1 and 3): for each round ID (default
# du_r1-3: divmodu s1, runs/dack/du_py KEEP, where ack_cut decides; then dv_r1-3: test_divui, the fixture), the xray SDF
# remade (xray12.sh), npnr-m12's rulec_size --signoff compat both corners against the step (cmpdack12.sh) and the
# in-process compat round (rounddack12.sh), each output also against dack's own (runs/dack/cx_final_ID.txt /
# rnd_final_ID.txt, timings and paths masked); then pa_route.sh (the parallel-arc control on du_r2).  Log runs/m12/dack12.log.
set -u
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m12; O=$D/runs/m12; K=$D/runs/dack
log() { echo "$(date -u +%T) $*" >> $O/dack12.log; }
mask() { sed -E -e 's/rc=([0-9]+) [0-9.]+ s wall [0-9.]+ user [0-9.]+ sys [0-9]+ KB/rc=\1 <time>/' -e 's/[0-9.]+ s wall +[0-9.]+ s cpu/<t>/' \
  -e 's#runs/m12/#runs/dack/#g' -e 's#npnr-m12#npnr-dack#g' -e 's/stage ([a-z]+) +[0-9.]+ s/stage \1 <t>/' "$1"; }
. ~/.venvs/afpga/bin/activate; export PYTHONDONTWRITEBYTECODE=1
IDS=${*:-du_r1 du_r2 du_r3 dv_r1 dv_r2 dv_r3}
for id in $IDS; do
  log "$id xray: $(bash $S/xray12.sh $id 2>&1 | tail -1)"
  bash $S/cmpdack12.sh $id "slow fast" f > $O/cx_$id.txt 2>&1
  log "$id cmp: $(grep -c 'SAME' $O/cx_$id.txt) SAME / $(grep -c 'DIFFER' $O/cx_$id.txt) DIFFER lines; $(grep -h '^ACKCUT lines' $O/cx_$id.txt | tr '\n' ' ')"
  [ -f $K/cx_final_$id.txt ] && { n=$(diff <(mask $K/cx_final_$id.txt) <(mask $O/cx_$id.txt) | grep -c '^[<>]'); log "  vs dack's cx_final_$id.txt: $([ $n = 0 ] && echo SAME || echo "DIFFER ($n lines)")"; }
  bash $S/rounddack12.sh $id f > $O/rnd_$id.txt 2>&1
  log "$id round: $(grep -c 'SAME' $O/rnd_$id.txt) SAME / $(grep -c 'DIFFER' $O/rnd_$id.txt) DIFFER lines; $(grep -h 'status' $O/rnd_$id.txt | head -2 | sed 's/^ *//' | tr '\n' ' ')"
  [ -f $K/rnd_final_$id.txt ] && { n=$(diff <(mask $K/rnd_final_$id.txt) <(mask $O/rnd_$id.txt) | grep -c '^[<>]'); log "  vs dack's rnd_final_$id.txt: $([ $n = 0 ] && echo SAME || echo "DIFFER ($n lines)")"; }
  find $O/rnd $O/cx -name '*.sdf' -delete 2>/dev/null
  [ "$id" = du_r2 ] && { bash $S/pa_route.sh > $O/pa_route.txt 2>&1; while read -r l; do log "  pa_route: $l"; done < $O/pa_route.txt; }
done
log "dack12 done"; touch $O/dack12.done
