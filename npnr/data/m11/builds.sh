#!/usr/bin/env bash
# builds.sh: build/m11c, build/m11, build/m11t one after another (build_m11.sh: -j2, CPUs 6-7, nice 10), each timed.
D=$HOME/dev2/proj/afpga-npnr
for v in ${@:-m11c m11 m11t}; do
  t0=$(date +%s); echo "$v start $(date -u +%T)"
  bash $D/scratch/m11/build_m11.sh $v > $D/runs/m11/build_$v.out 2>&1; echo "$v rc=$? $(( $(date +%s) - t0 )) s: $(tail -2 $D/runs/m11/build_$v.out | tr '\n' ' ')"
done
touch $D/runs/m11/builds.done
