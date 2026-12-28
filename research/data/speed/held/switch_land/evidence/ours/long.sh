#!/bin/bash
# long.sh -- owner 23:16 UTC: a hash-chosen shadow is skipped when the generator's run takes >= 10 s, and no vvp starts.
# lfsrfind s1 env (margin_gate meas), GATE_NRUNS=66: its identity (computed offline, the plain run's 80574c18 reproduced
# with NRUNS=2) is 212a63c4 = 0 mod 20, so the hash chooses it; NRUNS=66 makes the generator's run long. A sampler
# (every 0.5 s) logs every vvp / iverilog / ivl process whose working directory is under the test's directory.
T=/tmp/bot/tmp/genbar/sw/t; P=$T/long_procs.txt; rm -f $P $T/long_done
( while [ ! -f $T/long_done ]; do
    for p in $(ps -eo pid,comm | awk '$2 ~ /^(vvp|iverilog|ivl|ivlpp)$/ {print $1}'); do
      c=$(readlink /proc/$p/cwd 2>/dev/null); case "$c" in $T/long*) echo "$p $c $(tr '\0' ' ' < /proc/$p/cmdline | cut -c1-120)" >> $P;; esac
    done; sleep 0.5; done ) &
GATE_NRUNS=66 $T/run1.sh long
touch $T/long_done; wait
echo "vvp/iverilog processes seen under $T/long during the run: $(sort -u $P 2>/dev/null | wc -l)" >> $T/long/out.txt
