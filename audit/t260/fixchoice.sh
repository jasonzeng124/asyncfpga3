#!/bin/bash
# the flow's search (--all-sites) on each v27 graph, HEAD's whatif vs the lookup fixed: the chosen edits
for i in 1 2 3 4 5; do W=/tmp/bot/w27x$i; g=$(ls -d $W/research/data/eventgraph/graphs/su_*_0 | head -1); A=$(ls -d /tmp/bot/runs27x$i/auto/su_* | head -1); S=$A/sizes_0.vh
  for code in /tmp/bot/rs27 /tmp/bot/a27/egfix; do
    c=$(cd $code/research/tools/eventgraph && python3 search.py $g $S --all-sites --buildable-only --wire 1000 2>&1 | grep -E '^chosen')
    echo "$(basename $g) $( [ $code = /tmp/bot/rs27 ] && echo HEAD || echo FIXED ): $c"
  done
done
for g in /tmp/bot/a27/graphs/su_collatz_2_0_27a:/tmp/bot/a27/graphs/sizes27a.vh /tmp/bot/a27/graphs/su_horner_2_0_27c:/tmp/bot/a27/graphs/sizes_h27c.vh; do
  for code in /tmp/bot/rs27 /tmp/bot/a27/egfix; do
    c=$(cd $code/research/tools/eventgraph && python3 search.py ${g%%:*} ${g##*:} --all-sites --buildable-only --wire 1000 2>&1 | grep -E '^chosen')
    echo "$(basename ${g%%:*}) $( [ $code = /tmp/bot/rs27 ] && echo HEAD || echo FIXED ): $c"
  done
done
