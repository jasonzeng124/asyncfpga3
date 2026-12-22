#!/bin/bash
# post.sh TASK -- after a pilot: rule F rows (fcheck.py, every route's rule_<band>/soak.sdf, tighten.py of $WD/wt =
# HEAD's), the tighten.log F summaries, the folink / rlink sizes of every route's final sizes, RUNS' text kept under
# $WD/pilots/tT/runs_text/, then RUNS removed and the worktrees pruned (one line).
T=$1; WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/fofall; RUNS=/tmp/bot/tmp/fofall/runs_t$T; O=$WD/pilots/t$T
[ -d "$RUNS" ] || exit 0
mkdir -p $O/runs_text
for d in $RUNS/ca/*/rule_*; do [ -f $d/soak.sdf ] || continue
  r=$(basename $(dirname $d))_$(basename $d)
  nice python3 $WD/keep/scripts/fcheck.py $WD/wt $d/soak.sdf > $O/runs_text/fcheck_$r.txt 2>&1
  { echo "== $r"; sed -n '/^F\. a fast-fall/,/fast-fall lines audited/p' $d/tighten.log; } >> $O/runs_text/tighten_F.txt
  for f in tighten.log report.txt verify.txt lines.tsv; do [ -f $d/$f ] && gzip -c $d/$f > $O/runs_text/${r}_$f.gz; done
  [ -f $d/skew.log ] && gzip -c $d/skew.log > $O/runs_text/${r}_skew.log.gz
done
for a in $RUNS/auto/*; do n=$(basename $a); for f in sizes_final.vh sizer_0.txt; do [ -f $a/$f ] && cp $a/$f $O/runs_text/${n}_$f; done; done
for v in $RUNS/hw/*/*_kernel_bench.v; do [ -f "$v" ] && echo "$(basename $(dirname $v)) folinks $(grep -c 'bd_link #(.*) ulink_.*_folink (' $v) RFAST-folinks $(grep 'bd_link #(.*) ulink_.*_folink (' $v | grep -c 'RFAST(1)') RFAST/FASTFALL-all $(grep -c 'RFAST(1)\|FASTFALL(1)' $v)"; done > $O/runs_text/netlists.txt
for v in $RUNS/hw/*/*_kernel_bench.v; do [ -f "$v" ] && { echo "== $(basename $(dirname $v))"; grep 'bd_link #(.*) ulink_.*_folink (' $v; }; done > $O/runs_text/netlists_folinks.txt
du -sh $RUNS > $O/runs_text/runs_size.txt 2>&1
rm -rf "$RUNS" /tmp/bot/tmp/fofall/tmp_t$T; git -C /tmp/bot/repo worktree prune
echo "post t$T done $(date -u +%FT%TZ)" >> $O/pilot.txt
