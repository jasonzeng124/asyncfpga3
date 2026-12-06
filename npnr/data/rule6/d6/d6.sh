#!/bin/bash
# d6.sh: how much of each fork's walk redo changes (wt/xr2 = r6x + D6 instrumentation), nest3 s1 x34 baseline round 7, band 0.31
P=$HOME/dev2/proj/afpga-npnr; X=$P/scratch/xr/n3; D=$X/r7d6; T=$P/wt/xr2
. ~/.venvs/afpga/bin/activate
mkdir -p $D/ca/seed1/pnr; cp -a $X/r7/ca/seed1/pnr/. $D/ca/seed1/pnr/
CA_D6_DUMP=$D/d6 BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 \
BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 \
CA_PAD_STALL_PS=10 CA_JOBS=2 /usr/bin/time -f "%e %U %S" -o $D/time nice -n 10 \
  python3 $T/research/tools/corner_audit.py $D/ca/seed1 --prefix bridge_i.udut. --band 0.31 \
    --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out $D/ca/rule_0.31 > $D/ca_0.31.txt 2>&1
for f in verify.txt report.txt lines.tsv sizes.vh; do cmp -s <(sed "s#$D#OUT#g" $D/ca/rule_0.31/$f) <(sed "s#$X/r7#OUT#g" $X/r7/ca/rule_0.31/$f) && echo "$f SAME" || echo "$f DIFF"; done
echo "D6 DONE $(cat $D/time)"
