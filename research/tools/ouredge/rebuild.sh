#!/bin/bash
# rebuild.sh SPEC TAG -- research/tools/suite/board_rebuild.sh on SPEC, as research/tools/corner/measband.sh drives it
# (BQ_RUNS / BQ_LANE per worker, a flock slot of OE_SLOTS (default 3)), with the a13 toolchain flow v16 routed with.
# Work files: $OE_RUNS/bq (default /tmp/bot/runs/ouredge/bq); the rebuild's own last line in $OE_RUNS/bq/TAG.rebuild.txt.
set -uo pipefail
SPEC=$(readlink -f "$1"); TAG=$2
R=$(cd "$(dirname "$0")/../../.." && pwd)
OE=${OE_RUNS:-/tmp/bot/runs/ouredge}; mkdir -p "$OE/bq" "$OE/locks"
export TC=${OE_TC:-$SHARED/research_tc/npnr_a13}   # the a13 binary that routed flow v16 (not the shell TC)
unset NEXTPNR_ASYNC_GRAPH
SL=${OE_SLOT:-$(( $(echo "$TAG" | cksum | cut -d" " -f1) % ${OE_SLOTS:-3} ))}
( cd "$R" && PNR_TIMEOUT=${PNR_TIMEOUT:-3600} BQ_RUNS=$OE/bq BQ_LANE=oe_$TAG \
    flock "$OE/locks/rb_$SL.lock" research/tools/suite/board_rebuild.sh "$SPEC" ) > "$OE/bq/$TAG.rebuild.txt" 2>&1 < /dev/null
tail -1 "$OE/bq/$TAG.rebuild.txt"
