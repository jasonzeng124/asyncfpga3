#!/bin/bash
# trace4.sh ID BAND -- a full-precision TRACE traced: the band run twice with RULEC_TRACE=1 (every verify run's
# changes, constraints below slack, the closest above), py-round (= corner_audit, EXACT) and full precision, each from
# its pass's sensitivity cache.  Output runs/rulec4/trace/ID_BAND_{py,fp}.err; prints where the two first differ.
set -u
N=~/dev2/proj/afpga-npnr
W=$N/runs/rulec4
id=$1; b=$2
r=$(readlink -f $W/ref/$id/rule_$b/..)
r=${r%/ca}
O=$W/trace; mkdir -p $O
for v in py fp; do
  if [ $v = py ]; then x=(--py-round); sc=$W/sens_py; else x=(); sc=$W/sens_fp; fi
  RULEC_TRACE=1 nice -n 10 $W/rulec_size.v4 --sdf $r/ca/rule_$b/soak.sdf --json $r/routed.json --sizes $r/ca/seed1/pnr/sizes.vh \
    --band $b --out $O/${id}_${b}_$v --route $O/x/seed1 --sens-cache $sc/${id}_$b.sens --mode incr --threads 1 \
    --line-order cpython --set-order cpython "${x[@]}" > $O/${id}_${b}_$v.err 2>&1
done
diff <(grep -A2 "^RULEC_TRACE" $O/${id}_${b}_py.err) <(grep -A2 "^RULEC_TRACE" $O/${id}_${b}_fp.err) | head -${LINES_MAX:-16} | cut -c1-400
