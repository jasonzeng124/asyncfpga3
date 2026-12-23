#!/usr/bin/env bash
# trace_m5b.sh ID BAND MACRO -- a flow-build difference traced: the band run twice with RULEC_TRACE=1, the Python's
# roundings (--py-round + CPython orders, = corner_audit) and full precision (canonical orders), on runs/m5b/ref/ID;
# prints MACRO's pad (need, credit at each size), greedy and verify steps, and each verify run's constraints below
# slack / closest above in both.  PAUSE_PGID stopped meanwhile (the core budget).  Out runs/m5b/trace/ID_BAND_{py,fp}.err
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m5b/trace; mkdir -p $O; R=$D/runs/m5b/ref/$1; b=$2; M=$3
P=${PAUSE_PGID:-}; [ -n "$P" ] && kill -STOP -- -$P; trap '[ -n "$P" ] && kill -CONT -- -$P 2>/dev/null' EXIT
for v in py fp; do
  if [ $v = py ]; then x=(--py-round --line-order cpython --set-order cpython); else x=(--line-order canonical --set-order canonical); fi
  RULEC_TRACE=1 nice -n 10 $D/runs/m5b/rulec_size.a115 --sdf $R/rule_$b/soak.sdf --json $R/seed1/pnr/soak_routed.json \
    --sizes $R/seed1/pnr/sizes.vh --band $b --out $O/${1}_${b}_$v --route $O/x/seed1 --guard-lo 0.90 --guard-hi 1.10 \
    --mode incr --threads 1 "${x[@]}" > $O/${1}_${b}_$v.err 2>&1
done
for v in py fp; do
  echo "== $v"
  grep -E "RULEC_TRACE (pad|greedy) $M( |_)" $O/${1}_${b}_$v.err | cut -c1-260
  grep -A2 -E "^RULEC_TRACE verify [0-9]+:.*$M=" $O/${1}_${b}_$v.err | cut -c1-260
done
