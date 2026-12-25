#!/bin/bash
#CLUSTER array=1-ROWS_O cores=2 mem=16G time=240
# DRAFT by helper h13c of cluster-research-34200543-1 (2026-12-24/25).  NOT FILED.  Start-tested locally, end to end,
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
# TIME: 240 = one-spec INPLACE rebuilds: bqfill_v28 max 4511 s over 106 tasks, x 3 (h13c's local x2 rebuilds 22-39 min
# on 2 cores); u8: 720, no one-spec u8 rebuild history.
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
rc() { ls $SHARED/rcache | grep "^o_${K}_s[0-9]*_${SD}_${FA}_.*\.rc$" | head -1; }
RC=$(rc)
if [ -z "$RC" ]; then     # not cached yet: rebuild it (board_rebuild refuses any sdf but the table's, then caches it)
  research/tools/suite/board_rebuild.sh "$SP" > "$OUT/rebuild.log" 2>&1 || fail "board_rebuild($(tail -1 "$OUT/rebuild.log" | cut -c1-80))"
  RC=$(rc)
fi
[ -n "$RC" ] || fail "no-rcache-entry"
W=$RUNS/rc; mkdir -p $W; zstd -dc $SHARED/rcache/$RC | tar -x -C $W MANIFEST.json hw/${K}_bench_gen_routed.json r/xray.sdf
NPNR=$(sha256sum $TC/openxc7/bin/nextpnr-xilinx | cut -c1-16)
CA=(); [ "$CY" != - ] && CA=(--cyc "$CY")
M=$(sed -n 's/^MLIR=//p' "$SP"); [ "$M" = - ] && M=cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir
for band in "" _meas; do       # floor.json (SLOW_MAX: the floor), floor_meas.json (measured band: the split)
  BA=(); [ "$band" = _meas ] && BA=(--band 0.2305 --cellband CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30)
  DYN_STA_DIR=research/tools/suite MAXPLUS_DIR=research/tools/eventgraph python3 research/tools/h13c/floor.py ours \
    --sdf $W/r/xray.sdf --json $W/hw/${K}_bench_gen_routed.json --mlir $M --freq "$FQ" "${CA[@]}" "${BA[@]}" \
    --out "$OUT/floor$band.json" > "$OUT/floor$band.txt" 2>&1 || fail "floor.py$band"
done
echo "status=OK side=ours kernel=$K seed=$S form=$F sdf=$SD fasm=$FA nextpnr=$NPNR rcache=$RC $(grep '^loop' "$OUT/floor.txt" | \
  sed 's/^loop header \([0-9]*\).* execs \([0-9]*\): F_iter \([0-9]*\) ps (\([A-Z-]*\).*check_A \([A-Z]*\) check_C \([A-Z]*\).*/L\1=\3x\2:\4:A\5:C\6/' | tr '\n' ' ')" > "$OUT/result.txt"
rm -rf $W $RUNS/bq
cat "$OUT/result.txt"
# COLLECT: research/tools/h13c/collect.py (agg.py rows from the results, time = the table route's kwin_smax_ps), then
# research/tools/h13c/agg.py with h13c's local rows (keep/routes_in.tsv) -- see collect.py's docstring.
