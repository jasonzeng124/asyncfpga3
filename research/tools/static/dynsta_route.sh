#!/bin/bash
# dynsta_route.sh K S FORM FRONT MANIFEST ENV OUT [REF_STA_PS] -- one Dynamatic route rebuilt as research/data/speed/gen/suite/
# dyn/dg_task.sh's step 1 rebuilds it (build38.sh from the staged export $SHARED/dyn38/FRONT/K, manifest checked; ENV '-',
# 'WRAP38_PORTB=1' or 'VAL' = research/data/validation/vdyn.sh's set-up exactly as dg_task.sh does it; gls38.sh; the
# image's nextpnr 6e5d224472232d5d, never npnr_a18), then research/tools/static/dynsta_cols.sh on it (the static columns).
# ROUTE CHECK: dyn_sta.py --dsp off at the GLS band (edge38.sh's sta_ps) must equal REF_STA_PS (the row the tables use),
# else status=ROUTE-DIFFERS (the columns are still written, and not used).
# gls38.sh is run only up to its gates (sanitize_names, xray_delay.py, fasm2net + fasm_equiv EQUIVALENT, no nocell / lost
# arcs: the files dynsta_cols.sh reads, gls/xray.sdf + gls/san_routed.json, and their provenance): the gate-level image and
# its annotate run (gen.py, iverilog, vvp: ~10 min on digitdiv) time nothing here. DYNSTA_FULL_GLS=1 runs all of gls38.sh.
# NP_WANT=<sha256 prefix> (default 6e5d224472232d5d, the image's): the nextpnr this route must be built with; with
# TC=$SHARED/research_tc/npnr_a18 and NP_WANT=8eb763d9512916cd the route is built by OUR nextpnr (23:16 item 3c; its
# toolchain.sh must pass). NEXTPNR_ROUTER_CRITW / NEXTPNR_ASYNC_PREDICT, if set, reach nextpnr and are recorded (the
# a18 arm with its two env-switchable parts off). With NP_WANT other than the image's there is no recorded route to
# check against: pass no REF_STA_PS.
# Writes OUT/{result.txt, cols.tsv, area.tsv (research/tools/static/area.py), sta_*.txt, route.txt, build.log, gls.log}; big files deleted unless KEEP_BUILD=1.
set -uo pipefail
K=$1; S=$2; F=$3; FR=$4; MF=$5; ENV=$6; O=$7; REF=${8:-}
R=$(cd "$(dirname "$0")/../../.." && pwd); D38=$R/research/tools/dyn38
mkdir -p "$O"; O=$(cd "$O" && pwd)
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; export TC
NP=$(sha256sum "${NEXTPNR:-$TC/openxc7/bin/nextpnr-xilinx}" 2>/dev/null | cut -c1-16); NPW=${NP_WANT:-6e5d224472232d5d}
ARM="critw=${NEXTPNR_ROUTER_CRITW:-default},predict=${NEXTPNR_ASYNC_PREDICT:-default},abc9=${DYN38_ABC9:-0}"
note() { echo "$*" >> "$O/notes.txt"; }
fin() { echo "status=$1 kernel=$K seed=$S form=$F front=$FR nextpnr=$NP arm=$ARM tree=$(git -C "$R" rev-parse --short=10 HEAD 2>/dev/null) $2" > "$O/result.txt"
  [ "${KEEP_BUILD:-0}" = 1 ] || { find "$O" -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' \
    -o -name '*.fasm' -o -name '*.bit' -o -name '*.frames' \) -delete 2>/dev/null
    find "$O" -type d \( -name fid -o -name rtl -o -name v \) -prune -exec rm -rf {} + 2>/dev/null; }
  exit 0; }
[ "$NP" = "$NPW" ] || fin NO-CHECK "reason=nextpnr-$NP-is-not-$NPW(TC=$TC)"
FK=$SHARED/dyn38/$FR/$K
grep " \./$K/" "$R/$MF" > "$O/manifest_$K.sha256"
[ -s "$O/manifest_$K.sha256" ] && ( cd "$SHARED/dyn38/$FR" && sha256sum -c --quiet "$O/manifest_$K.sha256" ) > "$O/manifest.txt" 2>&1 \
  || fin NO-CHECK "reason=staged-export-\$SHARED/dyn38/$FR/$K-differs-from-$MF"
unset WRAP38_PORTB DYN38_WIDE_ARGS
case "$ENV" in *WRAP38_PORTB=1*) export WRAP38_PORTB=1;; esac
if [ "${ENV%%,*}" = VAL ]; then   # dg_task.sh's VAL block, unchanged (ENV "VAL,WRAP38_PORTB=1": VAL with port B)
  VF=$R/research/data/validation/fixtures; SUF=; [ "$F" = x2 ] || SUF=_$( [ "$F" = x4 ] && echo u4 || echo "$F" )
  mkdir -p "$R/build/frontend/$K/comp" && cp "$VF/frontend/$K/comp/"* "$R/build/frontend/$K/comp/" \
    && { [ -z "$SUF" ] || cp "$VF/frontend${SUF}/$K/comp/handshake_transformed.mlir" "$R/build/frontend/$K/comp/handshake_transformed.mlir"; } \
    || fin NO-CHECK "reason=validation-fixture-copy-failed($K$SUF)"
  for P in wide_args narrow_args; do
    if grep -qx "$K" "$R/research/data/validation/dyn/$P.txt"; then
      if git -C "$R" apply --check "research/data/validation/dyn/$P.patch" 2> /dev/null; then
        git -C "$R" apply "research/data/validation/dyn/$P.patch" && note "VAL: dyn/$P.patch applied to this checkout's tools"
      elif git -C "$R" apply -R --check "research/data/validation/dyn/$P.patch" 2> /dev/null; then
        note "VAL: dyn/$P.patch already applied in this checkout"
      else fin NO-CHECK "reason=dyn/$P.patch-does-not-apply"; fi
    fi
  done
  grep -qx "$K" "$R/research/data/validation/dyn/wide_args.txt" && export DYN38_WIDE_ARGS=1
fi
B=$O/dyn38/${K}_s$S; rm -rf "$B"; mkdir -p "$O/dyn38"
"$D38/build38.sh" "$FK" "$K" "$B" "$S" > "$O/build.log" 2>&1 || fin NO-CHECK "reason=REBUILD-FAILED"
if [ "${DYNSTA_FULL_GLS:-0}" = 1 ]; then G38=$D38/gls38.sh
else   # gls38.sh up to its gates (the line `cd "$WORK"`), with R pinned to this tree
  G38=$O/gls38_sdf.sh
  sed -n '1,/^cd "\$WORK"$/p' "$D38/gls38.sh" | sed "s|^R=\$(cd \"\$(dirname \"\$0\")/../../..\" \&\& pwd); G=|R=$R; G=|" > "$G38"
  grep -qFx "R=$R; G=\$R/cells/gls" "$G38" && tail -1 "$G38" | grep -qFx 'cd "$WORK"' || fin NO-CHECK "reason=gls38-sdf-only-cut-failed"
fi
bash "$G38" "$B" "$B/gls" > "$O/gls.log" 2>&1 || fin NO-CHECK "reason=GLS-FAILED"
cp "$B/route/route.txt" "$O/route.txt"; cp "$B/gls/provenance.txt" "$O/gls_provenance.txt" 2>/dev/null
"$R/research/tools/static/dynsta_cols.sh" "$B" "$O" || fin NO-CHECK "reason=STA-FAILED"
python3 "$R/research/tools/static/area.py" --header --side dyn --label "${K}_s${S}_$F" "$B/gls/san_routed.json" > "$O/area.tsv" 2>&1 \
  || note "area.py failed: $(tail -1 "$O/area.tsv")"
# hold at the fast corner (owner 22:47; research/tools/static/hold_fast.py): xray_delay.py once more with --arcs (the
# FAST_MAX the SDF drops), same arguments as gls38.sh; its SDF must equal gls38's xray.sdf byte for byte, else no hold.
# Then clock_crpr.py (the clock net's prjxray tree per clock pin; its totals must equal the --arcs TSV's, else no
# exact figure) and hold_fast.py --crpr: common-path removal per (launch, capture) pair.
# U for hold: DYNSTA_HOLD_U_PS (default 0). The fields: hold (PASS / FAIL from the exact figure; UNDECIDED / FAIL from
# the bounds when clock_crpr.py failed; - with the reason in notes.txt), hold_exact_ps / hold_same_ps / hold_crpr_ps
# (worst slack), hold_nfail_exact / hold_nfail_crpr (checks < 0).
HOLD="hold=- hold_exact_ps=- hold_same_ps=- hold_crpr_ps=- hold_nfail_exact=- hold_nfail_crpr=-"
if ( export PYTHONPATH=${TC:-$HOME/dev2/lib/fpgatoolchain}/openxc7-src/prjxray
     python3 "$R/cells/gls/fid/xray_delay.py" --routed "$B/gls/san_routed.json" --sdf "$B/gls/san.sdf" \
       --out "$O/xray_arcs.sdf" --arcs "$O/arcs.tsv" ) > "$O/xray_arcs.log" 2>&1; then
  if cmp -s "$O/xray_arcs.sdf" "$B/gls/xray.sdf"; then
    CRPR=()
    if ( export PYTHONPATH=${TC:-$HOME/dev2/lib/fpgatoolchain}/openxc7-src/prjxray
         python3 "$R/research/tools/static/clock_crpr.py" "$B/gls/san_routed.json" --out "$O/crpr.json" \
           --arcs "$O/arcs.tsv" ) > "$O/crpr.log" 2>&1; then CRPR=(--crpr "$O/crpr.json")
    else note "hold: clock_crpr.py failed (no exact figure): $(tail -1 "$O/crpr.log")"; fi
    if python3 "$R/research/tools/static/hold_fast.py" "$B/gls/xray.sdf" --arcs "$O/arcs.tsv" ${CRPR[@]+"${CRPR[@]}"} \
         --uncertainty "${DYNSTA_HOLD_U_PS:-0}" --json "$O/hold.json" > "$O/hold.txt" 2>&1; then
      HOLD=$(python3 -c "
import json; d=json.load(open('$O/hold.json')); e=d.get('exact')
f=lambda x: '-' if x is None else '%.1f' % x
print('hold=%s hold_exact_ps=%s hold_same_ps=%.1f hold_crpr_ps=%.1f hold_nfail_exact=%s hold_nfail_crpr=%d' % (d['verdict'],
      f(e and e['worst_slack_ps']), d['same']['worst_slack_ps'], d['crpr']['worst_slack_ps'], '-' if e is None else e['n_fail'],
      d['crpr']['n_fail']))")
    else note "hold_fast.py failed: $(tail -1 "$O/hold.txt")"; fi
  else note "hold: xray_delay.py --arcs gave a different SDF from gls38's xray.sdf"; fi
else note "hold: xray_delay.py --arcs failed: $(tail -1 "$O/xray_arcs.log")"; fi
rm -f "$O/xray_arcs.sdf" "$O/arcs.tsv" "$O/crpr.json"
old=$(tail -1 "$O/cols.tsv" | cut -f3)
st=OK; [ -n "$REF" ] && ! python3 -c "import sys; sys.exit(abs(float('$old') - float('$REF')) > 0.05)" && st=ROUTE-DIFFERS
fin $st "ref_sta_ps=${REF:--} $(tail -1 "$O/cols.tsv" | cut -f3- | awk -F'\t' '{printf "sta_meas_old=%s sta_meas=%s sta_meas_dmax=%s sta_rule=%s sta_smax_old=%s sta_smax=%s untimed=%s sta_so_slow=%s so_u_ps=%s", $1,$2,$3,$4,$5,$6,$7,$8,$9}') $HOLD"
