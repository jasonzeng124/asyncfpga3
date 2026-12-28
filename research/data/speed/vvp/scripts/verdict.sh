#!/bin/bash
# verdict.sh RUN.LOG -- bench_gate.sh's verdict line for a quadrec ship run.log (its own python, EXPFILE = exp_quadrec.txt,
# the fid equivalence verdict of the route), and the md5 of every BENCH* / RUNT* / MEMPORT* / RAMB18 line
L=$(readlink -f "$1"); T=$(mktemp -d /tmp/bot/tmp/vd.XXXX); cd "$T"
python3 /tmp/bot/speed/vvp/scripts/gate_verdict.py /tmp/bot/speed/vvp/exp_quadrec.txt "$L" "VERDICT: EQUIVALENT " "" ""
echo "edge_task set (BENCHRES|RUNT|MEMPORT|RAMB18) md5 $(grep -E "^(BENCHRES|RUNT|MEMPORT|RAMB18)" "$L" | md5sum | cut -c1-16) ($(grep -cE "^(BENCHRES|RUNT|MEMPORT|RAMB18)" "$L") lines); all BENCH*|RUNT*|MEMPORT*|RAMB18 md5 $(grep -E "^(BENCH|RUNT|MEMPORT|RAMB18)" "$L" | md5sum | cut -c1-16) ($(grep -cE "^(BENCH|RUNT|MEMPORT|RAMB18)" "$L") lines)"
cd /; rm -rf "$T"
