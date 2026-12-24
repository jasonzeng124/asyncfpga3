#!/usr/bin/env bash
# ab_time.sh ID CORNER N [A B] -- m11 copy of scratch/m10/ab_time.sh: two standalone rulec_size builds (default v341b and
# m11; flow semantics, --signoff CORNER) on v341b's reference round runs/v341b/ref/ID (research c2d4f478bc3), alternated N
# times under the same load, CPUs 6-7, nice 10; each run's wall / user and whether the outputs are equal.  Out:
# runs/m11/ab/.
set -u
D=$HOME/dev2/proj/afpga-npnr; id=$1; c=$2; n=${3:-2}; VA=${4:-v341b}; VB=${5:-m11}; R=$D/runs/v341b/ref/$id; O=$D/runs/m11/ab; mkdir -p $O
P=$R/rule_$c; [ -s $P/signoff_rows.tsv ] || P=$R/base_$c
for i in $(seq 1 $n); do for v in $VA $VB; do
  X=$O/${id}_${c}_${v}_$i; rm -rf $X; mkdir -p $X
  /usr/bin/time -f "%e %U" -o $X.time nice -n 10 taskset -c 6,7 $D/runs/$v/npnr/xilinx/rulec/rulec_size --signoff $c \
    --xray $R/route/pnr/soak_xray.sdf --json $R/route/pnr/soak_routed.json --sizes $R/route/pnr/sizes.vh --out $X \
    --netsplit $P/netsplit.json --route $R/route --prefix bridge_i.udut. --pad-stall 10 > $X.err 2>&1
  echo "$id $c $v run $i: wall/user $(cat $X.time) s; base/sens/verify cpu: $(grep -E '^(base|sensitivity|verify) ' $X/timing.txt | awk '{print $1, $6}' | tr -d '(' | tr '\n' ' ')"
done; done
for i in $(seq 1 $n); do d=$(diff -rq $O/${id}_${c}_${VA}_$i $O/${id}_${c}_${VB}_$i | grep -v timing.txt | sed "s|$O/||g" | tr '\n' ' '); echo "run $i $VA vs $VB outputs: ${d:-equal but timing.txt}"; done
find $O -name 'signoff_m*.sdf' -delete
