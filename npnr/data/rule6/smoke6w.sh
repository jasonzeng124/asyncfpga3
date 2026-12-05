#!/bin/bash
# rule6w smoke on twoloops v19u s1 round-1 route, 0.31, CA_JOBS=1: r6e (rule6 combined) beside r6w (+ walkc cache fixes),
# and r6ws (r6w with every skipped sync checked; stops on a difference)
P=$HOME/dev2/proj/afpga-npnr; S=$P/scratch; O=$S/r6/s6w; . ~/.venvs/afpga/bin/activate
run() { mkdir -p $O/$2; env $3 BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
  CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=1 \
  /usr/bin/time -f "$2 %e %U %S" -o $O/$2/time nice -n 10 python3 $P/wt/$1/research/tools/corner_audit.py $S/tl/in/seed1 --prefix bridge_i.udut. \
  --band 0.31 --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out $O/$2/rule > $O/$2/ca.txt 2>&1; }
run r6e r6e X=1 & run r6w r6w X=1 & run r6ws r6ws X=1 & wait
norm() { sed -e "s#$1#OUT#g" -e '/^WALL /d' -e '/^skew: walk() /d' "$2"; }
for b in r6w r6ws; do st=SAME; for f in ca.txt $(cd $O/r6e/rule && ls); do g=$f; [ $f = ca.txt ] || g=rule/$f
  cmp -s <(norm $O/r6e $O/r6e/$g) <(norm $O/$b $O/$b/$g) || { st="DIFF:$f"; break; }; done; echo "cmp $b $st"; done
cat $O/r6e/time $O/r6w/time $O/r6ws/time; grep -i "assert\|differs\|Traceback" $O/*/ca.txt | head -3
