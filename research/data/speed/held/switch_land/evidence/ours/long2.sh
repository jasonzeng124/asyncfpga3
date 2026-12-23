#!/bin/bash
# long.sh -- owner 23:16 UTC: a hash-chosen shadow is skipped when the generator's run takes >= 10 s, and no vvp starts.
# long2: GATE_NRUNS=52 GATE_TBATCH=2000000 (identity c5ed5448 = 0 mod 20): the run itself passes and is long (no stop).
# with NRUNS=2) is 212a63c4 = 0 mod 20, so the hash chooses it; NRUNS=66 makes the generator's run long. A sampler
# (every 0.5 s) logs every vvp / iverilog / ivl process whose working directory is under the test's directory.
T=/tmp/bot/tmp/genbar/sw/t; P=$T/long2_procs.txt; rm -f $P $T/long2_done
( while [ ! -f $T/long2_done ]; do
    for p in $(ps -eo pid,comm | awk '$2 ~ /^(vvp|iverilog|ivl|ivlpp)$/ {print $1}'); do
      c=$(readlink /proc/$p/cwd 2>/dev/null); case "$c" in $T/long2*) echo "$p $c $(tr '\0' ' ' < /proc/$p/cmdline | cut -c1-120)" >> $P;; esac
    done; sleep 0.5; done ) &
GATE_NRUNS=52 GATE_TBATCH=2000000 $T/run1.sh long2
touch $T/long2_done; wait
echo "vvp/iverilog processes seen under $T/long2 during the run: $(sort -u $P 2>/dev/null | wc -l)" >> $T/long2/out.txt
