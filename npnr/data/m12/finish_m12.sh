#!/usr/bin/env bash
# finish_m12.sh -- the end of the m12 run: stop anything of mine still running (the runner's process group, by session
# id of run2_m12.sh), prune every finished lane under runs/m12 (prune_lane.sh: outputs.md5 kept), keep d's results in
# runs/m12/d_keep, remove the two worktrees this run made (runs/m12/res, runs/holddyn/rtree) with git worktree remove
# --force, delete runs/holddyn (made by this run's staging) and the bulk (cx / rnd trees, xray SDFs, ut_in links), then
# print every log the README needs.  Run once, at the end.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m12
for p in $(pgrep -f -x 'bash .*scratch/m12/run2_m12.sh' 2>/dev/null); do s=$(ps -o sid= -p $p | tr -d ' '); [ -n "$s" ] && pkill -TERM -s $s; done
sleep 3
mkdir -p $O/d_keep; for v in fix off; do for f in result.txt hold_fix.txt info.txt; do cp $D/runs/holddyn/m12_m152_$v/$f $O/d_keep/${v}_$f 2>/dev/null; done; done
cp $D/runs/holddyn/manifest_local.txt $O/d_keep/ 2>/dev/null; sed -i "s#$HOME#~#g" $O/d_keep/* 2>/dev/null
for L in $O/*/; do L=${L%/}; [ -f $L/info.txt ] && grep -q 'lane rc=' $L/info.txt && [ ! -f $L/outputs.md5 ] && bash $D/repo/npnr/tools/prune_lane.sh $L; done
for L in $O/*/; do L=${L%/}; [ -f $L/info.txt ] && ! grep -q 'lane rc=' $L/info.txt && for W in $(find $L -maxdepth 4 -path '*/wt/vb_*' -type d -prune); do git -C $D/repo worktree remove --force $W && echo "removed unfinished lane worktree $W"; done; done
[ -d $O/res ] && git -C $D/repo worktree remove --force $O/res && echo "removed worktree runs/m12/res"
[ -d $D/runs/holddyn/rtree ] && git -C $D/repo worktree remove --force $D/runs/holddyn/rtree && echo "removed worktree runs/holddyn/rtree"
[ -d $D/runs/holddyn ] && rm -rf $D/runs/holddyn && echo "deleted runs/holddyn"
rm -rf $O/cx $O/rnd $O/xray $O/ut_in $O/pinband1a $O/negctl_cxx $O/negctl_script $O/review $O/srcchk $O/t2 $O/t2ix $O/pa_synth $O/pa $O/ab
echo "== storage: runs/m12 $(du -sh $O | cut -f1), runs/ $(du -sh $D/runs | cut -f1)"
for f in run.log lanes.log after.log tests.out tests_early.out prime12.txt; do echo "==== $f"; cut -c1-330 $O/$f 2>/dev/null; done
