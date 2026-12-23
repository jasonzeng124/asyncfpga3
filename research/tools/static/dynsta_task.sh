#!/bin/bash
# dynsta_task.sh N OUT -- route N of research/data/static/dyn_routes.tsv (mk_dyn_routes.py) through dynsta_route.sh: the
# Dynamatic static columns (research/tools/static/dynsta_cols.sh) for the static table, with the route check.
# Then the controls (PROGRAM 4.3, owner 2026-12-22 23:16 item 4: "every judged route proves its judge can fail ...
# Dynamatic: 0.5x STA"): research/tools/ctl/dyn_ctl.sh on the route's full GLS image (dynsta_route.sh with DYNSTA_FULL_GLS=1,
# the build kept until the controls ran) at P = sta_meas (the static period at the image's band) rounded up to 10 ps:
# the run at P must PASS and judge38.py --flip on it must fail exactly the flipped call; the run at P/2 must FAIL.
# result.txt gains ctl_neg= ctl_flip= (ok | BAD(...)); either BAD turns status=OK into CONTROL-FAILED (ROUTE-DIFFERS stays: its columns are not used).
# A route dynsta_route.sh did not finish (NO-CHECK) gets ctl_neg=- ctl_flip=-. KEEP_BUILD=1 keeps the build, as before.
set -uo pipefail
N=$1; O=$2; R=$(cd "$(dirname "$0")/../../.." && pwd)
# DYNSTA_ROUTES: another routes file of the same columns (default dyn_routes.tsv; dyn_routes_v32.tsv = v32's changed input)
RT=${DYNSTA_ROUTES:-$R/research/data/static/dyn_routes.tsv}
IFS=$'\t' read -r _ K S F FR MF ENV REF _ _ < <(grep -v '^#' "$RT" | awk -F'\t' -v n="$N" '$1 == n')
mkdir -p "$O"
[ -n "${K:-}" ] || { echo "status=NO-CHECK reason=no-route-$N" > "$O/result.txt"; exit 0; }
# NP_WANT other than the image's nextpnr (e.g. npnr_a18, 23:16 item 3c): a new route, no recorded period to check against
[ "${NP_WANT:-6e5d224472232d5d}" = 6e5d224472232d5d ] || REF=
KB=${KEEP_BUILD:-0}
KEEP_BUILD=1 DYNSTA_FULL_GLS=1 "$R/research/tools/static/dynsta_route.sh" "$K" "$S" "$F" "$FR" "$MF" "$ENV" "$O" "$REF"
CTL="ctl_neg=- ctl_flip=-"
if grep -qE '^status=(OK|ROUTE-DIFFERS) ' "$O/result.txt" 2>/dev/null; then
  P=$(python3 - "$O/cols.tsv" <<'PY' 2>/dev/null
import math, sys
h, r = [l.rstrip("\n").split("\t") for l in open(sys.argv[1])][:2]
print(int(math.ceil(float(r[h.index("sta_meas")]) / 10.0) * 10))
PY
)
  CTL=$("$R/research/tools/ctl/dyn_ctl.sh" "$O/dyn38/${K}_s$S" "$O/ctl" "${P:-NA}" < /dev/null 2> "$O/ctl.err" | tail -1)
  case $CTL in "ctl_neg="*" ctl_flip="*) ;; *) CTL="ctl_neg=BAD(tool:dyn_ctl.sh_printed_no_line) ctl_flip=BAD(tool:dyn_ctl.sh_printed_no_line)";; esac
fi
L=$(head -1 "$O/result.txt"); [ "$CTL" = "ctl_neg=ok ctl_flip=ok" ] || [ "$CTL" = "ctl_neg=- ctl_flip=-" ] || L=$(echo "$L" | sed -E 's/^status=OK /status=CONTROL-FAILED /')
ND=$(cat "$O/ctl/neg_div" 2>/dev/null); [ -n "$ND" ] && CTL="$CTL ctl_neg_div=$ND"   # 2, or 4 when P/2 passed (dyn_ctl.sh)
echo "$L $CTL" > "$O/result.txt"
if [ "$KB" != 1 ]; then   # dynsta_route.sh's own clean-up, which KEEP_BUILD=1 held back for the controls
  find "$O" -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' -o -name '*.fasm' -o -name '*.bit' \
    -o -name '*.frames' -o -name '*.vcd' -o -name '*.trace' -o -name '*.bin' -o -name 'gensim' -o -name 'net_gen.c' \) -delete 2>/dev/null
  find "$O" -type d \( -name fid -o -name rtl -o -name v -o -name gensim_cache -o -name 'mem_p*' \) -prune -exec rm -rf {} + 2>/dev/null
fi
exit 0
