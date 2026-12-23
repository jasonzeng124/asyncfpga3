#!/usr/bin/env bash
# gls.sh VAR COL CPU -- auditor helper c3: research's bench_gate.sh (HEAD, read-only, from my worktree) on my trimmed
# prime_s1 route (work/gls/prime_hw: trimmed json + trimmed fasm -> bit), with W/xray.sdf pre-placed: VAR=head (HEAD
# xray_delay.py) or pat (the patch's DI arcs). COL as bench_gate (max | min | ...).
set -uo pipefail
V=$1 COL=$2 CPU=$3; B=/tmp/bot/t274/c3; W=$B/work/gls/w_${V}_${COL//:/_}
rm -rf $W; mkdir -p $W; cp $B/work/gls/x_$V.sdf $W/xray.sdf; echo "xray.sdf: pre-placed x_$V.sdf (auditor c3)" > $W/xray.log
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=$B/work/tmp
taskset -c $CPU $B/rs/research/tools/eventgraph/bench_gate.sh $B/work/gls/prime_hw prime_bench_gen $W $B/rs/kernels/prime/vec.hex \
  $B/rs/kernels/prime/vec.exp $COL > $W/bg.log 2>&1
echo "bench_gate rc $?" >> $W/bg.log
echo "$(date -u +%H:%M:%S) $V $COL: $(grep -E 'VERDICT|PASS|FAIL|GENSIM' $W/bg.log | tail -2 | tr '\n' ' ')"
