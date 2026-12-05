#!/bin/bash
# py-spy (40 Hz, with forks) of one rule call, band 0.31, on twoloops s1's v19u round-1 route (scratch/tl/in): v19 beside
# r6c (v19 + rule6ab + rule6t) at the same time, CA_JOBS=1; then the outputs compared
P=$HOME/dev2/proj/afpga-npnr; S=$P/scratch; O=$S/r6/pftl; . ~/.venvs/afpga/bin/activate
for t in v19 r6c; do (
  mkdir -p $O/$t
  BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
  CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=1 \
    /usr/bin/time -f "$t %e %U %S" -o $O/$t/time nice -n 10 py-spy record -r 40 --subprocesses --format raw -o $O/$t/prof.raw -- \
    python3 $P/wt/$t/research/tools/corner_audit.py $S/tl/in/seed1 --prefix bridge_i.udut. --band 0.31 \
      --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out $O/$t/rule > $O/$t/ca.txt 2>&1 ) &
done; wait
norm() { sed -e "s#$1#OUT#g" -e '/^WALL /d' -e '/^skew: walk() /d' "$2"; }
st=SAME; for f in ca.txt $(cd $O/v19/rule && ls); do g=$f; [ $f = ca.txt ] || g=rule/$f
  cmp -s <(norm $O/v19 $O/v19/$g) <(norm $O/r6c $O/r6c/$g) || { st="DIFF:$f"; break; }; done
echo "cmp r6c $st"; cat $O/v19/time $O/r6c/time
python3 $S/r6/pf/share.py $O/v19/prof.raw $O/r6c/prof.raw
