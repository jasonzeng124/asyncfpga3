#!/usr/bin/env bash
# rp_rows.sh ID... -- lfsr helper: the row-level check of a replayed round (rp.sh): every audit run of the standalone C++
# sign-off (rulec_size --signoff --so-dump: cx_a = compat semantics, cx_F = flow) against the Python's dumped runs
# (ref/dump_C, so_dump.py), scratch/m5c2/cmp_runs.py with --how (the how text compared and failing), and the A'j dip records
# (scratch/m5c2/cmp_jd.py), as scratch/m11/cmp341.sh.
N=$HOME/dev2/proj/afpga-npnr
for id in "$@"; do O=$N/runs/lfsr/rp/$id
  for tag in a F; do for c in slow fast; do
    echo "== $id $c cx_$tag"
    [ -d $O/ref/rule_$c/jd ] && [ -d $O/cx_${tag}_$c/jd ] && python3 $N/scratch/m5c2/cmp_jd.py $O/ref/rule_$c/jd $O/cx_${tag}_$c/jd $c
    python3 $N/scratch/m5c2/cmp_runs.py $O/ref/dump_$c $O/cx_${tag}_$c/dump --how > $O/cx_${tag}_$c.cmp 2>&1
    grep -E "^[A-Za-z']{1,5} |differing \(b\)|^by run|^runs|RESULT|^  " $O/cx_${tag}_$c.cmp | head -40
  done; done
done
