#!/usr/bin/env bash
# gls_arm.sh ARM_DIR -- the routed GLS of one arm's route: bench_gate.sh at SLOW_MAX (col max) with the SDF annotation gate
set -u
A=$1; WT=${WT:-/tmp/bot/tmp/wt_s11}; G=${G:-gls}
export TMPDIR=/tmp/bot/tmp/s11 COLUMNS=1000 TC=/home/afpga/dev2/lib/fpgatoolchain GATE_ANNOTATE=1
mkdir -p $A/$G
cd $WT
date -u +%FT%TZ > $A/$G/start.txt
taskset -c 55,119 research/tools/eventgraph/bench_gate.sh $A varshift_bench_gen $A/$G kernels/varshift/vec.hex /tmp/bot/tmp/s11/varshift.exp ${2:-max} > $A/$G/verdict.txt 2>&1
echo "rc=$?" >> $A/$G/verdict.txt
date -u +%FT%TZ > $A/$G/end.txt
