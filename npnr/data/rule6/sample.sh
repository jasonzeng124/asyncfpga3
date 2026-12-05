#!/bin/bash
# py-spy of v19's rule on 6 routes at 0.31 (CA_JOBS=1), 2 at a time: where the suite's rule time goes
P=$HOME/dev2/proj/afpga-npnr; S=$P/scratch; O=$S/r6/pf/sample; mkdir -p $O; . ~/.venvs/afpga/bin/activate
one() { r=$1; mkdir -p $O/$r
  BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
  CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=1 \
    nice -n 10 py-spy record -r 25 --subprocesses --format raw -o $O/$r/prof.raw -- \
    python3 $P/wt/v19/research/tools/corner_audit.py $S/rv/out3/$r/in/seed1 --prefix bridge_i.udut. --band 0.31 \
      --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out $O/$r/rule > $O/$r/ca.txt 2>&1; }
export -f one; export P S O
printf "%s\n" horner_s1 nest3_s2 fold64_s1 varshift_s1 isprime_s1 collatz_s1 | xargs -P 2 -I{} bash -c 'one {}'
