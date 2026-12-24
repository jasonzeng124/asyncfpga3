#!/usr/bin/env bash
# builds.sh: the m13 drivers, then build/m13c, build/m13, build/m13t one after another (build_m13.sh: -j4, CPUs 4-7, nice 10), each timed.
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m13
for v in ${@:-drivers m13c m13 m13t}; do
  t0=$(date +%s); echo "$v start $(date -u +%T)"
  bash $D/scratch/m13/build_m13.sh $v > $O/build_$v.out 2>&1; echo "$v rc=$? $(( $(date +%s) - t0 )) s: $(tail -2 $O/build_$v.out | tr '\n' ' ')"
done
touch $O/builds.done
