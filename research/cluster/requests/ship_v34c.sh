#!/bin/bash
#CLUSTER array=1-21 cores=2 mem=16G time=240
# ship_v34c (DRAFT by helper board80, 2026-12-25; NOT FILED: research files it with research/data/suite/board/v34c/ and the
# two tools patch, keep/requests_NOT_FILED/README.txt): the judged bits of the 168 x2 / p8 / u4 routes the re-based table
# REPORTS for ours under flow v34.1c (the v34c re-run: rule code f21ecea3e632, flow code c8694ee0c33b, nextpnr m13
# 9bddef0ae9102339), rebuilt each at its own BUILD (31767cc1c3; v34c3's at 99c53e1ce5) and shipped as text, for BOARD-QUEUE
# item 80. The 28 u8 routes are ship_v34cx8 (the same body, 4 rows per task, 32G). Nothing is judged here.
# Rows: research/data/suite/board/v34c/ship_v34c_list.txt (task<TAB>route, 8 per task); specs src/K_sS.spec
# (research/tools/suite/mk_v34_specs.py from each route's farm task, emission-checked, pinned by pin_spec.py).
# START TEST (helper board80, 2026-12-25 12:50-12:56Z, this body in a fresh worktree at 98ec5b0f1e + item 80's files, scratch SHARED
#   with only npnr / research_tc linked (empty rcache), TC=m13 9bddef0ae9102339 toolchain.sh rc 0, JOBS=2, the list cut to one row):
#   TASK=4 test_memory_12_s2 (x2, BUILD 31767cc1c3): SHIPPED BITCFG db73d847, sdf 4f2d618b + trimmed fasm f60b9417 = the farm row
#   (v34c2_s/17), 194 s, max RSS 1.8 GB. Re-run with the row on $SHARED: '(resumed from $SHARED ...)', the same .b64. NEG: the
#   spec's FASM one digit off -> 'NOT SHIPPED (rebuild: ... trimmed fasm f60b9417, not f60b9418 ...)', 0 of 1, no .b64 (119 s).
#   Sizing: 8 rows x ~3-10 min (the v32 ship's x2 mean was 987 s under the Python sizer; m13's in-process round is faster):
#   time 240 = ~3x a task of 8 slow rows. mem 16G (memory: rebuilds need 16G), though the start test peaked at 1.8 GB.
# PREDICTION (helper board80, before any ship result): 168 / 168 SHIPPED at the spec's sdf AND trimmed fasm (helpers h13b /
# h13c rebuilt ~50 v34 farm routes byte-exact with board_rebuild.sh at their BUILD, m11 / m13); a NOT SHIPPED row is a
# rebuild that missed the judged route (its rebuild.txt says how) and goes to LEFT_OUT.tsv, never to the board.
RQ=ship_v34c
set -uo pipefail
# --- the body (the same in ship_v34c.sh and ship_v34cx8.sh; only RQ and the header differ) ---
# Task T ships the routes the list gives task T ("T<TAB>K_sS" lines): for each, research/tools/suite/ship_bit.sh on
# research/data/suite/board/v34c/src/K_sS.spec into $OUT/K_sS/ (rebuild.txt, ship.txt, K_sS.bit.xz.b64, ship_status.txt):
# board_rebuild.sh with the spec's BUILD code (a code-only worktree at BUILD under $RUNS/bq/src), its PIN checked (the
# MLIR / start sizes / trims), INPLACE=1 (nextpnr m13's sizer), the spec's sdf AND trimmed fasm required (the farm's v34c
# result line), every recorded trim applied; a mismatch is that row's "NOT SHIPPED (...)", never bits.
# Resume (a preempted task starts again from the top): every finished row's OUT dir is copied to
# $SHARED/ship80/$RQ/K_sS/ (by rename) and a restarted task takes it back instead of rebuilding; the copies go when the
# task's last row is done.
export TC=$SHARED/npnr/tc/m13 BD_NPNR_REQUIRE=a21
D=research/data/suite/board/v34c; L=$D/${RQ}_list.txt; ST=$SHARED/ship80/$RQ
NP=$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" 2>/dev/null | cut -c1-16)
[ "$NP" = 9bddef0ae9102339 ] || { echo "$RQ task $TASK: npnr m13 is not 9bddef0ae9102339 (${NP:-missing}): nothing built" | tee "$OUT/task.txt"; exit 0; }
cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "$RQ task $TASK: toolchain.sh FAILED on npnr m13: nothing built" | tee "$OUT/task.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL PART MLIR_OVERRIDE
mapfile -t ROWS < <(awk -F'\t' -v t="$TASK" '!/^#/ && $1 == t {print $2}' "$L")
[ ${#ROWS[@]} -gt 0 ] || { echo "$RQ task $TASK: no rows in $L" | tee "$OUT/task.txt"; exit 0; }
echo "$RQ task $TASK: ${#ROWS[@]} rows (${ROWS[*]}) at tree $(git rev-parse --short=10 HEAD), nextpnr $NP, $(date -u +%FT%TZ)" > "$OUT/task.txt"
mkdir -p "$ST"; ns=0
for n in "${ROWS[@]}"; do
  O=$OUT/$n; S=$D/src/$n.spec; t0=$(date +%s)
  if grep -qs ' SHIPPED BITCFG ' "$ST/$n/ship_status.txt" && [ -s "$ST/$n/ship.txt" ]; then
    rm -rf "$O"; cp -r "$ST/$n" "$O"; how="(resumed from \$SHARED: shipped by an earlier start of this task)"
  else
    rm -rf "$O"; mkdir -p "$O"
    PNR_TIMEOUT=10800 BQ_RUNS=$RUNS/bq BQ_LANE=bq research/tools/suite/ship_bit.sh "$S" "$O" > "$O/ship_line.txt" 2>&1 < /dev/null
    how="($(( $(date +%s) - t0 )) s)"
    if grep -q ' SHIPPED BITCFG ' "$O/ship_status.txt" 2>/dev/null; then
      rm -rf "$ST/.$n.tmp"; cp -r "$O" "$ST/.$n.tmp" && rm -rf "$ST/$n" && mv "$ST/.$n.tmp" "$ST/$n"
    fi
    K=$(sed -n 's/^K=//p' "$S"); SD=$(sed -n 's/^SEED=//p' "$S")
    rm -rf "$RUNS/bq/hw/bq_${K}_$SD" "$RUNS/bq/r/bq_${K}_$SD" "$RUNS/bq/sizer/bq_${K}_$SD"   # keep the BUILD worktree for the next row
  fi
  grep -q ' SHIPPED BITCFG ' "$O/ship_status.txt" 2>/dev/null && ns=$((ns + 1))
  echo "$n :: $(tail -1 "$O/ship_status.txt" 2>/dev/null || tail -1 "$O/ship_line.txt") $how" >> "$OUT/task.txt"
done
echo "$RQ task $TASK: $ns of ${#ROWS[@]} SHIPPED, $(date -u +%FT%TZ)" >> "$OUT/task.txt"
for n in "${ROWS[@]}"; do rm -rf "$ST/$n"; done
rm -rf "$RUNS/bq"; git worktree prune
exit 0
