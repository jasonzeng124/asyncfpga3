#!/bin/bash
# sample_audit.sh K TASK -- HEAD vs patched corner_audit (both bands, --no-size) on the rebuilt shipped route bq_K_1
K=$1 T=$2; B=/tmp/bot/tmp/ixrow_bq; D=${K}_bench_gen; RD=/tmp/bot/tmp/ixrow_tmp/route_$K; O=/tmp/bot/tmp/ixrow_tmp/ca_$K
mkdir -p $RD/seed1/pnr; cd $RD/seed1/pnr || exit 1
ln -sf $B/hw/bq_${K}_1/${D}_routed.untrimmed.json soak_routed.json; ln -sf $B/r/bq_${K}_1/xray.sdf soak_xray.sdf
git -C /tmp/bot/tmp/wt_ixrow show origin/claude/cluster:results/fofall_a1/$T/auto/su/sizes_1.vh > sizes.vh || exit 1
echo "start $K $(date -u +%FT%TZ) sdf $(md5sum < $B/hw/bq_${K}_1/$D.sdf | cut -c1-8)"
for b in 0.31 0.20; do
  bash /tmp/bot/tmp/ixrow_tools/run_ca.sh /tmp/bot/tmp/wt_ixrun $RD $b $O/head_$b --no-size &
  bash /tmp/bot/tmp/ixrow_tools/run_ca.sh /tmp/bot/tmp/wt_ixrow $RD $b $O/pat_$b --no-size &
  wait
done
for b in 0.20 0.31; do
  echo "== $K $b HEAD: $(grep -h verdict: $O/head_$b.txt | sed 's/^ *//' | cut -c1-110)"
  echo "== $K $b PATCHED: $(grep -h verdict: $O/pat_$b.txt | sed 's/^ *//' | cut -c1-110)"
  python3 /tmp/bot/tmp/ixrow_tools/ixcmp.py $O/head_$b/verdict.tsv $O/pat_$b/verdict.tsv | grep -E "GATE|-> -|lower|NON-IX"
done
echo "done $K $(date -u +%FT%TZ)"
