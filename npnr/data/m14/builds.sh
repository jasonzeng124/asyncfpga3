#!/usr/bin/env bash
# builds.sh: the m14 drivers, then build/m14c, build/m14, build/m14t one after another (build_m14.sh: -j2, CPUs 4,5, nice 10), each timed.
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m14
for v in ${@:-drivers m14c m14 m14t}; do
  t0=$(date +%s); echo "$v start $(date -u +%T)"
  bash $D/scratch/m14/build_m14.sh $v > $O/build_$v.out 2>&1; echo "$v rc=$? $(( $(date +%s) - t0 )) s: $(tail -2 $O/build_$v.out | tr '\n' ' ')"
done
touch $O/builds.done
