#!/usr/bin/env bash
# rest.sh ID... -- as each reference finishes (ref341.sh's "ID done" line): check 1 (prime / tm only; xray_rc_cli), check 2
# (cmp341.sh both corners, round341.sh compat), then the reference's corner SDFs and arcs.tsv go (runs/v341b <= 2.5 GB).
set -u
N=$HOME/dev2/proj/afpga-npnr; V=$N/runs/v341b; S=$N/scratch/v341b
for id in "$@"; do
  while ! grep -q "^$id done" $V/ref.log; do sleep 30; done
  case $id in cl_*) ;; *) bash $S/chk1.sh $id | cut -c1-200 >> $V/chk1_c.txt ;; esac
  bash $S/cmp341.sh $id "slow fast" a1 > $V/cmp_$id.txt 2>&1
  bash $S/round341.sh $id a1 > $V/round_$id.txt 2>&1
  echo "== $id $(date -u +%T): cmp $(grep -c DIFFER $V/cmp_$id.txt) DIFFER / $(grep -c 'RESULT SAME' $V/cmp_$id.txt) RESULT SAME; round: $(grep -E 'DIFFER' $V/round_$id.txt | grep -vc 'netsplit\|signoff.txt') other DIFFER; $(grep 'status.txt' $V/round_$id.txt)"
  find $V/cx/$id $V/rnd -name 'signoff_m*.sdf' -delete 2>/dev/null
  [ -f $V/ref/$id/arcs.tsv ] && { echo "$id arcs.tsv $(md5sum < $V/ref/$id/arcs.tsv | cut -c1-32) (deleted after check 1)" >> $V/ref/$id/source.txt; rm -f $V/ref/$id/arcs.tsv; }
done
