#!/usr/bin/env bash
# compare each dm_py round, as soon as its step is done, with rulec_size --signoff compat (cmpdack c0: verdict, signoff,
# sizes, negative_sized, ACKCUT lines against the step's files); summary in runs/dack/cx_dm.txt; exits after the lane
D=$HOME/dev2/proj/afpga-npnr; cd $D || exit 1; Z=runs/dack/dm_py/lane/sizer/bq_divmods_1; OUT=runs/dack/cx_dm.txt; done_r=" "
while :; do
  fin=0; grep -q "dm_after done" runs/dack/dm_py.out 2>/dev/null && fin=1
  for s in $Z/r*/status.txt; do [ -s "$s" ] || continue; r=$(basename $(dirname $s)); case "$done_r" in *" $r "*) continue;; esac
    until [ -s runs/dack/xray/dm_$r.sdf ] || [ -s $Z/$r/xray.sdf ]; do sleep 5; done; sleep 20
    for c in slow fast; do scratch/dack/cmpdack.sh dm_$r $c c0 > runs/dack/cx/dm_${r}_$c.c0.txt 2>&1
      echo "dm_$r $c: $(grep -E '^(verdict|signoff|sizes|negative|ACKCUT)' runs/dack/cx/dm_${r}_$c.c0.txt | sed -E 's/ \(but.*//' | tr '\n' ';')" >> $OUT
      rm -rf runs/dack/cx/dm_$r/c0_$c/signoff_m*.sdf; done
    done_r="$done_r$r "; done
  [ $fin = 1 ] && break; sleep 30
done
echo "dm_cmp done $(date -u +%H:%M)" >> $OUT
