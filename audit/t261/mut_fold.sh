#!/bin/bash
# mut_fold.sh RESEARCH_WORKTREE -- audit T261: mutate fold_stride.py in a scratch copy of research/tools/eventgraph
# and run research's test_fold_stride.py against each mutant (fixtures from the worktree). CAUGHT = the test fails.
W=$1; B=/tmp/bot/mutfold; rm -rf $B; mkdir -p $B
run() {  # name, python expression replacing a line (sed script)
  local name=$1 sc=$2 D=$B/$1
  mkdir -p $D/research/tools && cp -r $W/research/tools/eventgraph $D/research/tools/ && mkdir -p $D/research/data/eventgraph/graphs
  ln -s $W/research/data/eventgraph/graphs/fold_memsum_1 $D/research/data/eventgraph/graphs/; ln -s $W/research/data/eventgraph/graphs/fold_fir_1 $D/research/data/eventgraph/graphs/
  sed -i "$sc" $D/research/tools/eventgraph/fold_stride.py
  if cmp -s $D/research/tools/eventgraph/fold_stride.py $W/research/tools/eventgraph/fold_stride.py && [ "$name" != M0_none ]; then echo "$name	NOT-APPLIED"; return; fi
  (cd $D && timeout 900 python3 research/tools/eventgraph/test_fold_stride.py > $D/test.log 2>&1); rc=$?
  echo "$name	$([ $rc = 0 ] && echo SURVIVED || echo CAUGHT)	rc=$rc	$(tail -1 $D/test.log)"
}
run M0_none 's/^$//'
run M1_min_weight 's/int(a\["w_ps"\]) > int(best\[key\]\["w_ps"\])/int(a["w_ps"]) < int(best[key]["w_ps"])/'
run M2_k_sign 's/op = S \* int(a\["offset"\]) + k\[v\] - k\[u\]/op = S * int(a["offset"]) + k[u] - k[v]/'
run M3_no_k 's/op = S \* int(a\["offset"\]) + k\[v\] - k\[u\]/op = S * int(a["offset"])/'
run M4_no_S 's/op = S \* int(a\["offset"\]) + k\[v\] - k\[u\]/op = int(a["offset"]) + k[v] - k[u]/'
run M5_no_slots 's/r = len(v) \/\/ S$/r = 1/'
run M6_rank_reversed 's/v.sort(key=lambda n: int(n\["phase_ps"\]))/v.sort(key=lambda n: -int(n["phase_ps"]))/'
run M7_phase_unshifted 's/r\["phase_ps"\] = str(int(r\["phase_ps"\]) - k\[int(rep\[fk\]\["id"\])\] \* P)/r["phase_ps"] = str(int(r["phase_ps"]))/'
run M8_drop_o2 's/if op < 0:/if op < 0 or op > 1:/'
run M9_short_k0 's/k\[i\] = min(max(c + \[0\]), S - 1)/k[i] = 0/'
run M10_rep_maxk 's/if fk not in rep or k\[int(n\["id"\])\] < k\[int(rep\[fk\]\["id"\])\]:/if fk not in rep or k[int(n["id"])] > k[int(rep[fk]["id"])]:/'
run M11_slot_names_off 's/r\["name"\] += "#%d" % fk\[2\]/pass/'
run M12_P_wrong 's/P, S = int(m.group(1)), int(m.group(2))/P, S = int(m.group(1)) + 500, int(m.group(2))/'
