#!/usr/bin/env bash
# regionmon.sh HWDIR DESIGN VECFILE EXPFILE COL OUT -- one bench route at one bench_gate.sh corner (max | min | worst |
# draw:K), with gen_region_mon.py's monitor compiled in (PS_MON_GEN): the bundling margin at every fused region's
# fork-output link (audit T263 Q4 (iii)).  bench_gate.sh's own verdict is kept (OUT/gate_<COL>.txt); then one line
# per link from regmon_sum.py (OUT/sum_<COL>.txt).  REGMON_CTRL=1 adds the monitor's negative control (gen_region_mon.py).
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); T=$R/research/tools/regionmon
HW=$1; D=$2; VEC=$(readlink -f "$3"); EXP=$(readlink -f "$4"); COL=$5; mkdir -p "$6"; O=$(cd "$6" && pwd); CD=${COL/:/_}
( cd "$R" && PS_MON_GEN=$T/gen_region_mon.py bash research/tools/eventgraph/bench_gate.sh "$HW" "$D" "$O/env" "$VEC" "$EXP" "$COL" ) \
  > "$O/gate_$CD.txt" 2>&1
python3 "$T/regmon_sum.py" "$O/env/$CD/run.log" "$COL" "$(tail -1 "$O/gate_$CD.txt" | cut -c1-100)" > "$O/sum_$CD.txt"
cat "$O/sum_$CD.txt"
