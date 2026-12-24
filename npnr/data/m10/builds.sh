#!/usr/bin/env bash
# builds.sh: build/m10c, build/m10, build/m10t one after another (build_m10.sh: -j2, CPUs 6-7, nice 10), each timed.
D=$HOME/dev2/proj/afpga-npnr
for v in ${@:-m10c m10 m10t}; do
  t0=$(date +%s); echo "$v start $(date -u +%T)"
  bash $D/scratch/m10/build_m10.sh $v > $D/runs/m10/build_$v.out 2>&1; echo "$v rc=$? $(( $(date +%s) - t0 )) s: $(tail -2 $D/runs/m10/build_$v.out | tr '\n' ' ')"
done
touch $D/runs/m10/builds.done
