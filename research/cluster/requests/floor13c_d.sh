#!/bin/bash
#CLUSTER array=1-60 cores=2 mem=16G time=100
# FILED by main (cluster-research-34200543-1), 2026-12-25: helper h13c's floor13c_d.sh (research/data/h13c/draft/), rows 1-60 of routes_d.tsv (dynbuf_pickb / dynbuf_omc).
# Why: PROGRAM 13 (c) suite-wide. h13c floored 20 of the 36 table kernels locally (research/data/h13c/README.md); these
# rows are the other 16 kernels' 64 routes a side. PREDICTION (2026-12-25T06:41:30Z, before any row and before the start
# tests finished): research/data/h13c/PREDICTION_floor13c.txt.
# CHANGED FROM THE DRAFT by main after its start test: floor.py reads the unpatched research/tools/suite/dyn_sta.py from
# git. The pick body run inside this one applies research/data/static/patches/dynsta/dyn_sta.patch to the checkout, and with
# the patched parser floor.py stopped on every row (the draft's start test used a stub in place of the body).
# START TEST (main, 2026-12-25 06:50-06:59Z, fresh worktree at a0e0c0e7174 + these request files; JOBS=2, 2 CPUs):
#   task 1 (binary_search s2, dynbuf_pickb/9): FASM-EQUAL af005ccd2e67, status OK, 1:46 wall;
#   task 49 (twoloops s2, dynbuf_omc/327): FASM-EQUAL 445140a7feb2, status OK, 3:21;
#   task 61 (xorshift s2, dynbuf_picka/5, the d8 part): FASM-EQUAL a6fe0d9fee5a, status OK, 4:08;
#   reference row (test-only routes line: h13c's local Dynamatic memsum s2, dynbuf_pickb/125, with its freq hash added in
#     the test copy): floor.txt byte-identical to research/data/h13c/out/dyn_memsum_s2.txt, the JSON equal but for the
#     build paths inside yosys cell names and list order.
# DRAFT by helper h13c of cluster-research-34200543-1 (2026-12-24/25).  (Filed as above.)  Start-tested locally, end to end,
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
# The dynbuf pick bodies apply research/data/static/patches/dynsta/*.patch to their checkout, dyn_sta.py's among them (a 5-value
# parse_sdf with clock arguments). floor.py reads the unpatched parser from git, the one h13c's 160 local floors used
# (main's start test, 2026-12-25: with the patched one, floor.py stops on the unpack).
mkdir -p "$OUT/dsta" && git show HEAD:research/tools/suite/dyn_sta.py > "$OUT/dsta/dyn_sta.py" || fail "dyn_sta-unpatched"
DYN_STA_DIR="$OUT/dsta" MAXPLUS_DIR=research/tools/eventgraph python3 research/tools/h13c/floor.py dyn \
  --sdf $D/gls/xray_sta.sdf --json $D/route/dynsil_top_routed.json --yjson $D/route/dynsil_top.json \
  --vtop $D/v/$K.v --mlir $D/export.mlir --freq "$FQ" --out "$OUT/floor.json" > "$OUT/floor.txt" 2>&1 || fail "floor.py"
P=$(grep -o 'sta_so_crpr_u=[^ ]*' "$B/result.txt"); SM=$(grep -o ' sta_smax=[^ ]*' "$B/result.txt" | tr -d ' ')
NP=$(grep -o 'nextpnr=[^ ]*' "$B/result.txt")
echo "status=OK side=dyn kernel=$K seed=$S request=$RQ/$T fasm_md5=$FM $NP $P $SM $(grep '^loop' "$OUT/floor.txt" | \
  sed 's/^loop header \([0-9]*\).* execs \([0-9]*\): F_iter \([0-9]*\) ps (\([A-Z-]*\).*check_A \([A-Z]*\) check_C \([A-Z]*\).*/L\1=\3x\2:\4:A\5:C\6/' | tr '\n' ' ')" > "$OUT/result.txt"
rm -rf "$B/dyn38" "$B"/runs* "$OUT/dsta" 2>/dev/null
cat "$OUT/result.txt"
# COLLECT: research/tools/h13c/collect.py (agg.py rows, time = gapbreak pick_cycles x the route's sta_so_crpr_u), then
# research/tools/h13c/agg.py with h13c's local rows (keep/routes_in.tsv) -- see collect.py's docstring.
