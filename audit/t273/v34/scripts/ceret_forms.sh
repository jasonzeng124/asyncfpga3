#!/usr/bin/env bash
# ceret_forms.sh ROUTE:SPEC... -- post's ceret_gate.py on each route's judged json + xray SDF, band form (as v34's
# rejudge_rule.sh:86 / auto_size.sh:258 run it: no --signoff, CERET_SIGNOFF unset) vs corner form (--signoff, A113 Q-S4)
V=/tmp/bot/t273/v34; cd $V/tmp
for x in "$@"; do
  rt=${x%%:*}; sp=${x#*:}; D=$(sed -n 's/^K=//p' $V/post/$sp)_bench_gen
  for m in band signoff; do a=; [ $m = signoff ] && a=--signoff
    l=$(env -u CERET_SIGNOFF python3 $V/post/research/tools/ceret_gate.py $V/routes/$rt/hw/${D}_routed.json $V/routes/$rt/r/xray.sdf $a 2>&1 | grep '^CERET_GATE' | tail -1)
    echo "$rt $m: $(echo "$l" | sed -E 's/ cell=[^ ]+//' | cut -c1-230)"
  done
done
