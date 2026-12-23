#!/bin/bash
# dynsta_task.sh N OUT -- route N of research/data/static/dyn_routes.tsv (mk_dyn_routes.py) through dynsta_route.sh: the
# Dynamatic static columns (research/tools/static/dynsta_cols.sh) for the static table, with the route check.
set -uo pipefail
N=$1; O=$2; R=$(cd "$(dirname "$0")/../../.." && pwd)
# DYNSTA_ROUTES: another routes file of the same columns (default dyn_routes.tsv; dyn_routes_v32.tsv = v32's changed input)
RT=${DYNSTA_ROUTES:-$R/research/data/static/dyn_routes.tsv}
IFS=$'\t' read -r _ K S F FR MF ENV REF _ _ < <(grep -v '^#' "$RT" | awk -F'\t' -v n="$N" '$1 == n')
mkdir -p "$O"
[ -n "${K:-}" ] || { echo "status=NO-CHECK reason=no-route-$N" > "$O/result.txt"; exit 0; }
# NP_WANT other than the image's nextpnr (e.g. npnr_a18, 23:16 item 3c): a new route, no recorded period to check against
[ "${NP_WANT:-6e5d224472232d5d}" = 6e5d224472232d5d ] || REF=
"$R/research/tools/static/dynsta_route.sh" "$K" "$S" "$F" "$FR" "$MF" "$ENV" "$O" "$REF"
