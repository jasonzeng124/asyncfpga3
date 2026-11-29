#!/usr/bin/env bash
# T186 on the cluster, part 2: waits for the fastmin pair (queue.sh, killed after it started them), then the remaining
# uniform corners 2 at a time (advA_ns, advC_ns, worst); slowmax runs separately (HSUF=_sm) with the corner-question set.
cd $(dirname $0)
until grep -q '^fastmin:' v10_gls.log && grep -q '^fastmin:' v13local_gls.log; do sleep 60; done
for c in "advA_ns band 0.20 0.31 1.0 0" "advC_ns band 0.20 0.20 1.0 0" "worst band"; do
  ONE="$c" ./one.sh v10 & sleep 60; ONE="$c" ./one.sh v13local & wait
done
echo QDONE >> v10_gls.log; echo QDONE >> v13local_gls.log
