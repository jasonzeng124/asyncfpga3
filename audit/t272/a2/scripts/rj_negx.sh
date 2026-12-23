#!/bin/bash
# rj_negx.sh ID REQ TASK KIND -- NEG / control for row 6: the cache-copy re-judge (rj_one.sh cache) but with the entry's
# r/xray.sdf replaced by a modified copy of the HEAD-code file and stamped with this tree's xray code (so the hit keeps it):
#   KIND slowx15: every INTERCONNECT arc's third value (SLOW_MAX) x1.5 -> the verdict files must DIFFER (the comparison
#                 sees an xray.sdf change)
#   KIND fmax:    only the "/* FAST_MAX n */" comments changed (n -> 99999) -> identical verdict files mean the rule
#                 reads no FAST_MAX comment
set -uo pipefail
ID=$1 Q=$2 T=$3 KIND=$4
A=/tmp/bot/t272/a2; R=$A/rs; O=$A/out_rj/$ID
export TC=$SHARED/research_tc/npnr_a18 RUNS=$A/runs/$ID RCACHE_DIR=$A/rcache/$ID PATH=$A/shim:$PATH
rm -rf "$RUNS" "$RCACHE_DIR" "$O"; mkdir -p "$RUNS" "$RCACHE_DIR" "$O"
IFS=$'\t' read -r N ST K S F SPEC REF SRC MEM BAT PART < <(grep -v '^#' "$R/research/data/reaudit/routes_rj_${Q#rj_ship_}.tsv" | awk -F'\t' -v t="$T" '$1 == t')
cd "$R" || exit 1
KEY=$(python3 research/tools/rcache/rcache.py key-ours "$SPEC" 2>/dev/null | tail -1)
cp "$A/rcsrc/$KEY.rc" "$RCACHE_DIR/"
D=${K}_bench_gen; X=$RUNS/x; mkdir -p "$X"
python3 research/tools/rcache/rcache.py get "$KEY" "hw/=$X/hw/" > /dev/null 2>&1
PYTHONPATH=$TC/openxc7-src/prjxray python3 cells/gls/fid/xray_delay.py --routed "$X/hw/${D}_routed.json" --sdf "$X/hw/$D.sdf" --out "$X/head.sdf" > "$X/x.log" 2>&1
case $KIND in
  slowx15) python3 -I - "$X/head.sdf" "$X/mod.sdf" <<'PY'
import re, sys
s = open(sys.argv[1]).read()
s = re.sub(r"(\(INTERCONNECT\s+\S+\s+\S+\s+\((\d+):(\d+):)(\d+)\)", lambda m: "%s%d)" % (m.group(1), int(int(m.group(4)) * 1.5)), s)
open(sys.argv[2], "w").write(s)
PY
  ;;
  fmax) sed 's|/\* FAST_MAX -\?[0-9]* \*/|/* FAST_MAX 99999 */|g' "$X/head.sdf" > "$X/mod.sdf";;
esac
XT=$(cat cells/gls/fid/*.py | md5sum | cut -c1-16); echo "$XT" > "$X/stamp.txt"
python3 research/tools/rcache/rcache.py addfile "$KEY" "r/xray.sdf=$X/mod.sdf" "r/xray_tool.txt=$X/stamp.txt" > "$O/addfile.txt" 2>&1
{ echo "rj_negx $ID $Q/$T $K s$S $F kind $KIND: head.sdf $(md5sum < "$X/head.sdf" | cut -c1-12) mod.sdf $(md5sum < "$X/mod.sdf" | cut -c1-12) lines differing $(diff "$X/head.sdf" "$X/mod.sdf" | grep -c '^<')"; } > "$O/auditor_run.txt"
B=$(sed -n 's/^BUILD=//p' "$SPEC" | head -1)
[ -n "$B" ] && { mkdir -p "$RUNS/bq/src"; /usr/bin/git -C "$R" worktree add -q --detach "$RUNS/bq/src/rj" "$B" >> "$O/auditor_run.txt" 2>&1; }
research/tools/static/rejudge_static.sh "$R/$SPEC" "$O" "$REF" > "$O/rejudge_static.out" 2>&1
echo "consumed xray.sdf $(md5sum < "$RUNS/bq/r/bq_${K}_$S/xray.sdf" | cut -c1-12) (mod.sdf above)" >> "$O/auditor_run.txt"
rm -rf "$X/hw"
cat "$O/result.txt"
