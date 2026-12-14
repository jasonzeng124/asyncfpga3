#!/usr/bin/env bash
# stagemon.sh HWDIR DESIGN VECFILE EXPFILE COL OUT -- one bench route at one bench_gate.sh corner (max | min | worst |
# draw:K) with gen_stage_mon.py's monitor compiled in (PS_MON_GEN): the bundling margin at the first stage of every
# bd_link / bd_pipe, at the pins where the bits land (audit T264).  bench_gate.sh's own verdict is kept
# (OUT/gate_<COL>.txt), the generator's line in OUT/gen_<COL>.txt; then stagemon_sum.py's lines (OUT/sum_<COL>.txt).
# STAGEMON_CTRL=1 adds the monitor's negative controls (gen_stage_mon.py).  regionmon.sh is the fork-output-link-only
# predecessor; this is a separate script so that one's results stay reproducible.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); T=$R/research/tools/regionmon
HW=$1; D=$2; VEC=$(readlink -f "$3"); EXP=$(readlink -f "$4"); COL=$5; mkdir -p "$6"; O=$(cd "$6" && pwd); CD=${COL/:/_}
( cd "$R" && PS_MON_GEN=$T/gen_stage_mon.py bash research/tools/eventgraph/bench_gate.sh "$HW" "$D" "$O/env" "$VEC" "$EXP" "$COL" ) \
  > "$O/gate_$CD.txt" 2>&1
grep -h 'gen_stage_mon' "$O/gate_$CD.txt" "$O/env/$CD.build.log" 2>/dev/null | sort -u > "$O/gen_$CD.txt"
python3 "$T/stagemon_sum.py" "$O/env/$CD/stagemon.log" "$COL" "$(tail -1 "$O/gate_$CD.txt" | cut -c1-100)" > "$O/sum_$CD.txt"
cat "$O/gen_$CD.txt" "$O/sum_$CD.txt"
