#!/bin/bash
# place.sh TCDIR TAG SEED...: nextpnr on research's x8 iterative_sqrt netlist (flow v30, made by u8run.sh), placement
# only (--no-route), one run per seed, 2 at a time; prints pass / the legaliser error per seed.
P=~/dev2/proj/afpga-npnr; T=$1; G=$2; shift 2; I=$P/runs/dsp/in; O=$P/runs/dsp/$G; mkdir -p $O
one() { nice -n 10 $T/openxc7/bin/nextpnr-xilinx --chipdb $T/openxc7/xc7z010clg400.bin --xdc $I/iterative_sqrt_bench_gen.xdc \
  --ignore-loops --seed $1 --freq 83 --timing-allow-fail --no-route --json $I/iterative_sqrt_bench_gen.json > $O/s$1.log 2>&1
  echo "$G seed $1 rc $? $(grep -m1 -oE 'ERROR: .{0,60}' $O/s$1.log) $(grep -m1 -oE 'HeAP Placer Time: [0-9.]+s' $O/s$1.log) $(grep -oE 'Placer: [0-9.]+s|Finished placement' $O/s$1.log | head -1)"; }
for s in "$@"; do one $s & [ $(jobs -r | wc -l) -ge 2 ] && wait -n; done; wait
