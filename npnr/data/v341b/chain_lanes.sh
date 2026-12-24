#!/usr/bin/env bash
# chain_lanes.sh -- check 6 then check 3, one lane at a time (runs/v341b under ~2.5 GB):
#   wait for tm_py (tc/m9, the Python step: its in-process round refused by hash), record its routes (md5norm.sh), prune it;
#   tm_cxx: test_memory_10 s2 with tc/v341bc in-process (NEXTPNR_SIZER_INPROC=1); cmp_round.py against tm_py's rounds,
#   md5norm, prune;
#   divui: test_divui s1 (v20 spec, the smallest divack4 kernel) with tc/v341b (flow) in-process: every round with a
#   <unit>.uhold$LUT5 cell must be refused (ack cut not ported) and fall back to research's Python step; kept (KEEP) as the
#   ack-cut fixture, its lane checkout removed with git worktree remove --force.
set -u
D=$HOME/dev2/proj/afpga-npnr; V=$D/runs/v341b; S=$D/scratch/v341b; R=$V/res; cd $D
while ! grep -q "lane rc=" $V/tm_py/info.txt 2>/dev/null; do sleep 30; done
echo "== tm_py done $(date -u +%T): $(grep 'lane rc=' $V/tm_py/info.txt)"
bash $S/md5norm.sh $V/tm_py; repo/npnr/tools/prune_lane.sh $V/tm_py
bash $S/lane_v341b.sh $R/research/data/suite/board/tree/test_memory_10_s2.spec tm_cxx tc/v341bc $R NEXTPNR_SIZER_INPROC=1
echo "== tm_cxx done $(date -u +%T): $(grep 'lane rc=' $V/tm_cxx/info.txt)"
python3 scratch/m5b/cmp_round.py $V/tm_py/lane/sizer/bq_test_memory_10_2 $V/tm_cxx/lane/sizer/bq_test_memory_10_2 > $V/cmp_round_tm.txt 2>&1
echo "cmp_round rc=$? (tm_py's routed.json / arcs.tsv are pruned: compared by outputs_norm.md5 below)"
bash $S/md5norm.sh $V/tm_cxx
diff <(sed 's/^\([0-9a-f]*\)  .*bq_test_memory_10_2\//\1  /' $V/tm_py/outputs_norm.md5) <(sed 's/^\([0-9a-f]*\)  .*bq_test_memory_10_2\//\1  /' $V/tm_cxx/outputs_norm.md5) > $V/md5norm_tm.diff \
  && echo "outputs_norm.md5 SAME ($(wc -l < $V/tm_cxx/outputs_norm.md5) files)" || echo "outputs_norm.md5 DIFFER ($(grep -c '^<' $V/md5norm_tm.diff) lines)"
repo/npnr/tools/prune_lane.sh $V/tm_cxx
bash $S/lane_v341b.sh $R/research/data/suite/board/v20/test_divui_s1.spec divui tc/v341b $R NEXTPNR_SIZER_INPROC=1
echo "== divui done $(date -u +%T): $(grep 'lane rc=' $V/divui/info.txt)"
touch $V/divui/KEEP
for W in $(find $V/divui -maxdepth 4 -path '*/wt/vb_*' -type d -prune); do
  C=$(git -C "$W" rev-parse --path-format=absolute --git-common-dir) && git -C "$(dirname "$C")" worktree remove --force "$W" && echo "removed checkout $W"
done
du -sh $V/divui; echo "== chain end $(date -u +%T)"
