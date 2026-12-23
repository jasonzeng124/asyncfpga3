#!/usr/bin/env bash
# prof_m5b.sh ID BAND NAME -- rulec_size (flow semantics) on runs/m5b/ref/ID band BAND under perf (sudo perf record -p, the
# desktop's perf_event_paranoid is 4), for the share of rule S and the gap triage; PAUSE_PGID stopped meanwhile.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m5b/prof; mkdir -p "$O"; R=$D/runs/m5b/ref/$1; B=$2; N=$3
P=${PAUSE_PGID:-}; [ -n "$P" ] && kill -STOP -- -$P; trap '[ -n "$P" ] && kill -CONT -- -$P 2>/dev/null' EXIT
nice -n 10 $D/runs/m5/npnr/xilinx/rulec/rulec_size --sdf $R/rule_$B/soak.sdf --json $R/seed1/pnr/soak_routed.json \
  --sizes $R/seed1/pnr/sizes.vh --band $B --out $O/${N}_$B --route $O/x/seed1 --guard-lo 0.90 --guard-hi 1.10 \
  --mode incr --threads 1 --line-order canonical --set-order canonical > $O/${N}_$B.err 2>&1 &
pid=$!
sudo -n perf record -F ${PERF_F:-499} --call-graph dwarf,16384 -p $pid -o $O/$N.perf.data > $O/${N}_perf_rec.txt 2>&1
wait $pid
sudo -n chown "$(id -u):$(id -g)" $O/$N.perf.data
tail -4 $O/${N}_$B.err
