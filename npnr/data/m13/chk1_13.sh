#!/usr/bin/env bash
# chk1_13.sh ID... -- m13 check 1 (rw's check 2 on npnr-m13): for each reference round of rw (runs/rw/ref/ID, research's
# Python at runs/rw/res = 203da2033c2 + v34.1c parts): cmp13.sh (rulec_size --signoff compat, both corners, every audit
# run's rows against the Python's dumps, family W checked with --how; verdict, sizes, negative_sized, merge, dip gate) and
# round13.sh (rulec_round_compat, the whole round at the patched tree, hash check on), each output against rw's own
# (runs/rw/cmp_ID.txt / round_ID.txt; times and the runs/<run>/ path masked, W lines kept).  Then the flow round (a1F) on
# tm_r1 / cl_r1 against rw's round_IDF.txt.  Log runs/m13/chk1.log.  CPUs 6-7, nice 10.
set -u
N=$HOME/dev2/proj/afpga-npnr; O=$N/runs/m13; S=$N/scratch/m13; RW=$N/runs/rw
. ~/.venvs/afpga/bin/activate
export PYTHONDONTWRITEBYTECODE=1
log() { echo "$(date -u +%T) $*" >> $O/chk1.log; }
mask() { sed -E -e 's/rc=([0-9]+) [0-9.]+ s wall [0-9.]+ user [0-9.]+ sys [0-9]+ KB/rc=\1 <time>/' -e 's/[0-9.]+ s wall +[0-9.]+ s cpu/<t>/' \
  -e 's/[0-9.]+ s (wall|cpu)//g' -e 's/rc=([0-9]+) [0-9.]+ s:/rc=\1 <t>:/' -e 's#runs/(rw|m13)/#runs/X/#g' -e 's/stage ([a-z]+) +[0-9.]+ s/stage \1 <t>/' "$1"; }
for id in "$@"; do
  [ -s $RW/ref/$id/status.txt ] || { log "$id: no reference status"; continue; }
  bash $S/cmp13.sh $id "slow fast" a1 > $O/cmp_$id.txt 2>&1
  bash $S/round13.sh $id a1 > $O/round_$id.txt 2>&1
  c=$(diff <(mask $RW/cmp_$id.txt) <(mask $O/cmp_$id.txt) > $O/cmp_$id.vsrw 2>&1 && echo SAME || echo "DIFFER ($(grep -c '^[<>]' $O/cmp_$id.vsrw) lines)")
  r=$(diff <(mask $RW/round_$id.txt | grep -v 'stage ') <(mask $O/round_$id.txt | grep -v 'stage ') > $O/round_$id.vsrw 2>&1 && echo SAME || echo "DIFFER ($(grep -c '^[<>]' $O/round_$id.vsrw) lines)")
  log "$id: ref $(cat $RW/ref/$id/status.txt); cmp $(grep -c DIFFER $O/cmp_$id.txt) DIFFER / $(grep -c 'RESULT SAME' $O/cmp_$id.txt) RESULT SAME, W rows $(grep '^W ' $O/cmp_$id.txt | awk '{s=s" "$4"/"$7} END{print s}'); round: $(grep 'status.txt' $O/round_$id.txt | sed 's/^ *//'); vs rw's files (W lines kept): cmp $c, round $r"
  find $O/cx/$id $O/rnd -name 'signoff_m*.sdf' -delete 2>/dev/null
done
for id in tm_r1 cl_r1; do
  case " $* " in *" $id "*) ;; *) continue;; esac
  bash $S/round13.sh $id a1F > $O/round_${id}F.txt 2>&1
  r=$(diff <(mask $RW/round_${id}F.txt | grep -v 'stage ') <(mask $O/round_${id}F.txt | grep -v 'stage ') > /dev/null && echo SAME || echo DIFFER)
  log "$id flow: $(head -1 $O/round_${id}F.txt | cut -c1-160); $(grep 'status.txt' $O/round_${id}F.txt | sed 's/^ *//'); vs rw's round_${id}F.txt: $r"
  for c in slow fast; do cmp -s $O/rnd/${id}_a1/r${id#*_r}/ca/rule_$c/verdict.tsv $O/rnd/${id}_a1F/r${id#*_r}/ca/rule_$c/verdict.tsv && log "  $c verdict.tsv flow = compat" || log "  $c verdict.tsv flow DIFFERS from compat"; done
  grep -h -E 'residue' $O/rnd/${id}_a1F/round.txt $O/rnd/${id}_a1F/r*/ca/rule_*/report.txt 2>/dev/null | cut -c1-300 | sort | uniq -c | while read -r l; do log "  residue: $l"; done
  find $O/rnd -name 'signoff_m*.sdf' -delete 2>/dev/null
done
log "#### chk1 done"; touch $O/chk1.done
