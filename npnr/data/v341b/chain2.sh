#!/usr/bin/env bash
# chain2.sh -- after 0951e291 (the sign-off's corner label): check 3's ack_cut decisions (ackdec.sh), then the in-process
# lane again with the rebuilt tc/v341bc (tm_cxx2), compared with tm_py's kept sizer tree (cmp_round.py; ca/rule/sizes.vh
# whole file with the round dir masked) and tm_cxx's outputs.md5, then pruned.  Log runs/v341b/chain2.log.
set -u
D=$HOME/dev2/proj/afpga-npnr; V=$D/runs/v341b; S=$D/scratch/v341b; R=$V/res; cd $D
bash $S/ackdec.sh > $V/x3/ackdec.out 2>&1; echo "== ackdec done $(date -u +%T)"
bash $S/lane_v341b.sh $R/research/data/suite/board/tree/test_memory_10_s2.spec tm_cxx2 tc/v341bc $R NEXTPNR_SIZER_INPROC=1
echo "== tm_cxx2 done $(date -u +%T): $(grep 'lane rc=' $V/tm_cxx2/info.txt)"
A=$V/tm_py/lane/sizer/bq_test_memory_10_2; B=$V/tm_cxx2/lane/sizer/bq_test_memory_10_2
. ~/.venvs/afpga/bin/activate
python3 scratch/m5b/cmp_round.py $A $B > $V/cmp_round_tm2.txt 2>&1; echo "cmp_round rc=$?"
for r in r1 r2 r3 r4; do for f in rule/sizes.vh rule_slow/sizes.vh rule_fast/sizes.vh; do
  m() { sed -E 's#corner_audit.py [^:]*:#corner_audit.py <RD>:#' "$1"; }
  printf "%s/ca/%s whole file (round dir masked): %s\n" $r $f "$(diff <(m $A/$r/ca/$f) <(m $B/$r/ca/$f) > /dev/null && echo SAME || echo DIFFER)"
done; done
bash $S/md5norm.sh $V/tm_cxx2
grep -h "in-process round\|in-process rounds:" $V/tm_cxx2/pnr.log | cut -c1-140
repo/npnr/tools/prune_lane.sh $V/tm_cxx2
join -1 2 -2 2 <(awk '{print $1, $3}' $V/tm_cxx/outputs.md5 | sort -k2) <(awk '{print $1, $3}' $V/tm_cxx2/outputs.md5 | sort -k2) \
  | awk '{print ($2==$3?"SAME":"DIFF"), $1}' > $V/tm_cxx2_vs_tm_cxx.txt
echo "tm_cxx2 vs tm_cxx outputs.md5: $(grep -c ^SAME $V/tm_cxx2_vs_tm_cxx.txt) same, $(grep -c ^DIFF $V/tm_cxx2_vs_tm_cxx.txt) differ: $(grep ^DIFF $V/tm_cxx2_vs_tm_cxx.txt | sed 's#.*bq_test_memory_10_2/##' | tr '\n' ' ')"
join -1 2 -2 2 <(awk '{print $1, $3}' $V/tm_py/outputs.md5 | sort -k2) <(awk '{print $1, $3}' $V/tm_cxx2/outputs.md5 | sort -k2) \
  | awk '{print ($2==$3?"SAME":"DIFF"), $1}' > $V/tm_cxx2_vs_tm_py.txt
echo "tm_cxx2 vs tm_py outputs.md5: $(grep -c ^SAME $V/tm_cxx2_vs_tm_py.txt) same, $(grep -c ^DIFF $V/tm_cxx2_vs_tm_py.txt) differ: $(grep ^DIFF $V/tm_cxx2_vs_tm_py.txt | sed 's#.*bq_test_memory_10_2/##' | tr '\n' ' ')"
du -sh $V; echo "== chain2 end $(date -u +%T)"
