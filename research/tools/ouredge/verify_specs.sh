#!/bin/bash
# verify_specs.sh SEEDS ROLES... -- research/tools/suite/board_rebuild.sh on research/data/ouredge/specs/ROLE/collatz_sS.spec
# for every S in SEEDS (comma list) and ROLE, in this order, one at a time (a seed's rebuilds share BQ_RUNS/hw/bq_collatz_S;
# run one worker per disjoint seed set). The a13 toolchain. Work: $OE_VF (default /tmp/bot/runs/ouredge_vf); one line per
# spec appended to $OE_VF/verify.txt: "ROLE sS <board_rebuild's last line>".
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); V=${OE_VF:-/tmp/bot/runs/ouredge_vf}; mkdir -p "$V"
export TC=${OE_TC:-$SHARED/research_tc/npnr_a13}; unset NEXTPNR_ASYNC_GRAPH
SEEDS=$1; shift
for s in ${SEEDS//,/ }; do
  for role in "$@"; do
    SP=$R/research/data/ouredge/specs/$role/collatz_s$s.spec
    ( cd "$R" && PNR_TIMEOUT=3600 BQ_RUNS=$V/bq BQ_LANE=vf_$s research/tools/suite/board_rebuild.sh "$SP" ) > "$V/${role}_s$s.txt" 2>&1 < /dev/null
    echo "$role s$s $(tail -1 "$V/${role}_s$s.txt")" >> "$V/verify.txt"
  done
done
