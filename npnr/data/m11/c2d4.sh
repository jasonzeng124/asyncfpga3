#!/usr/bin/env bash
# c2d4.sh -- m11's checks at research c2d4f478bc3 with npnr-m11's standalone drivers (runs/m11/npnr/xilinx/rulec),
# against v341b's (the same scripts, runs/v341b): check 1 (xray_rc_cli, tm r1-4 + prime r1-6), check 2 (cmp341.sh both
# corners + round341.sh compat, all 12 rounds), then the flow round (a1F) on tm_r1 and cl_r1; each output file compared
# with v341b's (timings masked) and every file of the trees (cmp_tree.py).  CPUs 6-7, nice 10.  Log runs/m11/c2d4.log.
set -u
N=$HOME/dev2/proj/afpga-npnr; O=$N/runs/m11; V=$N/runs/v341b; S=$N/scratch/m11
. ~/.venvs/afpga/bin/activate
export PYTHONDONTWRITEBYTECODE=1
log() { echo "$(date -u +%T) $*" >> $O/c2d4.log; }
mask() { sed -E -e 's/rc=([0-9]+) [0-9.]+ s wall [0-9.]+ user [0-9.]+ sys [0-9]+ KB/rc=\1 <time>/' -e 's/[0-9.]+ s wall +[0-9.]+ s cpu/<t>/' \
  -e 's/rc=([0-9]+) [0-9.]+ s:/rc=\1 <t>:/' -e 's#runs/m11/#runs/v341b/#g' "$1"; }
IDS1="tm_r1 tm_r2 tm_r3 tm_r4 pr_r1 pr_r2 pr_r3 pr_r4 pr_r5 pr_r6"; IDS2="$IDS1 cl_r1 cl_r4"
log "#### check 1 start"
: > $O/chk1.txt
bash $S/chk1.sh $IDS1 | cut -c1-200 >> $O/chk1.txt
cut -c1-200 $V/chk1_c.txt > $O/chk1_v341b_all.txt; cat $V/chk1_a.txt $V/chk1_b.txt 2>/dev/null | cut -c1-200 >> $O/chk1_v341b_all.txt
log "check 1: $(grep -c 'sdf SAME, arcs.tsv SAME' $O/chk1.txt) / $(wc -l < $O/chk1.txt) sdf+arcs SAME; $(grep -c 'stats SAME, summary line SAME' $O/chk1.txt) stats SAME"
for id in $IDS2; do
  bash $S/cmp341.sh $id "slow fast" a1 > $O/cmp_$id.txt 2>&1
  bash $S/round341.sh $id a1 > $O/round_$id.txt 2>&1
  c=$(diff <(mask $V/cmp_$id.txt) <(mask $O/cmp_$id.txt) > /dev/null && echo SAME || echo "DIFFER ($(diff <(mask $V/cmp_$id.txt) <(mask $O/cmp_$id.txt) | grep -c '^[<>]') lines)")
  r=$(diff <(mask $V/round_$id.txt) <(mask $O/round_$id.txt) > /dev/null && echo SAME || echo "DIFFER ($(diff <(mask $V/round_$id.txt) <(mask $O/round_$id.txt) | grep -c '^[<>]') lines)")
  log "$id: cmp $(grep -c DIFFER $O/cmp_$id.txt) DIFFER / $(grep -c 'RESULT SAME' $O/cmp_$id.txt) RESULT SAME, vs v341b's cmp file: $c; round: $(grep 'status.txt' $O/round_$id.txt | sed 's/^ *//'), vs v341b's round file: $r"
  find $O/cx/$id $O/rnd -name 'signoff_m*.sdf' -delete 2>/dev/null
done
log "#### trees"
python3 $S/cmp_tree.py $V/cx $O/cx > $O/tree_cx.txt 2>&1; python3 $S/cmp_tree.py $V/rnd $O/rnd > $O/tree_rnd.txt 2>&1
log "tree cx: $(awk '/common/{c+=$2; e+=$4; d+=$6} END{print c" common, "e" equal, "d" differ"}' $O/tree_cx.txt); rnd: $(awk '/common/{c+=$2; e+=$4; d+=$6} END{print c" common, "e" equal, "d" differ"}' $O/tree_rnd.txt)"
log "#### flow rounds"
for id in tm_r1 cl_r1; do
  bash $S/round341.sh $id a1F > $O/round_${id}F.txt 2>&1
  log "$id flow: $(head -1 $O/round_${id}F.txt | cut -c1-160); $(grep 'status.txt' $O/round_${id}F.txt | sed 's/^ *//')"
  grep -h -E 'residue' $O/rnd/${id}_a1F/round.txt $O/rnd/${id}_a1F/r*/ca/rule_*/report.txt 2>/dev/null | cut -c1-300 | sort | uniq -c | while read -r l; do log "  residue: $l"; done
  find $O/rnd -name 'signoff_m*.sdf' -delete 2>/dev/null
done
log "#### c2d4 done"
touch $O/c2d4.done
