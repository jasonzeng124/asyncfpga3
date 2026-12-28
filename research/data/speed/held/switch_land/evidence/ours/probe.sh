#!/bin/bash
# long.sh -- owner 23:16 UTC: a hash-chosen shadow is skipped when the generator's run takes >= 10 s, and no vvp starts.
# probe: the sampler's positive control: the same lfsrfind run (NRUNS 2) with GENSIM_SHADOW=force: vvp must be seen.
# (the lines below are long.sh's)
# (every 0.5 s) logs every vvp / iverilog / ivl process whose working directory is under the test's directory.
T=/tmp/bot/tmp/genbar/sw/t; P=$T/probe_procs.txt; rm -f $P $T/probe_done
( while [ ! -f $T/probe_done ]; do
    for p in $(ps -eo pid,comm | awk '$2 ~ /^(vvp|iverilog|ivl|ivlpp)$/ {print $1}'); do
      c=$(readlink /proc/$p/cwd 2>/dev/null); case "$c" in $T/probe*) echo "$p $c $(tr '\0' ' ' < /proc/$p/cmdline | cut -c1-120)" >> $P;; esac
    done; sleep 0.5; done ) &
GENSIM_SHADOW=force $T/run1.sh probe
touch $T/probe_done; wait
echo "vvp/iverilog processes seen under $T/probe during the run: $(sort -u $P 2>/dev/null | wc -l)" >> $T/probe/out.txt
