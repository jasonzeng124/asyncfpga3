#!/usr/bin/env bash
# memo_chk.sh ID... -- m15b: elem_arc memoized per call (the Python's emin dict) against the unmemoized every-hop build
# (runs/m15b/rulec_size.nomemo): F' and elem_arc on, every audit run dumped; every row of every family, verdict, sizes,
# negative_sized; wall times.  Out runs/m15b/memo/ID_C; log runs/m15b/memo.log.  CPUS (default 6-7), nice 10.
set -u
N=$HOME/dev2/proj/afpga-npnr; O=$N/runs/m15b/memo; C=${CPUS:-6-7}; mkdir -p $O
for id in "$@"; do for c in slow fast; do
  R=$N/runs/m15/ref/$id; P=$R/rule_$c; [ -s $P/signoff_rows.tsv ] || P=$R/base_$c; I=${id#*_r}; PD=""
  case $id in pr_r*) [ "$I" -gt 1 ] && [ -s $N/runs/m15/ref/pr_r$((I-1))/rule/dip.tsv ] && PD=$N/runs/m15/ref/pr_r$((I-1))/rule/dip.tsv ;; esac
  for v in memo:$N/runs/m15/npnr/xilinx/rulec/rulec_size nomemo:$N/runs/m15b/rulec_size.nomemo; do
    t=${v%%:*}; B=${v#*:}; D=$O/${id}_${c}_$t; rm -rf $D; mkdir -p $D
    /usr/bin/time -f "%e" -o $D.time nice -n 10 taskset -c $C $B --signoff $c --xray $R/route/pnr/soak_xray.sdf \
      --json $R/route/pnr/soak_routed.json --sizes $R/route/pnr/sizes.vh --out $D --netsplit $P/netsplit.json --so-dump $D/dump \
      --py-round --line-order canonical --set-order canonical --route $R/route --prefix bridge_i.udut. --pad-stall 10 \
      ${PD:+--dip $PD} > $D.err 2>&1
  done
  A=$O/${id}_${c}_nomemo; B=$O/${id}_${c}_memo
  r=$(python3 $N/scratch/m15b/cmp_cx.py $A/dump $B/dump "A,A',A'm,A'j,a,j,H,I,F,F',W,B,C,Ch,S,J,D,E" | grep -E '^runs|RESULT' | tr '\n' ' ')
  f=""; for x in verdict.tsv sizes.vh negative_sized.tsv signoff.txt; do f+="$x $(cmp -s $A/$x $B/$x && echo SAME || echo DIFFER); "; done
  echo "$(date -u +%T) $id $c: wall memo $(cat $B.time) s, nomemo $(cat $A.time) s; every family: $r; $f" >> $N/runs/m15b/memo.log
  rm -rf $A $B
done; done
