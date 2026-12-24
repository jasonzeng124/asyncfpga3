#!/usr/bin/env bash
# builds.sh: build/m12c, build/m12, build/m12t one after another (build_m12.sh: -j2, CPUs 4-5, nice 10), each timed.
D=$HOME/dev2/proj/afpga-npnr
for v in ${@:-m12c m12 m12t}; do
  t0=$(date +%s); echo "$v start $(date -u +%T)"
  bash $D/scratch/m12/build_m12.sh $v > $D/runs/m12/build_$v.out 2>&1; echo "$v rc=$? $(( $(date +%s) - t0 )) s: $(tail -2 $D/runs/m12/build_$v.out | tr '\n' ' ')"
done
touch $D/runs/m12/builds.done
