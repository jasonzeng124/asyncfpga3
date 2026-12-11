#!/bin/bash
# search_mut.sh RESEARCH_WORKTREE -- audit T261: fold each fixture with research's fold_stride.py and with the mutants
# of mut_fold.sh that research's test does not catch, run the worktree's search.py (the flow's args) on each, and print
# the base and chosen lines: a mutant the test misses that changes the search's choice is a test gap that matters.
W=$1; B=/tmp/bot/mutfold
for case in "fold_memsum_1 /tmp/bot/sizes/memsum1_sizes_0.vh" "fold_fir_1 /tmp/bot/sizes/fir1_sizes_0.vh"; do
  set -- $case; g=$1; sz=$2
  for m in M0_none M1_min_weight M7_phase_unshifted M8_drop_o2 M10_rep_maxk; do
    o=/tmp/bot/smut/${g}_$m; rm -rf $o; mkdir -p /tmp/bot/smut
    python3 $B/$m/research/tools/eventgraph/fold_stride.py $W/research/data/eventgraph/graphs/$g $o > /dev/null 2>&1
    python3 $W/research/tools/eventgraph/search.py $o $sz --all-sites --buildable-only --wire 1000 > $o.search.txt 2>&1
    echo "$g $m | $(grep -E '^(base|all sites|chosen|ENV)' $o.search.txt | tr '\n' ' ' | cut -c1-330)"
  done
done
