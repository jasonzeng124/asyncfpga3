#!/bin/bash
#CLUSTER array=1-52 cores=2 mem=16G time=720
# FILED by main (cluster-research-34200543-1), 2026-12-25: helper h13c's floor13c_o.sh (research/data/h13c/draft/), rows 1-52 of routes_o.tsv (x2 / p8 / u4).
# Why: PROGRAM 13 (c) suite-wide. h13c floored 20 of the 36 table kernels locally (research/data/h13c/README.md); these
# rows are the other 16 kernels' 64 routes a side. PREDICTION (2026-12-25T06:41:30Z, before any row and before the start
# tests finished): research/data/h13c/PREDICTION_floor13c.txt.
# CHANGED FROM THE DRAFT by main after its start test:
#   (1) floor.py reads the unpatched research/tools/suite/dyn_sta.py from git (the pick bodies patch the checkout's copy);
#   (2) a cached route is used only if its r/xray.sdf was made under h13c's xray_delay code 2f18dd69f8c8c578; else
#       board_rebuild.sh makes it again and updates the entry; the entry is picked by the route's own nextpnr;
#   (3) time 720, not 240: if_loop_3 s1's own v34 route took 14637 s at it 0 (one route), x 3 > 720.
# START TEST (main, 2026-12-25 06:50-07:07Z, fresh worktree at a0e0c0e7174 + these request files; TC check rc 0 on npnr_a21
# e5015ac1c00ecc25 and m11 2dc4edc13efbf58f; TMPDIR on /tmp/bot/tmp; JOBS=2, 2 CPUs each):
#   task 18 (if_loop_1 x2 s2, a21, not cached): board_rebuild "OK -- sdf a907f27f", entry filled under 2f18dd69, status OK,
#     L1 F_iter 9204 x 450, A / C PASS, 16:52 wall;
#   task 34 (bit_count p8 s3, m11): the entry under the patched code (eeb21bffcc0dd69f, from the draft's first test) went
#     through board_rebuild -> "r/xray.sdf made again here ... entry updated", status OK, 1:32 wall;
#   reference row (test-only routes line: h13c's local ours varshift s2 u4, cached): floor.txt and floor_meas.txt
#     byte-identical to research/data/h13c/out/ours_varshift_s2{,_meas}.txt, the JSON equal but for paths and list order;
#   task 61 (fibcall u8 s2, m11): 300-s smoke, past the code / TC checks into board_rebuild's build, no FLOW-FAILED.
# DRAFT by helper h13c of cluster-research-34200543-1 (2026-12-24/25).  (Filed as above.)  Start-tested locally, end to end,
# on one row whose route was already cached (2026-12-25T00:01Z, a pseudo-checkout = the patch's files + research/tools/{suite,
# eventgraph} + cloud/fixtures + research/data/{v34,gapbreak}): single_loop s4 status=OK in 21 s, and this body ->
# collect.py -> agg.py gave F 3606.7 ns, time 32592.3, 9.037 = h13c's local row.  Its rebuild branch is the same
# board_rebuild.sh call h13c ran locally on the specs mkspec.sh makes (every one "OK -- sdf <the table's>").
# PROGRAM 13 (c), the logic floor, both sides: our half.  One row = one v34.1b table route (kernel_table in_best x its
# ours_seeds): taken from $SHARED/rcache if cached, else rebuilt byte for byte by research/tools/suite/board_rebuild.sh
# from its spec (research/data/h13c/spec/, made by h13c's mkroutes.py through mkspec.sh = benchfall's mkspec.sh:
# INPLACE=1, BUILD = the farm task's checkout, SDF / FASM = the table's; board_rebuild refuses any other sdf and fills
# $SHARED/rcache), with the route's own nextpnr (checked by fingerprint); then research/tools/h13c/floor.py ours at
# SLOW_MAX (band 1.0: the floor) and at the measured band (0.2305, CARRY4 0.365, F7 0.32, RAMB 0.30, FF 0.40) with the
# route's event-graph cycle (28 of 36 kernels have one) for the split; checks A / C / tokens in floor.py, B (F <= time)
# in the collector.
# ROWS: research/data/h13c/routes_o.tsv (n kernel seed form spec cyc freq nextpnr) holds only the routes h13c did not
# floor locally (mkroutes.py --skip-local), u8 rows last.  FILE AS TWO REQUESTS with this body: floor13c_o
# array=1-ROWS_X (16G, time=240) and floor13c_o8 array=ROWS_U8 (mem=32G, time=720: an INPLACE sizer OOM silently gives
# another sdf -- board_rebuild refuses it, but the row is lost).  The row ranges are printed by mkroutes.py and listed
# in keep/REPORT's "what the main session must do".
# TIME (draft: 240; filed: 720, see above): bqfill_v28's one-spec INPLACE rebuilds max 4511 s; h13c's local x2 rebuilds
# 22-39 min on 2 cores; u8: no one-spec u8 rebuild history.
# NEEDS AT FILING (keep/h13c_repo.patch): research/tools/h13c/floor.py, research/data/h13c/ (routes_o.tsv, spec/, cyc/,
# freq/, freq.sha256); $SHARED/npnr/tc/m11 and $SHARED/research_tc/npnr_a21.
NAME=floor13c_o
set -uo pipefail
export LC_ALL=C COLUMNS=1000
RT=research/data/h13c/routes_o.tsv
fail() { echo "status=FLOW-FAILED reason=$1" > "$OUT/result.txt"; cat "$OUT/result.txt"; exit 0; }
IFS=$'\t' read -r _ K S F SP CY FQ NP < <(grep -v '^#' "$RT" | awk -F'\t' -v n="$TASK" '$1 == n')
[ -n "${K:-}" ] || fail "no-route-$TASK"
grep -F "  $FQ" research/data/h13c/freq.sha256 | sha256sum -c --quiet || fail "freq-sha256-$FQ"
# the nextpnr the table route was built with (v34_routes.tsv nextpnr), checked by fingerprint before the build
case $NP in e5015ac1c00ecc25) export TC=$SHARED/research_tc/npnr_a21;; 2dc4edc13efbf58f) export TC=$SHARED/npnr/tc/m11;; *) fail "unknown-nextpnr-$NP";; esac
[ "$(sha256sum $TC/openxc7/bin/nextpnr-xilinx | cut -c1-16)" = "$NP" ] || fail "tc-not-$NP"
export BD_NPNR_REQUIRE=a21 BQ_RUNS=$RUNS/bq BQ_LANE=f13 TMPDIR=${TMPDIR:-/tmp}
SD=$(sed -n 's/^SDF=//p' "$SP"); FA=$(sed -n 's/^FASM=//p' "$SP")
# r/xray.sdf must come from h13c's xray_delay code (cells/gls/fid/*.py md5 2f18dd69f8c8c578: all 80 local ours floors'
# entries, and this filing head's). An entry made under other code (main's start test, 2026-12-25: a pick body's
# xray_delay.patch in a shared worktree filled bit_count s3's under eeb21bffcc0dd69f) goes through board_rebuild.sh, which
# makes r/xray.sdf again here and updates the entry; a route still under other code is refused.
XT=$(cat cells/gls/fid/*.py | md5sum | cut -c1-16)
[ "$XT" = 2f18dd69f8c8c578 ] || fail "fid-code-$XT-not-h13c-2f18dd69f8c8c578"
rc() { ls $SHARED/rcache | grep "^o_${K}_s[0-9]*_${SD}_${FA}_${NP:0:8}_.*\.rc$" | head -1; }
xt() { zstd -dc "$SHARED/rcache/$1" | tar -xO r/xray_tool.txt 2> /dev/null | head -1 | cut -c1-16; }
RC=$(rc)
if [ -z "$RC" ] || [ "$(xt "$RC")" != "$XT" ]; then   # not cached, or cached under other xray code: board_rebuild (it refuses any sdf but the table's)
  echo "rcache before: ${RC:-none} xray code ${RC:+$(xt "$RC")}" > "$OUT/rcache.txt"
  research/tools/suite/board_rebuild.sh "$SP" > "$OUT/rebuild.log" 2>&1 || fail "board_rebuild($(tail -1 "$OUT/rebuild.log" | cut -c1-80))"
  RC=$(rc)
fi
[ -n "$RC" ] || fail "no-rcache-entry"
[ "$(xt "$RC")" = "$XT" ] || fail "rcache-xray-code-$(xt "$RC")-not-$XT"
W=$RUNS/rc; mkdir -p $W; zstd -dc $SHARED/rcache/$RC | tar -x -C $W MANIFEST.json hw/${K}_bench_gen_routed.json r/xray.sdf
NPNR=$(sha256sum $TC/openxc7/bin/nextpnr-xilinx | cut -c1-16)
CA=(); [ "$CY" != - ] && CA=(--cyc "$CY")
M=$(sed -n 's/^MLIR=//p' "$SP"); [ "$M" = - ] && M=cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir
# The dynbuf pick bodies apply research/data/static/patches/dynsta/*.patch to their checkout, dyn_sta.py's among them (a 5-value
# parse_sdf with clock arguments). floor.py reads the unpatched parser from git, the one h13c's 160 local floors used
# (main's start test, 2026-12-25: with the patched one, floor.py stops on the unpack).
mkdir -p "$OUT/dsta" && git show HEAD:research/tools/suite/dyn_sta.py > "$OUT/dsta/dyn_sta.py" || fail "dyn_sta-unpatched"
for band in "" _meas; do       # floor.json (SLOW_MAX: the floor), floor_meas.json (measured band: the split)
  BA=(); [ "$band" = _meas ] && BA=(--band 0.2305 --cellband CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30)
  DYN_STA_DIR="$OUT/dsta" MAXPLUS_DIR=research/tools/eventgraph python3 research/tools/h13c/floor.py ours \
    --sdf $W/r/xray.sdf --json $W/hw/${K}_bench_gen_routed.json --mlir $M --freq "$FQ" "${CA[@]}" "${BA[@]}" \
    --out "$OUT/floor$band.json" > "$OUT/floor$band.txt" 2>&1 || fail "floor.py$band"
done
echo "status=OK side=ours kernel=$K seed=$S form=$F sdf=$SD fasm=$FA nextpnr=$NPNR rcache=$RC $(grep '^loop' "$OUT/floor.txt" | \
  sed 's/^loop header \([0-9]*\).* execs \([0-9]*\): F_iter \([0-9]*\) ps (\([A-Z-]*\).*check_A \([A-Z]*\) check_C \([A-Z]*\).*/L\1=\3x\2:\4:A\5:C\6/' | tr '\n' ' ')" > "$OUT/result.txt"
rm -rf $W $RUNS/bq "$OUT/dsta"
cat "$OUT/result.txt"
# COLLECT: research/tools/h13c/collect.py (agg.py rows from the results, time = the table route's kwin_smax_ps), then
# research/tools/h13c/agg.py with h13c's local rows (keep/routes_in.tsv) -- see collect.py's docstring.
