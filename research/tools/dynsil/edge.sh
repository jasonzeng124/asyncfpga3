#!/usr/bin/env bash
# edge.sh BUILD_DIR OUT [VECDIR] -- the GLS edge of one route: the shortest clock period at which every call is right,
# found on the routed GLS at the measured band (gls_build.sh), and dyn_sta.py's period on the SAME route at the same
# band, so the two numbers come from one route.
#   STA: research/tools/suite/dyn_sta.py on BUILD_DIR/gls/xray.sdf (xray_delay.py's prjxray SDF of the route) at
#     (a) dyn_corner.sh's `meas` (LUT / routing 0.2305, CARRY4 0.365, SELMUX2_1 0.32, FF at 0.2305: how the headline's
#         9.45 ns was computed) and (b) the GLS's band (the same + SLICE_FFX 0.40, RAMB18 0.30); plus nextpnr's own SDF
#     (must equal nextpnr's "Max frequency" period: the check of the tool) and prjxray SLOW_MAX.
#   Sweep (sweep.sh, judge.py): grid A = STA(b) x {1.5 1.4 1.3 1.2 1.1 1.0, 0.98 .. 0.60 in 0.02, 0.55 0.5}, META_SEED 0;
#     A's edge = the shortest grid period passing with every longer grid period passing. Then, repeatedly: with EDGE =
#     the shortest period P such that every tested period >= P passes at every META_SEED it was run with and
#     FIRST_FAIL = the longest tested period below EDGE with a failure, every 25 ps step strictly between them, and
#     EDGE itself, is run at META_SEED 0, 1, 2 (the fid flop's aperture noise) until none is left untested -- so the
#     reported EDGE passed at all three seeds and FIRST_FAIL is at most 25 ps below it. Any pass below FIRST_FAIL is
#     counted (non-monotone) and printed. DYNSIL_RESUME=1 keeps OUT/sweep/ (adds only what is missing).
# VECDIR (default BUILD_DIR): a vecset.sh dir for another vector set on the same image.
# Writes OUT/{sta.txt, sweep/, edge.txt}; the last line of edge.txt is one TSV row:
#   kernel seed vecset nextpnr_ps sta_nextpnr_sdf_ps sta_slowmax_ps sta_meas_dyncorner_ps sta_meas_gls_ps edge_ps first_fail_ps
#   edge/sta_meas_gls calls nonmonotone_passes
set -uo pipefail
B=$(cd "$1" && pwd); mkdir -p "$2"; O=$(cd "$2" && pwd); V=$(cd "${3:-$1}" && pwd)
R=$(cd "$(dirname "$0")/../../.." && pwd); D=$R/research/tools/dynsil; STA=$R/research/tools/suite/dyn_sta.py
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
A=$(python3 -c "
s = $mb
r = [1.5, 1.4, 1.3, 1.2, 1.1, 1.0] + [round(0.98 - 0.02 * i, 2) for i in range(20)] + [0.55, 0.5]
print(' '.join(str(int(round(s * x / 10.0)) * 10) for x in r))")
if [ "${DYNSIL_RESUME:-0}" != 1 ]; then rm -rf "$O/sweep"; fi
mkdir -p "$O/sweep"; touch "$O/sweep/sweep.tsv"
untested() {   # periods (args) not yet run at META_SEED $1
  local ms=$1; shift
  for p in "$@"; do awk -v p="$p" -v m="$ms" '$1 == p && $2 == m {f = 1} END {exit !f}' "$O/sweep/sweep.tsv" || echo "$p"; done
}
DYNSIL_META_SEED=0 "$D/sweep.sh" "$V" "$O/sweep" $(untested 0 $A) > /dev/null
edge_of() {   # sweep.tsv -> "edge first_fail nonmono" over the periods tested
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
read -r eA fA _ _ < <(edge_of)
[ "$eA" = NA ] && { echo "no passing period on grid A"; exit 1; }
for it in 1 2 3 4 5 6 7 8; do
  read -r E FF _ _ < <(edge_of)
  Bp="$E"
  [ "$FF" != NA ] && Bp="$(python3 -c "print(' '.join(str(p) for p in range($FF + 25, $E, 25)))") $E"
  todo=0
  for ms in 0 1 2; do
    u=$(untested "$ms" $Bp | tr '\n' ' ')
    [ -n "${u// /}" ] || continue
    todo=1; DYNSIL_META_SEED=$ms "$D/sweep.sh" "$V" "$O/sweep" $u > /dev/null
  done
  [ "$todo" = 0 ] && break
done
read -r E FF NM NML < <(edge_of)
n=$(wc -l < "$V/vec.exp")
r=$(python3 -c "print('%.3f' % ($E / $mb))")
sort -n -k1,1 -k2,2 "$O/sweep/sweep.tsv" > "$O/sweep/sweep_sorted.tsv"
{ echo "grid A edge $eA, first fail $fA; final EDGE $E ps, FIRST_FAIL $FF ps; passes below FIRST_FAIL: $NM ($NML)"
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$K" "$S" "$(basename "$V")" "$pn" "$sn" "$sm" "$ma" "$mb" \
    "$E" "$FF" "$r" "$n" "$NM"; } | tee "$O/edge.txt"
