#!/usr/bin/env bash
# builds.sh -- m15pre: build/m15prec, build/m15pre, build/m15pret (build_m15pre.sh; CPUS / J from the caller), each timed;
# then reference chain B (if3_r1, cl_r1, cl_r4, a1_r1) on the same CPUs.
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m15; S=$D/scratch/m15pre
for v in ${VARIANTS:-m15prec m15pre m15pret}; do
  t0=$(date +%s); echo "$v start $(date -u +%T)"
  bash $S/build_m15pre.sh $v > $O/build_$v.out 2>&1; echo "$v rc=$? $(( $(date +%s) - t0 )) s: $(tail -2 $O/build_$v.out | tr '\n' ' ')"
done
touch $O/builds.done
CPUS=$REFCPUS bash $S/refm15.sh if3_r1 cl_r1 cl_r4 a1_r1 >> $O/refB.log 2>&1
touch $O/refB.done
