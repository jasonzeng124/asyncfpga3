#!/usr/bin/env bash
# after.sh -- after lanes_m12.sh: (1) the pruned tm lane's outputs.md5 against tm_cxx2's (route files and every round's
# arcs.tsv; routed JSONs by their creator-masked md5 taken before pruning, in lanes.log); (2) the flow round (rulec_round,
# a1F) on the other 10 reference rounds at c2d4f478bc3: status = the compat round's, the residue decisions counted.
# CPUs 4-5, nice 10.  Log runs/m12/after.log.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m12; V=$D/runs/v341b; S=$D/scratch/m12
while [ ! -e $O/lanes.done ]; do sleep 20; done
log() { echo "$(date -u +%T) $*" >> $O/after.log; }
join -1 2 -2 2 <(awk '{print $1, $3}' $V/tm_cxx2/outputs.md5 | sort -k2) <(awk '{print $1, $3}' $O/tm_m12c/outputs.md5 | sort -k2) \
  | awk '{print ($2==$3?"SAME":"DIFF"), $1}' > $O/tm_vs_cxx2_md5.txt
join -1 2 -2 2 <(awk '{print $1, $3}' $D/runs/m11/tm_m11c/outputs.md5 | sort -k2) <(awk '{print $1, $3}' $O/tm_m12c/outputs.md5 | sort -k2) \
  | awk '{print ($2==$3?"SAME":"DIFF"), $1}' > $O/tm_vs_m11_md5.txt
log "tm_m12c vs m11's tm_m11c outputs.md5: $(grep -c ^SAME $O/tm_vs_m11_md5.txt) same, $(grep -c ^DIFF $O/tm_vs_m11_md5.txt) differ: $(grep ^DIFF $O/tm_vs_m11_md5.txt | sed 's#.*bq_test_memory_10_2/##' | tr '\n' ' ')"
log "tm_m12c vs tm_cxx2 outputs.md5: $(grep -c ^SAME $O/tm_vs_cxx2_md5.txt) same, $(grep -c ^DIFF $O/tm_vs_cxx2_md5.txt) differ: $(grep ^DIFF $O/tm_vs_cxx2_md5.txt | sed 's#.*bq_test_memory_10_2/##' | tr '\n' ' ')"
for id in tm_r2 tm_r3 tm_r4 pr_r1 pr_r2 pr_r3 pr_r4 pr_r5 pr_r6 cl_r4; do
  bash $S/round341.sh $id a1F > $O/round_${id}F.txt 2>&1
  n=$(grep -h 'residue (full precision), the rule' $O/rnd/${id}_a1F/r*/ca/rule_*/report.txt 2>/dev/null | grep -oE '[0-9]+ decision' | awk '{s+=$1} END{print s+0}')
  st=$(cat $O/rnd/${id}_a1F/r*/status.txt 2>/dev/null); sc=$(cat $O/rnd/${id}_a1/r*/status.txt 2>/dev/null)
  v=$(for c in slow fast; do cmp -s $O/rnd/${id}_a1/r*/ca/rule_$c/verdict.tsv $O/rnd/${id}_a1F/r*/ca/rule_$c/verdict.tsv && echo -n "$c verdict = compat; " || echo -n "$c verdict DIFFERS; "; done)
  ns=$(cmp -s $O/rnd/${id}_a1/r*/ca/rule/negative_sized.tsv $O/rnd/${id}_a1F/r*/ca/rule/negative_sized.tsv && echo "negative_sized = compat" || echo "negative_sized DIFFERS")
  log "$id flow: rc line: $(head -1 $O/round_${id}F.txt | cut -c1-60); status '$st' (compat '$sc'); $v$ns; rule-own residue decisions (both corners) $n"
  grep -h -A8 'residue (full precision), the rule' $O/rnd/${id}_a1F/r*/ca/rule_*/report.txt 2>/dev/null | grep -v 'residue (full' | grep -E '^\s+\S' | cut -c1-220 | while read -r l; do log "    $l"; done
  find $O/rnd -name 'signoff_m*.sdf' -delete 2>/dev/null
done
log "after done"; touch $O/after.done
