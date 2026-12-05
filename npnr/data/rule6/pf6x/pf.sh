#!/bin/bash
# py-spy (40 Hz, with forks) of all of rule6 (r6x) on twoloops s1's v19u round-1 route, band 0.31, CA_JOBS=1: where the
# rule's time goes after rule6
P=$HOME/dev2/proj/afpga-npnr; S=$P/scratch; O=$S/r6/pf6x; . ~/.venvs/afpga/bin/activate; t=r6x
mkdir -p $O/$t
BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=1 \
  /usr/bin/time -f "$t %e %U %S" -o $O/$t/time nice -n 10 py-spy record -r 40 --subprocesses --format raw -o $O/$t/prof.raw -- \
  python3 $P/wt/$t/research/tools/corner_audit.py $S/tl/in/seed1 --prefix bridge_i.udut. --band 0.31 \
    --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out $O/$t/rule > $O/$t/ca.txt 2>&1
echo done
