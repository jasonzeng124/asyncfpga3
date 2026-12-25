#!/bin/bash
#CLUSTER array=1-7 cores=2 mem=32G time=240
# ship_v34cx8 (DRAFT by helper board80, 2026-12-25; NOT FILED): the u8 slice of ship_v34c -- the judged bits of the 28 u8
# routes the re-based table REPORTS for ours under flow v34.1c (countloop, fibcall, horner, quadrec, twoloops, xorshift
# s2-5 at BUILD 31767cc1c3; lfsrfind s2-5 at 99c53e1ce5), 4 rows per task (research/data/suite/board/v34c/
# ship_v34cx8_list.txt). mem 32G: x8 rebuilds OOM-killed the sizer at 16G (12-20, memory "rebuilds need 16G, x8 32G").
# The same body as ship_v34c.sh (its header says what it does).
# START TEST (helper board80, 2026-12-25 12:50-12:54Z, as ship_v34c's): TASK=3 cut to lfsrfind_s2 (u8, BUILD 99c53e1ce5):
#   SHIPPED BITCFG d2e9b070, sdf 9af3783b + trimmed fasm 146caa4d = the farm row (v34c3_x8/1), 229 s, max RSS 1.9 GB.
#   time 240 = ~3x 4 rows of the largest u8 routes (13k LUTs; h13b rebuilt countloop u8 in ~6 min each with m13).
# PREDICTION (helper board80, before any ship result): 28 / 28 SHIPPED at the spec's sdf AND trimmed fasm.
RQ=ship_v34cx8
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
