#!/usr/bin/env bash
# farm_task.sh TASK OUT -- one (kernel, buffer placement, placer seed) of research/data/dynbuf/tasks.tsv (row TASK:
# kernel, arm name, staged front dir relative to $SHARED/dyn38, seed): research/tools/dynbuf/route_arm.sh on the staged
# front (build38.sh: toolchain.sh, RTL check against the C, synth, route; prjxray SDF; dyn_sta.py at the GLS band and
# SLOW_MAX). The staged front was made locally by front_milp.sh (the farm image has no Dynamatic, and no CBC);
# its manifest line (sha256 of every file) is checked first, and the nextpnr binary (NP_WANT, default npnr_a21's e5015ac1c00ecc25). Writes OUT/row.tsv and OUT/result.txt.
set -uo pipefail
T=$1; O=$2; R=$(cd "$(dirname "$0")/../../.." && pwd)
read -r K ARM FD S < <(awk -v t="$T" -F'\t' 'NR == t + 1 {print $1, $2, $3, $4}' "$R/research/data/dynbuf/tasks.tsv")
[ -n "${S:-}" ] || { echo "status=NO-TASK task=$T" | tee "$O/result.txt"; exit 1; }
F=$SHARED/dyn38/$FD
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; export TC; NP=$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)
[ "$NP" = "${NP_WANT:-e5015ac1c00ecc25}" ] || { echo "status=NO-CHECK reason=nextpnr-$NP-is-not-${NP_WANT:-e5015ac1c00ecc25} kernel=$K arm=$ARM seed=$S" | tee "$O/result.txt"; exit 1; }
( cd "$SHARED/dyn38" && grep " $FD/" "$R/research/data/dynbuf/front_manifest.sha256" | sha256sum -c --quiet - ) > "$O/manifest.log" 2>&1 \
  || { echo "status=FRONT-DIFFERS kernel=$K arm=$ARM seed=$S" | tee "$O/result.txt"; exit 1; }
R=$R "$R/research/tools/dynbuf/route_arm.sh" "$F" "$K" "$O/$ARM" "$S" > "$O/row.tsv" 2> "$O/route.err"
if grep -qP "^$K\t$S\t" "$O/row.tsv"; then echo "status=OK arm=$ARM $(tail -1 "$O/row.tsv")" | tee "$O/result.txt"
else echo "status=FAILED kernel=$K arm=$ARM seed=$S $(tail -1 "$O/row.tsv")" | tee "$O/result.txt"; fi
