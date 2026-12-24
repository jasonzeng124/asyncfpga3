#!/usr/bin/env bash
# chk2.sh ID... -- rw check 2: for each reference round (refrw.sh, runs/rw/ref/ID), once its status.txt exists: cmprw.sh
# (rulec_size --signoff, compat, both corners, every audit run's rows against the Python's dumps, family W checked with
# --how; verdict, sizes, negative_sized, merge, dip gate) and roundrw.sh (rulec_round_compat, the whole round at the
# patched tree, hash check on), and each file against m11's at c2d4f478bc3 (runs/m11/cmp_ID.txt / round_ID.txt) with
# timings masked.  Then the flow round (a1F) on tm_r1 / cl_r1.  Log runs/rw/chk2.log.  CPUs 6-7, nice 10.
set -u
N=$HOME/dev2/proj/afpga-npnr; O=$N/runs/rw; S=$N/scratch/rw
. ~/.venvs/afpga/bin/activate
export PYTHONDONTWRITEBYTECODE=1
log() { echo "$(date -u +%T) $*" >> $O/chk2.log; }
mask() { sed -E -e 's/rc=([0-9]+) [0-9.]+ s wall [0-9.]+ user [0-9.]+ sys [0-9]+ KB/rc=\1 <time>/' -e 's/[0-9.]+ s wall +[0-9.]+ s cpu/<t>/' \
  -e 's/[0-9.]+ s (wall|cpu)//g' -e 's/rc=([0-9]+) [0-9.]+ s:/rc=\1 <t>:/' -e 's#runs/(m11|rw)/#runs/X/#g' "$1"; }
for id in "$@"; do
  while [ ! -s $O/ref/$id/status.txt ]; do
    grep -q "^$id done" $O/ref.log 2>/dev/null && break
    sleep 30
  done
  [ -s $O/ref/$id/status.txt ] || { log "$id: no reference status ($(grep "^$id" $O/ref.log))"; continue; }
  bash $S/cmprw.sh $id "slow fast" a1 > $O/cmp_$id.txt 2>&1
  bash $S/roundrw.sh $id a1 > $O/round_$id.txt 2>&1
  c=$(diff <(mask $N/runs/m11/cmp_$id.txt | grep -v '^W \|RESULT\|rows .* / .*, differing') <(mask $O/cmp_$id.txt | grep -v '^W \|RESULT\|rows .* / .*, differing') > /dev/null && echo SAME || echo DIFFER)
  r=$(diff <(mask $N/runs/m11/round_$id.txt | grep -v 'rows .* / .*, differing\|stage ') <(mask $O/round_$id.txt | grep -v 'rows .* / .*, differing\|stage ') > /dev/null && echo SAME || echo DIFFER)
  log "$id: ref $(cat $O/ref/$id/status.txt) (v341b $(cat $N/runs/v341b/ref/$id/status.txt)); cmp $(grep -c DIFFER $O/cmp_$id.txt) DIFFER / $(grep -c 'RESULT SAME' $O/cmp_$id.txt) RESULT SAME, W rows $(grep '^W ' $O/cmp_$id.txt | awk '{s=s" "$4"/"$7} END{print s}'); round: $(grep 'status.txt' $O/round_$id.txt | sed 's/^ *//'); vs m11's files (W lines masked): cmp $c, round $r"
  find $O/cx/$id $O/rnd -name 'signoff_m*.sdf' -delete 2>/dev/null
done
for id in tm_r1 cl_r1; do
  case " $* " in *" $id "*) ;; *) continue;; esac
  bash $S/roundrw.sh $id a1F > $O/round_${id}F.txt 2>&1
  log "$id flow: $(head -1 $O/round_${id}F.txt | cut -c1-160); $(grep 'status.txt' $O/round_${id}F.txt | sed 's/^ *//')"
  for c in slow fast; do cmp -s $O/rnd/${id}_a1/r${id#*_r}/ca/rule_$c/verdict.tsv $O/rnd/${id}_a1F/r${id#*_r}/ca/rule_$c/verdict.tsv && log "  $c verdict.tsv flow = compat" || log "  $c verdict.tsv flow DIFFERS from compat"; done
  grep -h -E 'residue' $O/rnd/${id}_a1F/round.txt $O/rnd/${id}_a1F/r*/ca/rule_*/report.txt 2>/dev/null | cut -c1-300 | sort | uniq -c | while read -r l; do log "  residue: $l"; done
  find $O/rnd -name 'signoff_m*.sdf' -delete 2>/dev/null
done
log "#### chk2 done"
