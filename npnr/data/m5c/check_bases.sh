#!/usr/bin/env bash
# check_bases.sh BIN REFDIR OUTNAME [ID...] -- the C++ base run (rulec_size --signoff C --base-only) at SLOW and FAST on
# every reference round of REFDIR (runs/m5c/ref2: sosize v2) whose base_C/ or rule_C/ has signoff_rows.tsv, in the
# compat build's semantics (--py-round, CPython orders) and in the flow build's (defaults); cmp_b.py against the
# Python's signoff_rows.tsv (the base run).  Out: runs/m5c/cx/OUTNAME/ID/{compat,flow}_C/ + summary.txt.
set -u
BIN=$1; REF=$2; ON=$3; shift 3
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m5c; O=$D/runs/m5c/cx/$ON; mkdir -p $O
IDS=("$@"); [ ${#IDS[@]} = 0 ] && IDS=($(ls $REF))
: > $O/summary.txt
for id in "${IDS[@]}"; do
  R=$REF/$id; [ -d $R/route/pnr ] || continue
  for c in slow fast; do
    P=""; for k in rule base; do [ -s $R/${k}_$c/signoff_rows.tsv ] && { P=$R/${k}_$c; break; }; done
    [ -n "$P" ] || continue
    for m in compat flow; do
      A=(); [ $m = compat ] && A=(--py-round --line-order cpython --set-order cpython)
      C=$O/$id/${m}_$c; rm -rf $C; mkdir -p $C
      NS=(); [ -s $P/netsplit.json ] && NS=(--netsplit $P/netsplit.json)
      /usr/bin/time -f "%e s wall %U user %S sys %M KB" -o $C/time.txt nice -n 10 $BIN --signoff $c \
        --xray $R/route/pnr/soak_xray.sdf --json $R/route/pnr/soak_routed.json --sizes $R/route/pnr/sizes.vh \
        --out $C "${NS[@]}" --so-dump $C/dump "${A[@]}" --base-only > $C/stderr.txt 2>&1 || { echo "$id $c $m FAILED" >> $O/summary.txt; continue; }
      python3 $S/cmp_b.py $P/signoff_rows.tsv $C/dump/base.tsv > $C/cmp.txt
      echo "== $id $c $m ($(cat $C/time.txt))" >> $O/summary.txt
      grep -v "^   \|^DIFF" $C/cmp.txt >> $O/summary.txt
    done
  done
done
