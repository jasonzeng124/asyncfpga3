#!/usr/bin/env bash
# trim_ref.sh -- for every reference round whose check-1 rows are written ("ID done" in runs/m14/chk1.log), delete its
# corner SDFs (rule_<c>/signoff_min.sdf, signoff_max.sdf, soak.sdf: write_corner's outputs, rebuildable from
# route/pnr/soak_xray.sdf), as rw's references were kept.  Run by hand while check 1 runs (runs/m14 is capped at ~2 GB).
O=$HOME/dev2/proj/afpga-npnr/runs/m14
for id in $(grep -o '  [a-z0-9]*_r[0-9]* done in' $O/chk1.log | awk '{print $1}'); do
  rm -f $O/ref/$id/rule_slow/signoff_min.sdf $O/ref/$id/rule_slow/signoff_max.sdf $O/ref/$id/rule_slow/soak.sdf \
        $O/ref/$id/rule_fast/signoff_min.sdf $O/ref/$id/rule_fast/signoff_max.sdf $O/ref/$id/rule_fast/soak.sdf
done
du -sh $O/ref | cut -f1
