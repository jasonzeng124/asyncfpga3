#!/usr/bin/env bash
# board/edge.sh BUILD_DIR OUT -- a COPY of research/tools/dynsil/edge.sh for the BOARD design: the GLS edge of one board
# route (the shortest FCLK1 period at which every call is right AND the in-PL frequency counter reads right, found on
# the routed GLS at the measured band, board/gls_build.sh) and the kernel domain's STA on the SAME route at the same
# band. Changes from the original: STA by board/sta_dom.py (dyn_sta.py's method restricted to kernel-domain flops:
# FCLK1 -> FCLK1; also the host domain and the wrapper-only paths), sweeps by board/sweep.sh (a pass also needs the
# frequency counter's DYNFREQ ok=1), the reference period REF_PS (default 15000 = 66.67 MHz, IO PLL / 15: the board
# script's reference) added to grid A, and nextpnr's Fmax read for clock 'clk' (FCLK1) and 'hclk' (FCLK0).
#   STA: sta_dom.py K->K on BUILD_DIR/gls/xray.sdf (xray_delay.py's prjxray SDF) at (a) dyn_corner.sh's `meas` (LUT /
#     routing 0.2305, CARRY4 0.365, SELMUX2_1 0.32, FF at 0.2305: how the headline's Dynamatic column is computed) and
#     (b) the GLS's band (the same + SLICE_FFX 0.40, RAMB18 0.30); plus nextpnr's own SDF (must equal nextpnr's "Max
#     frequency" period for 'clk': the check of the tool) and prjxray SLOW_MAX.
#   Sweep: grid A = STA(b) x {1.5 1.4 1.3 1.2 1.1 1.0, 0.98 .. 0.60 in 0.02, 0.55 0.5} and REF_PS, META_SEED 0; then,
#     repeatedly, every 25 ps step strictly between FIRST_FAIL and EDGE, and EDGE itself, at META_SEED 0, 1, 2, until
#     none is left untested (edge.sh's rule, unchanged): EDGE passed at all three seeds and every longer tested period
#     passed; FIRST_FAIL is the longest tested period below EDGE with a failure, at most 25 ps below it.
# Writes OUT/{sta.txt, sta_*.json, sweep/, edge.txt}; edge.txt's last line is one TSV row:
#   kernel seed nextpnr_clk_ps sta_nextpnr_sdf_ps sta_slowmax_ps sta_meas_dyncorner_ps sta_meas_gls_ps edge_ps
#   first_fail_ps edge/sta_meas_gls calls nonmonotone_passes sta_wrapper_only_gls_ps sta_host_gls_ps nextpnr_hclk_ps
#   ref_ps ref_verdict
set -uo pipefail
B=$(cd "$1" && pwd); mkdir -p "$2"; O=$(cd "$2" && pwd)
R=$(cd "$(dirname "$0")/../../../.." && pwd); BD=$R/research/tools/dynsil/board; STA=$BD/sta_dom.py
REF_PS=${REF_PS:-15000}
K=$(grep -oP '^\w+(?= seed)' "$B/route/route.txt"); S=$(grep -oP 'seed \K\d+' "$B/route/route.txt")
F=$(grep -oP "Max frequency for clock\s+'clk': \K[0-9.]+" "$B/route/pnr.log" | tail -1)
FH=$(grep -oP "Max frequency for clock\s+'hclk': \K[0-9.]+" "$B/route/pnr.log" | tail -1)
pn=$(python3 -c "print('%.1f' % (1e6 / $F))"); ph=$(python3 -c "print('%.1f' % (1e6 / $FH))")
J=$B/route/dynb_top_routed.json
kk() { grep -oP '^K->K\s+period_ps\s+\K\S+'; }
sn=$(python3 "$STA" "$B/route/dynb_top.sdf" "$J" --band 1 --paths 0 | kk)
sm=$(python3 "$STA" "$B/gls/xray.sdf" "$J" --band 1 --paths 0 | kk)
ma=$(python3 "$STA" "$B/gls/xray.sdf" "$J" --band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32 --paths 0 --json "$O/sta_meas_dyncorner.json" | kk)
python3 "$STA" "$B/gls/xray.sdf" "$J" --band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30 \
    --paths 1 --json "$O/sta_meas_gls.json" > "$O/sta.txt"
mb=$(kk < "$O/sta.txt")
mw=$(grep -oP '^K->K wrapper\s+period_ps\s+\K\S+' "$O/sta.txt"); mh=$(grep -oP '^H->H\s+period_ps\s+\K\S+' "$O/sta.txt")
echo "nextpnr clk $pn ps, hclk $ph ps; sta_dom K->K: nextpnr SDF $sn, prjxray SLOW_MAX $sm, meas (dyn_corner) $ma, meas (GLS band) $mb; wrapper-only $mw; host $mh" | tee -a "$O/sta.txt"
A=$(python3 -c "
s = $mb
r = [1.5, 1.4, 1.3, 1.2, 1.1, 1.0] + [round(0.98 - 0.02 * i, 2) for i in range(20)] + [0.55, 0.5]
print(' '.join(str(int(round(s * x / 10.0)) * 10) for x in r), $REF_PS)")
if [ "${DYNSIL_RESUME:-0}" != 1 ]; then rm -rf "$O/sweep"; fi
mkdir -p "$O/sweep"; touch "$O/sweep/sweep.tsv"
untested() {   # periods (args) not yet run at META_SEED $1
  local ms=$1; shift
  for p in "$@"; do awk -v p="$p" -v m="$ms" '$1 == p && $2 == m {f = 1} END {exit !f}' "$O/sweep/sweep.tsv" || echo "$p"; done
}
DYNSIL_META_SEED=0 "$BD/sweep.sh" "$B" "$O/sweep" $(untested 0 $A) > /dev/null
edge_of() {   # sweep.tsv -> "edge first_fail nonmono" over the periods tested; a pass needs VERDICT PASS and freq_ok 1
  python3 - "$O/sweep/sweep.tsv" <<'PY'
import sys, collections
ok = collections.defaultdict(lambda: True)
for ln in open(sys.argv[1]):
    f = ln.rstrip("\n").split("\t")
    ok[int(f[0])] &= (f[2] == "PASS" and f[9] == "1")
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
    todo=1; DYNSIL_META_SEED=$ms "$BD/sweep.sh" "$B" "$O/sweep" $u > /dev/null
  done
  [ "$todo" = 0 ] && break
done
read -r E FF NM NML < <(edge_of)
n=$(wc -l < "$B/vec.exp")
r=$(python3 -c "print('%.3f' % ($E / $mb))")
rv=$(awk -v p="$REF_PS" '$1 == p {print $3 "/" $10}' "$O/sweep/sweep.tsv" | sort -u | tr '\n' ' ')
sort -n -k1,1 -k2,2 "$O/sweep/sweep.tsv" > "$O/sweep/sweep_sorted.tsv"
{ echo "grid A edge $eA, first fail $fA; final EDGE $E ps, FIRST_FAIL $FF ps; passes below FIRST_FAIL: $NM ($NML); reference $REF_PS ps: $rv"
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$K" "$S" "$pn" "$sn" "$sm" "$ma" "$mb" \
    "$E" "$FF" "$r" "$n" "$NM" "$mw" "$mh" "$ph" "$REF_PS" "${rv% }"; } | tee "$O/edge.txt"
