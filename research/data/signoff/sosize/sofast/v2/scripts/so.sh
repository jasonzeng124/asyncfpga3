#!/usr/bin/env bash
# so.sh NAME HWDIR K SPEC XRAY OUT [CORNERS] -- the corner sign-off (research/tools/signoff_audit.py of the after tree,
# e755f19a1d + sosize.patch) on one route at SLOW and/or FAST, as signoff_verdict.sh (sosize v3) and size_step.sh call it:
# the same knobs and defaults (BD_SKEW_MUXN=1 BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_SKEW_STEER_SELF=1
# CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1) with the spec's ENV (the flow's knobs, CA_JOBS=1), one corner per call.
set -uo pipefail
R=${SO_R:-/tmp/bot/tmp/wt_sofast_p}; n=$1 HW=$2 K=$3 SPEC=$4 XS=$(readlink -f "$5"); mkdir -p "$6"; O=$(cd "$6" && pwd); CORNERS=${7:-slow fast}
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/sof_tmp COLUMNS=1000
XE=$(sed -n 's/^ENV=//p' "$SPEC" | head -1 | sed 's/CA_JOBS=[0-9]*/CA_JOBS=1/')
mkdir -p "$O/route/pnr"; ln -sfn "$HW/${K}_bench_gen_routed.json" "$O/route/pnr/soak_routed.json"
cd "$R"
for c in $CORNERS; do
  rm -rf "$O/$c"
  env $XE BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 \
      BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
    /usr/bin/time -o "$O/$c.time" -f "%e s wall %U+%S cpu %M KB" python3 "$R/research/tools/signoff_audit.py" "$O/route" --out "$O/$c" \
      --corners "$c" --xray "$XS" --jobs 1 --prjxray "$TC/openxc7-src/prjxray" > "$O/$c.log" 2>&1
  echo "$n so $c rc $? $(cat $O/$c.time) | $(grep -h "^$c:" $O/$c/summary.txt 2>/dev/null | cut -c1-200)"
done
