#!/bin/bash
# make_keep.sh -- refresh $WD/keep from the worktree (whole files + patch against HEAD) and the check outputs
set -eu
S=$SHARED/helpers/gen_cover; K=$S/keep; W=$S/wt; G=research/data/speed/gen
mkdir -p $K/gen/stage4 $K/checks $K/scripts
for f in README.md bench_dyn.c ext.py gen_sim.py rt.c; do cp $W/$G/$f $K/gen/$f; done
cp $K/stage4/ord_toy.v $K/stage4/ord_toy.out $K/gen/stage4/
cp $K/census.tsv $K/gen/census.tsv
# the patch: tracked changes + the new files, against the worktree's HEAD (= repo HEAD's research/data/speed/gen)
( cd $W && git diff HEAD -- $G
  for f in stage4/ord_toy.v stage4/ord_toy.out census.tsv; do diff -u /dev/null $K/gen/$f | sed "1s|.*|--- /dev/null|; 2s|.*|+++ b/$G/$f|" || true; done ) > $K/gen_cover.patch
# scripts used for the checks (not for the repo)
cp $S/scripts/{census.py,dspcfg.py,emit_all.sh,synth_k.sh,synth_dyn.sh,inv.py,gen_dyn.sh,run_dyn.sh,run_vvp.sh,trace_dyn.sh,reg5.sh,make_keep.sh,tx.py} $K/scripts/ 2>/dev/null || true
[ -f $K/zz_dump2.v ] && mv $K/zz_dump2.v $K/scripts/zz_dump2.v || true
# check outputs (small text only)
c=$K/checks
cp $S/combo/verdicts.txt $c/combo_with_gen_prim.txt
cp $S/reg5/verdicts.txt $c/regression_stage1to3.txt 2>/dev/null || true
cp $S/trace_fill/w_all/cmp_faithful_parity.txt $c/trace_fill_s1_whole_run.txt
cp $S/trace_lp/w_all.out $c/trace_loop_path_s1_whole_run.txt; cp $S/trace_bs/w_all.out $c/trace_binary_search_s1_p6350_whole_run.txt; for k in binary_search if_loop_1 if_loop_2; do cp $S/gen_more/$k/sweep.txt $c/sweep_${k}_s1_generator.txt; done
cp $S/gen_lp/verdicts_parity.txt $c/loop_path_s1.txt
for d in ref_fill/vvp ref_lp/vvp neg_fill/vvp neg2_fill/vvp neg3_fill/vvp neg4_fill/vvp gen_more/binary_search/vvp gen_more/if_loop_1/vvp gen_more/if_loop_2/vvp; do n=$(echo $d | tr / _); mkdir -p $c/vvp_logs/$n; cp $S/$d/*.log $S/$d/*.judge $S/$d/*.time $c/vvp_logs/$n/ 2>/dev/null || true; done
md5sum $W/$G/{README.md,bench_dyn.c,ext.py,gen_sim.py,rt.c} | sed "s|$W/||" > $K/new_md5.txt
