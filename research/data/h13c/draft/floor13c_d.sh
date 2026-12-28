#!/bin/bash
#CLUSTER array=1-ROWS_D cores=2 mem=16G time=100
# DRAFT by helper h13c of cluster-research-34200543-1 (2026-12-24/25).  NOT FILED.  Start-tested locally, end to end,
# on one row (2026-12-25T00:01Z) with a stub in place of the request body that linked h13c's own FASM-EQUAL rebuild of that
# route: share_test_1 s2 status=OK, and this body -> collect.py -> agg.py gave F 14014.0 ns, time 24221.2, 1.728 =
# h13c's local row.  The real bodies ran locally with KEEP_BUILD=1 on 58+ routes, every one FASM-EQUAL to the farm
# (keep/logs/dyn_rebuild.log), and are unchanged at origin/claude/research.
# PROGRAM 13 (c), the logic floor, both sides: Dynamatic's half.  One row = one held-out route (seeds 2-5) of a kernel's
# Dynamatic pick (research/data/dynbuf/review1k/loops.tsv), rebuilt with the very request body that routed it
# (dynbuf_pickb / dynbuf_picka / dynbuf_omc, KEEP_BUILD=1), required FASM-EQUAL to the farm's fasm_md5, then
# research/tools/h13c/floor.py dyn on the kept build; checks A / C / tokens in floor.py, B and D (every arc <= the
# route's dyn_sta sta_smax) in the collector.  The build is deleted after the floor.
# ROWS: research/data/h13c/routes_d.tsv (n kernel seed request task fasm12 front) holds only the routes h13c did not
# floor locally (mkroutes.py --skip-local), dynbuf_picka rows last.  FILE AS TWO REQUESTS with this body: floor13c_d
# array=1-ROWS_X (16G) and floor13c_d8 array=ROWS_PICKA (mem=32G, as dynbuf_picka ran); ranges as for floor13c_o.
# TIME: 100 = dynbuf_pickb max 1880 s over 192 tasks, x 3 (h13c's local rebuilds 52-576 s on 2 cores).
# NEEDS AT FILING (keep/h13c_repo.patch): research/tools/h13c/floor.py, research/data/h13c/routes_d.tsv and
# freq.sha256; $SHARED/dyn38/milp_in/<k>@<front>/freq_vec.csv (checked against that sha256).
NAME=floor13c_d
set -uo pipefail
export LC_ALL=C
RT=research/data/h13c/routes_d.tsv
fail() { echo "status=FLOW-FAILED reason=$1" > "$OUT/result.txt"; cat "$OUT/result.txt"; exit 0; }
IFS=$'\t' read -r _ K S RQ T FM FR < <(grep -v '^#' "$RT" | awk -F'\t' -v n="$TASK" '$1 == n')
[ -n "${K:-}" ] || fail "no-route-$TASK"
FQ=$SHARED/dyn38/milp_in/$K@$FR/freq_vec.csv
[ -s "$FQ" ] || fail "no-freq-$K@$FR"
( grep -F "  $K@$FR/freq_vec.csv" research/data/h13c/freq.sha256 | (cd $SHARED/dyn38/milp_in && sha256sum -c --quiet) ) || fail "freq-sha256"
B=$OUT/build; mkdir -p "$B"
( TASK=$T OUT=$B KEEP_BUILD=1 bash research/cluster/requests/$RQ.sh ) > "$OUT/route.log" 2>&1
grep -q "fasm_md5=$FM" "$B/result.txt" || fail "fasm-not-farm-$FM($(grep -o 'fasm_md5=[^ ]*' "$B/result.txt"))"
D=$B/dyn38/${K}_s$S
DYN_STA_DIR=research/tools/suite MAXPLUS_DIR=research/tools/eventgraph python3 research/tools/h13c/floor.py dyn \
  --sdf $D/gls/xray_sta.sdf --json $D/route/dynsil_top_routed.json --yjson $D/route/dynsil_top.json \
  --vtop $D/v/$K.v --mlir $D/export.mlir --freq "$FQ" --out "$OUT/floor.json" > "$OUT/floor.txt" 2>&1 || fail "floor.py"
P=$(grep -o 'sta_so_crpr_u=[^ ]*' "$B/result.txt"); SM=$(grep -o ' sta_smax=[^ ]*' "$B/result.txt" | tr -d ' ')
NP=$(grep -o 'nextpnr=[^ ]*' "$B/result.txt")
echo "status=OK side=dyn kernel=$K seed=$S request=$RQ/$T fasm_md5=$FM $NP $P $SM $(grep '^loop' "$OUT/floor.txt" | \
  sed 's/^loop header \([0-9]*\).* execs \([0-9]*\): F_iter \([0-9]*\) ps (\([A-Z-]*\).*check_A \([A-Z]*\) check_C \([A-Z]*\).*/L\1=\3x\2:\4:A\5:C\6/' | tr '\n' ' ')" > "$OUT/result.txt"
rm -rf "$B/dyn38" "$B"/runs* 2>/dev/null
cat "$OUT/result.txt"
# COLLECT: research/tools/h13c/collect.py (agg.py rows, time = gapbreak pick_cycles x the route's sta_so_crpr_u), then
# research/tools/h13c/agg.py with h13c's local rows (keep/routes_in.tsv) -- see collect.py's docstring.
