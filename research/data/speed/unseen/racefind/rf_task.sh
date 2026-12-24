#!/bin/bash
# rf_task.sh -- one route's landing check for race_find in-process (research/data/speed/unseen/racefind/: racefind.patch,
# research/tools/race_find.py + race_mc.py): OLD (this checkout) vs NEW (+ the patch) race_find, byte for byte (its
# stdout+stderr file, every spec file, the exit code), on EVERY input the flow feeds it on route TASK of
# research/data/speed/rule/rv3_routes.txt (ruleval_v3's 175 routes: the v30 headline's x2 / x4 / p8 and the u8m x8):
#   A. size_step.sh:39 (nextpnr's in-place sizer): the route is rebuilt by research/tools/suite/board_rebuild.sh, whose
#      build runs the sizer with the spec's ENV and THIS checkout's size_step.sh; every sizer round in which size_step.sh
#      ran race_find (its race.txt exists) is one input: that round's routed.json + arcs.tsv, as size_step.sh passed them.
#   B. auto_size.sh:685 (race_check): the route as built (untrimmed routed json, its nextpnr SDF) through xray_delay.py
#      --arcs, as race_check makes its arcs.tsv.
# Each input runs OLD, NEW with CA_JOBS=2 (the spec's ENV, as both call sites see it) and, on B, NEW with CA_JOBS=1 (the
# serial path), each with the call sites' arguments (N 20000, '> race.txt 2>&1') in the SAME directory (no path differs).
# On B also mscheck.py (next to this file): every one of the 20000 margins of each spec, OLD's race_mc.py vs NEW's, bit
# for bit (race.txt shows only rounded summaries of them): margins=SAME | DIFFERS (stops the landing) | FAILED (NO-CHECK).
# Also recorded, not part of the status: OLD's rerun against the sizer's own race.txt / specs (the flow's run).
# The rebuilt route is used whether or not its md5 is the spec's (old and new code read the same inputs; route=... says).
# Writes $OUT/rows.tsv (one line an input), $OUT/result.txt: status=SAME | DIFFERS (any byte: the landing stops) |
# NO-CHECK (no input, or no race on any input: listed). Local negative controls, NEW's race_mc.py changed: RF_NEGCTL=1
# draws from seed 12346, not 12345 (every margin moves: race.txt and margins must DIFFER); RF_NEGCTL=2 multiplies a wire's
# pip sum by 1/n instead of dividing it by n (the same draws; last bits move: margins must DIFFER, race.txt may not).
set -uo pipefail
P=research/data/speed/unseen/racefind/racefind.patch; PSHA=ff460aa3eabc3299
[ "$(sha256sum $P | cut -c1-16)" = "$PSHA" ] || { echo "status=FLOW-FAILED (racefind.patch sha256)" > "$OUT/result.txt"; exit 0; }
read -r SPEC TCN < <(sed -n "${TASK}p" research/data/speed/rule/rv3_routes.txt)
[ -n "${SPEC:-}" ] || { echo "status=FLOW-FAILED (no line $TASK in rv3_routes.txt)" > "$OUT/result.txt"; exit 0; }
[ "$TCN" = image ] || export TC=$SHARED/research_tc/$TCN
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 \
  || { echo "status=FLOW-FAILED (toolchain.sh, TC $TCN) spec=$SPEC" > "$OUT/result.txt"; exit 0; }
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1); WS=$(sed -n 's/^SDF=//p' "$SPEC" | head -1)
FXN=""; if [ ! -d build/frontend/$K ]; then   # as rv3_task.sh: a fresh checkout has no build/frontend
  mkdir -p build/frontend && cp -r cloud/fixtures/frontend/$K build/frontend/ || { echo "status=FLOW-FAILED (no fixture for $K)" > "$OUT/result.txt"; exit 0; }
  FXN=" (build/frontend/$K from cloud/fixtures)"; fi
OT=$(pwd); NT=$RUNS/new
rm -rf "$NT"; git worktree prune; git worktree add -q --detach "$NT" HEAD && ( cd "$NT" && git apply "$OT/$P" ) \
  || { echo "status=FLOW-FAILED (new tree: worktree or git apply)" > "$OUT/result.txt"; exit 0; }
NC=${RF_NEGCTL:-0}; M=$NT/research/tools/race_mc.py; m0=$(md5sum < "$M")   # the local negative controls (below)
[ "$NC" = 1 ] && sed -i 's/random.Random(12345)/random.Random(12346)/' "$M"
[ "$NC" = 2 ] && sed -i 's/f = sum(\[g\[j\] for j in pix\]) \/ len(pix)/f = sum([g[j] for j in pix]) * (1.0 \/ len(pix))/' "$M"
[ "$NC" != 0 ] && [ "$(md5sum < "$M")" = "$m0" ] && { echo "status=FLOW-FAILED (RF_NEGCTL=$NC changed nothing)" > "$OUT/result.txt"; exit 0; }
echo "rf task $TASK: $SPEC, TC $TCN ($(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)), old $(git rev-parse --short HEAD), new = + $P$FXN$([ "$NC" != 0 ] && echo " NEGCTL $NC")" > "$OUT/task.txt"
BQ=$RUNS/bq; N=bq_${K}_$S; D=${K}_bench_gen; H=$BQ/hw/$N; SDZ=$BQ/sizer/$N
if [ ! -s "$BQ/rebuild.rc" ]; then   # (a local rerun on the same RUNS reuses the rebuild)
  t0=$(date +%s); mkdir -p "$BQ"
  # --fresh: part A reads every round of nextpnr's sizer (race.txt / routed.json / arcs.tsv), which the routed-file cache
  # does not keep (research/tools/rcache/README.md)
  BQ_RUNS=$BQ BQ_LANE=rf research/tools/suite/board_rebuild.sh --fresh "$SPEC" > "$BQ/rebuild.txt" 2>&1 < /dev/null
  echo "$? $(( $(date +%s) - t0 ))" > "$BQ/rebuild.rc"
fi
cp "$BQ/rebuild.txt" "$OUT/" 2>/dev/null
sdf=$(md5sum < "$H/$D.sdf" 2>/dev/null | cut -c1-8)
RS=as-spec; grep -q "board_rebuild: $K seed $S OK" "$BQ/rebuild.txt" && [ "$sdf" = "$WS" ] \
  || RS="rebuilt(rc_$(cut -d' ' -f1 "$BQ/rebuild.rc")_sdf_${sdf:-none}_spec_$WS)"
# the inputs: name<TAB>routed json<TAB>arcs.tsv<TAB>the flow's own race dir (or -)
IN=$RUNS/rf_inputs.tsv; : > "$IN"
for r in $(find "$SDZ" -name race.txt 2>/dev/null | sort -V); do
  d=$(dirname "$r"); [ -s "$d/routed.json" ] && [ -s "$d/arcs.tsv" ] || { printf 'A:%s\tmissing\t-\t-\n' "${d#$SDZ/}" >> "$IN"; continue; }
  printf 'A:%s\t%s\t%s\t%s\n' "${d#$SDZ/}" "$d/routed.json" "$d/arcs.tsv" "$d" >> "$IN"
done
J=$H/${D}_routed.untrimmed.json; [ -s "$J" ] || J=$H/${D}_routed.json   # board_rebuild keeps the as-built json there
if [ -s "$J" ] && [ -s "$H/$D.sdf" ]; then
  mkdir -p "$RUNS/rc"
  PYTHONPATH=$TC/openxc7-src/prjxray python3 "$OT/cells/gls/fid/xray_delay.py" --routed "$J" --sdf "$H/$D.sdf" \
    --out "$RUNS/rc/xray.sdf" --arcs "$RUNS/rc/arcs.tsv" > "$RUNS/rc/xray.log" 2>&1 \
    && printf 'B:race_check\t%s\t%s\t-\n' "$J" "$RUNS/rc/arcs.tsv" >> "$IN" || printf 'B:race_check\tmissing\t-\t-\n' >> "$IN"
  rm -f "$RUNS/rc/xray.sdf"
else printf 'B:race_check\tmissing\t-\t-\n' >> "$IN"   # no as-built route: B not checked (NO-CHECK)
fi
W=$RUNS/rfw; TIMEFORMAT='%R %U %S'
arm() {   # arm TREE CA_JOBS JSON ARCS SAVE: race_find as the call sites run it, in $W; then moved to SAVE
  rm -rf "$W"; mkdir -p "$W"
  { time CA_JOBS=$2 python3 "$1/research/tools/race_find.py" "$3" "$4" "$W/specs" 20000 > "$W/race.txt" 2>&1 < /dev/null; echo $? > "$W/rc"; } 2> "$W/time"
  rm -rf "$5"; mv "$W" "$5"
}
same() {  # same DIR1 DIR2: race.txt, rc and every spec file byte for byte (and the same file names)
  cmp -s "$1/race.txt" "$2/race.txt" && cmp -s "$1/rc" "$2/rc" || return 1
  [ ! -e "$1/specs" ] && [ ! -e "$2/specs" ] && return 0
  diff -rq "$1/specs" "$2/specs" > /dev/null 2>&1
}
: > "$OUT/rows.tsv"; st=SAME; ni=0; nr=0; MS=-; msf=0
while IFS=$'\t' read -r nm js ar fl; do
  [ "$js" = missing ] && { printf '%s\tNO-INPUT\n' "$nm" >> "$OUT/rows.tsv"; st=NO-CHECK; continue; }
  ni=$((ni + 1)); X=$RUNS/rf/${nm//[:\/]/_}; mkdir -p "$X"
  arm "$OT" 2 "$js" "$ar" "$X/old"; arm "$NT" 2 "$js" "$ar" "$X/new"
  v=SAME; same "$X/old" "$X/new" || v=DIFFERS
  v1=-; if [ "${nm%%:*}" = B ]; then arm "$NT" 1 "$js" "$ar" "$X/new1"; v1=SAME; same "$X/old" "$X/new1" || v1=DIFFERS; fi
  ms=-; if [ "${nm%%:*}" = B ] && ls "$X"/old/specs/*.txt > /dev/null 2>&1; then
    python3 "$OT/research/data/speed/unseen/racefind/mscheck.py" "$OT/research/tools/race_mc.py" "$NT/research/tools/race_mc.py" \
      "$js" "$ar" 20000 "$X"/old/specs/*.txt > "$X/mscheck.txt" 2>&1 < /dev/null
    case "$(grep '^TOTAL' "$X/mscheck.txt")" in *" diff=0 "*) ms=SAME;; *" diff="*) ms=DIFFERS;; *) ms=FAILED;; esac
    msn=$(grep -o '^TOTAL specs=[0-9]* diff=[0-9]* points=[0-9]*' "$X/mscheck.txt" | cut -d' ' -f2-)
  fi
  fw=-; [ "$fl" != - ] && { fw=SAME; cmp -s "$X/old/race.txt" "$fl/race.txt" && diff -rq "$X/old/specs" "$fl/specs" > /dev/null 2>&1 || fw=DIFF; }
  races=$(grep -c ' link .*: corners ' "$X/old/race.txt"); skips=$(grep -c ': skipped (' "$X/old/race.txt")
  nsp=$(ls "$X/old/specs" 2>/dev/null | wc -l); nr=$((nr + races))
  printf '%s\t%s\tnew1=%s\tflow=%s\traces=%s\tskips=%s\tspecs=%s\trc=%s/%s\told=%s\tnew=%s\tnew1=%s\tmargins=%s\n' "$nm" "$v" \
    "$v1" "$fw" "$races" "$skips" "$nsp" "$(cat "$X/old/rc")" "$(cat "$X/new/rc")" "$(tr ' ' , < "$X/old/time")" \
    "$(tr ' ' , < "$X/new/time")" "$(tr ' ' , < "$X/new1/time" 2>/dev/null || echo -)" "$ms" >> "$OUT/rows.tsv"
  [ "$ms" = DIFFERS ] && { echo "== $nm margins (mscheck.py)"; grep -v '^SAME' "$X/mscheck.txt" | head -10; } >> "$OUT/diffs.txt"
  [ "$ms" = - ] || MS="$ms($msn)"; [ "$ms" = FAILED ] && msf=1; [ "$ms" = DIFFERS ] && st=DIFFERS
  for a in new new1; do [ -d "$X/$a" ] && ! same "$X/old" "$X/$a" && {
    echo "== $nm old vs $a"; diff "$X/old/race.txt" "$X/$a/race.txt" | head -20; diff -rq "$X/old/specs" "$X/$a/specs" | head -10; } >> "$OUT/diffs.txt"; done
  [ "$v" = DIFFERS ] || [ "$v1" = DIFFERS ] && st=DIFFERS
done < "$IN"
[ "$ni" = 0 ] && [ "$st" != DIFFERS ] && st=NO-CHECK
[ "$nr" = 0 ] && [ "$st" = SAME ] && st=NO-CHECK
[ "$msf" = 1 ] && [ "$st" = SAME ] && st=NO-CHECK
sum() { awk -F'\t' -v c="$1" '$1 !~ /NO-INPUT/ {split($c, a, "="); split(a[2], t, ","); w += t[1]; u += t[2] + t[3]} END {printf "%.1f/%.1f", u, w}' "$OUT/rows.tsv"; }
echo "status=$st K=$K S=$S route=$RS inputs=$ni races=$nr margins=$MS cpu/wall_old=$(sum 9) cpu/wall_new=$(sum 10) rebuild_s=$(cut -d' ' -f2 "$BQ/rebuild.rc")" > "$OUT/result.txt"
git worktree remove --force "$NT" 2>/dev/null; git worktree prune
exit 0
