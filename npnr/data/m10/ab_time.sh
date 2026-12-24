#!/usr/bin/env bash
# ab_time.sh ID CORNER N -- m9's and m10's standalone rulec_size (flow semantics, --signoff CORNER) on M5c-2's reference
# round runs/m5c2/ref1a/ID, alternated N times (m9, m10, m9, m10, ...) under the same load, CPUs 6-7, nice 10; prints
# each run's wall / user and whether the outputs are equal (report.txt's residue lines apart).  Out: runs/m10/ab/.
set -u
D=$HOME/dev2/proj/afpga-npnr; id=$1; c=$2; n=${3:-2}; R=$D/runs/m5c2/ref1a/$id; O=$D/runs/m10/ab; mkdir -p $O
P=$R/rule_$c; [ -s $P/signoff_rows.tsv ] || P=$R/base_$c
for i in $(seq 1 $n); do for v in m9 m10; do
  X=$O/${id}_${c}_${v}_$i; rm -rf $X; mkdir -p $X
  /usr/bin/time -f "%e %U" -o $X.time nice -n 10 taskset -c 6,7 $D/runs/$v/npnr/xilinx/rulec/rulec_size --signoff $c \
    --xray $R/route/pnr/soak_xray.sdf --json $R/route/pnr/soak_routed.json --sizes $R/route/pnr/sizes.vh --out $X \
    --netsplit $P/netsplit.json --route $R/route --prefix bridge_i.udut. --pad-stall 10 > $X.err 2>&1
  echo "$id $c $v run $i: wall/user $(cat $X.time) s; base/sens/verify cpu: $(grep -E '^(base|sensitivity|verify) ' $X/timing.txt | awk '{print $1, $6}' | tr -d '(' | tr '\n' ' ')"
done; done
for i in $(seq 1 $n); do d=$(diff -rq $O/${id}_${c}_m9_$i $O/${id}_${c}_m10_$i | grep -v timing.txt | sed "s|$O/||g" | tr '\n' ' '); echo "run $i m9 vs m10 outputs: ${d:-equal but timing.txt}"; done
