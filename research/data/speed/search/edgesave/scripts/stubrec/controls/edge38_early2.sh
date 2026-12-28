#!/usr/bin/env bash
# edge38.sh BUILD_DIR OUT -- research/tools/dynsil/edge.sh's GLS edge for a build38.sh / gls38.sh image, with the
# same definitions, loop and STA columns, and fewer GLS runs (a run of digitdiv / digitsum costs 12 min):
#   STA (as edge.sh): research/tools/suite/dyn_sta.py on BUILD_DIR/gls/xray.sdf (the route's prjxray SDF) at
#     (a) dyn_corner.sh's `meas` (LUT / routing 0.2305, CARRY4 0.365, SELMUX2_1 0.32, FF at 0.2305: the headline's
#     column method) and (b) the GLS's band (the same + SLICE_FFX 0.40, RAMB18 0.30); nextpnr's own SDF (must equal
#     nextpnr's "Max frequency" period) and prjxray SLOW_MAX.
#   Ladder A (META_SEED 0): edge.sh's grid, STA(b) x {1.5 1.4 1.3 1.2 1.1 1.0, 0.98 .. 0.60 in 0.02, 0.55 0.50}, run
#     DYN38_J periods at a time from the top and stopped after the first batch with a failure (edge.sh ran the whole
#     grid). If 1.5 x STA fails (edge.sh: "no passing period"), 2.0 and 3.0 x STA are tried until one passes.
#   Refinement: edge.sh's definitions -- EDGE = the shortest tested period P such that every tested period >= P passed
#     at every META_SEED it ran with; FIRST_FAIL = the longest tested period below EDGE with a failure -- and edge.sh's
#     loop: per iteration the window (every 25 ps step strictly between FIRST_FAIL and EDGE, and EDGE) is fixed at the
#     start and run at META_SEED 0, then 1, then 2, until an iteration has nothing left to run. One saving: a step that
#     has failed at one META_SEED is not run at the later ones of that iteration (edge.sh runs all three).
#   Why this ends at edge.sh's EDGE / FIRST_FAIL: a step's verdict is the AND over its runs, so a failed step stays
#     failed whatever the skipped runs would say, and every iteration ends with edge.sh's pass / fail map on the steps
#     that matter, hence the same next window. Grid points below the first failing batch lie below FIRST_FAIL, which
#     only moves up, so they never enter a window. (A GLS run is deterministic in period and META_SEED.) What differs:
#     "passes below FIRST_FAIL" counts only the periods run; the loop may run 12 iterations (edge.sh: 8).
#   Negative controls: 0.5 x STA(b) must FAIL (run if the ladder stopped above it); judge38.py --flip J (J = calls / 2)
#     on EDGE's META_SEED 0 run must FAIL exactly one call.
# DYN38_RESUME=1 keeps OUT/sweep/ (a task restarted from the top re-runs only what is missing).
# Writes OUT/{sta.txt, sweep/, edge.txt}; edge.txt's last line is one TSV row:
#   kernel seed nextpnr_ps sta_nextpnr_sdf_ps sta_slowmax_ps sta_meas_dyncorner_ps sta_meas_gls_ps edge_ps first_fail_ps
#   edge/sta_meas_gls calls nonmonotone_passes negctl flipctl runs sim_wall_s cycles_sum
set -uo pipefail
B=$(cd "$1" && pwd); mkdir -p "$2"; O=$(cd "$2" && pwd)
R=$(cd "$(dirname "$0")/../../.." && pwd); D=$R/research/tools/dyn38; STA=$R/research/tools/suite/dyn_sta.py
J=${DYN38_J:-4}
K=$(grep -oP '^\w+(?= seed)' "$B/route/route.txt"); S=$(grep -oP 'seed \K\d+' "$B/route/route.txt")
F=$(grep -oP "(?<=Max frequency for clock 'clk': )[0-9.]+" "$B/route/pnr.log" | tail -1)
pn=$(python3 -c "print('%.1f' % (1e6 / $F))")
sn=$(python3 "$STA" "$B/route/dynsil_top.sdf" --band 1 --paths 0 | grep -oP '(?<=period_ps )\S+')
sm=$(python3 "$STA" "$B/gls/xray.sdf" --band 1 --paths 0 | grep -oP '(?<=period_ps )\S+')
ma=$(python3 "$STA" "$B/gls/xray.sdf" --band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32 --paths 0 | grep -oP '(?<=period_ps )\S+')
python3 "$STA" "$B/gls/xray.sdf" --band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30 \
    --paths 1 --json "$O/sta_meas_gls.json" > "$O/sta.txt"
mb=$(grep -oP '(?<=period_ps )\S+' "$O/sta.txt" | head -1)
echo "nextpnr $pn ps; dyn_sta: nextpnr SDF $sn, prjxray SLOW_MAX $sm, meas (dyn_corner) $ma, meas (GLS band) $mb" | tee -a "$O/sta.txt"
per() { python3 -c "import sys; s = $mb; print(' '.join(str(int(round(s * float(x) / 10.0)) * 10) for x in sys.argv[1:]))" "$@"; }
A=$(per 1.5 1.4 1.3 1.2 1.1 1.0 $(python3 -c "print(' '.join('%.2f' % (0.98 - 0.02 * i) for i in range(20)))") 0.55 0.50)
NEG=$(per 0.50)
if [ "${DYN38_RESUME:-0}" != 1 ]; then rm -rf "$O/sweep"; fi
mkdir -p "$O/sweep"; touch "$O/sweep/sweep.tsv"
untested() {   # periods (args) not yet run at META_SEED $1
  local ms=$1; shift
  for p in "$@"; do awk -v p="$p" -v m="$ms" '$1 == p && $2 == m {f = 1} END {exit !f}' "$O/sweep/sweep.tsv" || echo "$p"; done
}
failed_any() {  # any FAIL (at any META_SEED) among the periods given
  local p; for p in "$@"; do awk -v p="$p" '$1 == p && $3 != "PASS" {f = 1} END {exit !f}' "$O/sweep/sweep.tsv" && return 0; done; return 1
}
not_failed() {  # the periods given with no FAIL yet
  local p; for p in "$@"; do failed_any "$p" || echo "$p"; done
}
sw() { DYN38_META_SEED=$1 DYN38_J=$J "$D/sweep38.sh" "$B" "$O/sweep" "${@:2}" > /dev/null; }
edge_of() {   # sweep.tsv -> "edge first_fail nonmono list" (edge.sh's definition)
  python3 - "$O/sweep/sweep.tsv" <<'PY'
import sys, collections
ok = collections.defaultdict(lambda: True)
for ln in open(sys.argv[1]):
    f = ln.split("\t")
    ok[int(f[0])] &= (f[2] == "PASS")
ps = sorted(ok, reverse=True)
edge, ff = None, None
for p in ps:
    if ok[p]:
        edge = p
    else:
        ff = p
        break
nonmono = [p for p in ps if ff is not None and p < ff and ok[p]]
print(edge if edge is not None else "NA", ff if ff is not None else "NA", len(nonmono), ",".join(map(str, nonmono)) or "-")
PY
}
# ladder A, top-down, stopped after the first batch with a failure
set -- $A
while [ $# -gt 0 ]; do
  batch=(); for i in $(seq 1 "$J"); do [ $# -gt 0 ] && { batch+=("$1"); shift; }; done
  u=$(untested 0 "${batch[@]}" | tr '\n' ' '); [ -n "${u// /}" ] && sw 0 $u
  failed_any "${batch[@]}" && break
done
read -r eA fA _ _ < <(edge_of)
if [ "$eA" = NA ]; then
  for x in 2.0 3.0; do p=$(per $x); sw 0 $(untested 0 "$p"); failed_any "$p" || break; done
  read -r eA fA _ _ < <(edge_of)
fi
[ "$eA" = NA ] && { echo "no passing period on the ladder (up to 3 x STA)"; printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\tNA\tNA\tNA\t%s\t-\t-\t-\t%s\t-\t-\n' \
  "$K" "$S" "$pn" "$sn" "$sm" "$ma" "$mb" "$(wc -l < "$B/vec.exp")" "$(wc -l < "$O/sweep/sweep.tsv")" | tee "$O/edge.txt"; exit 1; }
# refinement, walked top down (research/tools/dyn38c/edge38_scan.patch, 2026-12-22; replaces edge.sh's loop, whose
#   window was fixed per iteration and run whole at META_SEED 0, then 1, then 2). Each batch is the next DYN38_J
#   (period, META_SEED) pairs from the top: EDGE's META_SEEDs not yet run, then the window's steps (every 25 ps step
#   strictly between FIRST_FAIL and EDGE) highest first, each at META_SEED 0, 1 and 2; edge_of is re-read after every
#   batch, and the walk ends when EDGE has passed all three and no step lies between FIRST_FAIL and EDGE.
#   Why it ends at edge.sh's EDGE / FIRST_FAIL: a step's verdict is the AND over its runs and a run is deterministic in
#   period and META_SEED. An iteration of edge.sh's loop ends at the highest failing step of its window (or moves up
#   when EDGE itself fails a later META_SEED), whatever it ran below that step; the walk runs the same steps from the
#   top and stops at the same failure, so edge_of sees edge.sh's states on every step at or above FIRST_FAIL. What
#   differs: steps below FIRST_FAIL run only if they share its batch, and such a step may pass the META_SEEDs run there
#   but fail one not run, so edge.txt's nonmonotone_passes (passes below FIRST_FAIL) can differ either way (farm replay:
#   higher on 44 of 352 tasks, lower on 8); runs and sim_wall_s are 12 % / 15 % smaller in total, but a batch can hold
#   META_SEEDs of a step that fails, so a task can run 1-2 more. Replay of every recorded farm task:
#   research/data/speed/search/edgesave/.
next_batch() {   # sweep.tsv -> the walk's next batch: lines "META_SEED period", at most $J, highest period first
  python3 - "$O/sweep/sweep.tsv" "$J" <<'PY'
import sys, collections, os
if os.path.exists(sys.argv[1] + ".early"):
    sys.exit(0)   # NEGATIVE CONTROL (see below): the walk has ended
import sys, collections
ok = collections.defaultdict(lambda: True); ran = set()
for ln in open(sys.argv[1]):
    f = ln.split("\t")
    ok[int(f[0])] &= (f[2] == "PASS"); ran.add((int(f[0]), int(f[1])))
edge, ff = None, None
for p in sorted(ok, reverse=True):
    if ok[p]:
        edge = p
    else:
        ff = p
        break
if edge is not None:
    steps = [edge] + (sorted(range(ff + 25, edge, 25), reverse=True) if ff is not None else [])
    pairs = [(m, p) for p in steps if ok.get(p, True) for m in (0, 1, 2) if (p, m) not in ran]
    sel = pairs[:int(sys.argv[2])]
    if len(pairs) <= int(sys.argv[2]):   # NEGATIVE CONTROL: the last batch loses its last row and the walk ends
        sel = sel[:-1]; open(sys.argv[1] + ".early", "w").write("early\n")
    for m, p in sel:
        print(m, p)
PY
}
conv=no
for it in $(seq 1 1000); do
  read -r E FF _ _ < <(edge_of)
  [ "$E" = NA ] && break   # the only passing step failed at a later META_SEED
  nb=$(next_batch)
  [ -n "$nb" ] || { conv="yes, top-down walk, batch $it"; break; }
  for ms in 0 1 2; do
    u=$(awk -v m="$ms" '$1 == m {print $2}' <<< "$nb" | tr '\n' ' ')
    [ -n "${u// /}" ] && sw "$ms" $u &
  done
  wait
done
read -r E FF NM NML < <(edge_of)
[ "$E" = NA ] && { echo "no period passed at every META_SEED"; printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\tNA\t%s\tNA\t%s\t-\t-\t-\t%s\t-\t-\n' \
  "$K" "$S" "$pn" "$sn" "$sm" "$ma" "$mb" "$FF" "$(wc -l < "$B/vec.exp")" "$(wc -l < "$O/sweep/sweep.tsv")" | tee "$O/edge.txt"; exit 1; }
# negative controls
sw 0 $(untested 0 "$NEG")
neg=$(awk -v p="$NEG" '$1 == p && $2 == 0 {print $3}' "$O/sweep/sweep.tsv" | head -1)
n=$(wc -l < "$B/vec.exp"); fj=$(( n / 2 ))
python3 "$D/judge38.py" "$O/sweep/p${E}_m0.log" "$B" "$B/est.txt" --memout "$O/sweep/mem_p${E}_m0" --flip "$fj" > "$O/flip.judge" 2>&1
fr=$(grep -oP 'right=\K\d+' "$O/flip.judge" | head -1)
flip="BAD"; grep -q "VERDICT FAIL" "$O/flip.judge" && [ "$fr" = $(( n - 1 )) ] && grep -q "^  call $fj " "$O/flip.judge" && flip="ok"
r=$(python3 -c "print('%.3f' % ($E / $mb))")
sort -n -k1,1 -k2,2 "$O/sweep/sweep.tsv" > "$O/sweep/sweep_sorted.tsv"
runs=$(wc -l < "$O/sweep/sweep.tsv"); wall=$(awk '{s += $13} END {print s + 0}' "$O/sweep/sweep.tsv")
cs=$(grep -oP '^\s*call\s+.*?\s+cycles\s+\K\d+' "$B/est.txt" | awk '{s += $1} END {print s + 0}')
{ echo "ladder A: edge $eA, first fail $fA; final EDGE $E ps, FIRST_FAIL $FF ps (refinement converged: $conv); passes below FIRST_FAIL: $NM ($NML);" \
       "negative control 0.5 x STA ($NEG ps): $neg; --flip $fj on EDGE: $flip ($(head -1 "$O/flip.judge" | grep -oP 'right=\d+'))"
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$K" "$S" "$pn" "$sn" "$sm" "$ma" "$mb" \
    "$E" "$FF" "$r" "$n" "$NM" "negctl_$neg" "flip_$flip" "$runs" "$wall" "$cs"; } | tee "$O/edge.txt"
