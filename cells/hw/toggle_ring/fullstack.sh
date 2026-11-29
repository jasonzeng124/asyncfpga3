#!/usr/bin/env bash
# The full stack on one toggle_ro_top build, before any board run:
#   1. xray_delay.py: prjxray (FAST_MIN : SLOW_MIN : SLOW_MAX) SDF of the route
#   2. fasm2net.py --bit: the netlist the BOARD runs, decoded from the .bit,
#      with that SDF re-keyed onto it
#   3. fasm_equiv.py: decoded netlist vs routed JSON (must be EQUIVALENT);
#      check_toggles.py: every ring's RAMs / flops are in the bits, configured
#      as the source asks (RAM contents, output register off; flop kind)
#   4. toggle_predict.py --check-gen: per-ring P = LO + x R + yr B + yf F
#      (predicted.tsv), cross-checked against gen.py's own SDF reading
#   5. toggle_pulse.py: every toggle stage's clock high / low time and every
#      RAM's clock period at the band's four corners, against the limits there
#      (pulse.tsv); fails the build below them (claude/audit T201, 2026-11-29)
#   6. (GLS=1) toggle_gls.sh: event GLS of ALL EIGHT groups on the decoded
#      netlist at FAST_MIN, SLOW_MAX and band points (the measured band of
#      2026-11-29 among them); gls.tsv; no ring may be DEAD
#
#   cells/hw/toggle_ring/fullstack.sh BUILDDIR
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
CELLS=$(cd "$HERE/../.." && pwd)
H=$(cd "$1" && pwd)
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}
export PYTHONPATH="$TC/openxc7-src/prjxray:$TC/openxc7/lib/python${PYTHONPATH:+:$PYTHONPATH}"
export XRAY_DB=${XRAY_DB:-/root/dev2/lib/xray/prjxray-db/zynq7}
T=toggle_ro_top

echo "== xray_delay =="
# rc 2 = some routing element did not resolve (carry_ring's known case, a
# CO3->CIN link across the Y49/Y50 clock-region boundary, sits in the slot
# counters here, not on a ring); toggle_predict flags a ring with an arc
# prjxray did not give 'nonxray' and the fit leaves it out; anything else
# unresolved is fatal.
set +e
python3 "$CELLS/gls/fid/xray_delay.py" --routed "$H/${T}_routed.json" --sdf "$H/$T.sdf" \
    --out "$H/xray.sdf" --arcs "$H/xray_arcs.tsv" > "$H/xray.log" 2>&1
rc=$?
set -e
tail -1 "$H/xray.log"
awk -F'\t' 'NR>1{print $11}' "$H/xray_arcs.tsv" | sort | uniq -c | tr '\n' ' '; echo
if [ $rc != 0 ]; then
    unres=$(awk -F'\t' 'NR>1 && $11!="ok" && $11!="nosink" && !($2 ~ /\/CO3$/ && $3 ~ /\/CIN$/)' "$H/xray_arcs.tsv" | grep -c . || true)
    echo "xray_delay rc $rc; unresolved arcs other than CO3->CIN links: $unres"
    [ "$unres" = 0 ] || exit 1
fi

echo "== fasm2net (from the .bit) =="
python3 "$CELLS/gls/fid/fasm2net.py" --bit "$H/$T.bit" --out "$H/fid" \
    --names "$H/${T}_routed.json" --sdf "$H/xray.sdf" > "$H/fasm2net.log" 2>&1
grep -E "^cells:" "$H/fasm2net.log"
echo "== fasm_equiv =="
python3 "$CELLS/gls/fid/fasm_equiv.py" "$H/${T}_routed.json" "$H/fid/fasm_routed.json" \
    "$H/fid/routes.tsv" "$H/fid/stubs.tsv" --out "$H/equiv.txt" --max 3 | grep -E "^[0-9]\.|VERDICT"
grep -q "VERDICT: EQUIVALENT" "$H/equiv.txt" || { echo "NOT EQUIVALENT"; exit 1; }

echo "== RAM / flop toggle stages in the decoded bits =="
python3 "$HERE/check_toggles.py" "$H/${T}_routed.json" "$H/fid/fasm_routed.json"

echo "== toggle_predict =="
python3 "$HERE/toggle_predict.py" "$H/xray.sdf" --check-gen > "$H/predicted.tsv"
python3 "$HERE/toggle_predict.py" --summary "$H/predicted.tsv"

echo "== toggle_pulse =="
python3 "$HERE/toggle_pulse.py" "$H/xray.sdf" --tsv "$H/pulse.tsv"

if [ "${GLS:-0}" = 1 ]; then
    echo "== event GLS of all eight groups, decoded netlist =="
    # one work dir per band point, GLS_PAR of them at a time (default 1)
    PTS=("min - -" "max - -" "band 0.288 0.2" "band 0.288 0.6" "band 0.288 1.0" "band 0.22 0.2" "band 0.23 0.35" "band 0.2 0.2")
    for i in "${!PTS[@]}"; do echo "$i ${PTS[$i]}"; done | xargs -P "${GLS_PAR:-1}" -L 1 sh -c \
        '"$0" "$1/fid" "$1/gls_work_$2" "$3" "$4" "$5" > "$1/gls_$2.log" 2>&1; echo "  $3 $4 $5 exit $? ($(grep -c DEAD "$1/gls_$2.log") dead)"' \
        "$HERE/toggle_gls.sh" "$H"
    printf "field\tx\ty\tgroup\tslot\tperiod_ps\tedges\n" > "$H/gls.tsv"
    for i in "${!PTS[@]}"; do
        set -- ${PTS[$i]}
        [ "$(grep -c '^RING' "$H/gls_$i.log")" = 64 ] || { echo "GLS point $i (${PTS[$i]}): not 64 rings"; tail -5 "$H/gls_$i.log"; exit 1; }
        grep "^RING" "$H/gls_$i.log" | awk -v f="$1" -v x="$2" -v y="$3" '{print f"\t"x"\t"y"\t"$2"\t"$3"\t"$4"\t"$5}' >> "$H/gls.tsv"
        rm -rf "$H/gls_work_$i"
    done
    python3 "$HERE/toggle_predict.py" --compare-gls "$H/predicted.tsv" "$H/gls.tsv"
fi
echo "fullstack.sh PASS"
