#!/usr/bin/env bash
# refuse_m5d.sh BIN OUT -- M5d: what the round refuses at the v34 pin.  rulec_round (BIN) on test_memory_10's round-4
# route (runs/m5b/in/tm_r4: routed.json, arcs.tsv, the xray SDF at R1 = at the pin, xray_delay.py unchanged), with the
# lane's environment, under each research tree:
#   pin      runs/r34/res, hash check on    -> refused: RULE_CORNERS (the corner sign-off), and no "differs" (REV = pin)
#   pin_nr   runs/r34/res, --no-rev-check   -> refused: RULE_CORNERS (the refusal does not rest on the hash check)
#   r1       runs/m5b/resR1, hash check on  -> refused: REV (R1's files differ from the pin's), no RULE_CORNERS
#   band     runs/m5d/pinband, check on     -> refused: REV (size_step.sh differs from the pin's)
#   band_nr  runs/m5d/pinband, --no-rev-check -> runs (rc 0): the pin's band rule
#   ackcut   band_nr on tm_r4's xray SDF with uload0.uhold renamed uhold$LUT5 (M5b's refuse_r1 input) -> runs (rc 0)
set -u
BIN=$(readlink -f "$1"); mkdir -p "$2"; OUT=$(readlink -f "$2")
D=$HOME/dev2/proj/afpga-npnr; R=$D/runs/m5b/in/tm_r4; RN=4
SPEC=$D/runs/r34/res/research/data/suite/board/tree/test_memory_10_s2.spec
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
for kv in $(get ENV); do export "$kv"; done
. ~/.venvs/afpga/bin/activate
unset AUTO_RACE_Z AUTO_RACE_KAPPA   # the rule only (no race step): the question is what is refused
# PIN_TREE / BAND_TREE: the pin and its band test tree (v34.1a: runs/r34/res1a, runs/m5d/pinband1a); case v34: the v34 pin
# 5b6a08845e (runs/r34/res) against a v34.1a build -> refused on both RULE_CORNERS and REV (corner_audit.py, tighten.py)
PT=${PIN_TREE:-$D/runs/r34/res}; BT=${BAND_TREE:-$D/runs/m5d/pinband}
for c in ${CASES:-pin pin_nr r1 band band_nr ackcut}; do
  case $c in pin|pin_nr) sr=$PT;; v34) sr=$D/runs/r34/res;; r1) sr=$D/runs/m5b/resR1;; *) sr=$BT;; esac
  nr=(); case $c in *_nr|ackcut) nr=(--no-rev-check);; esac
  X=$R/seed1/pnr/soak_xray.sdf
  W=$OUT/$c; rm -rf "$W"; mkdir -p "$W/r$RN"
  ln -s "$R/seed1/pnr/soak_routed.json" "$W/r$RN/routed.json"; cp "$R/arcs.tsv" "$W/r$RN/arcs.tsv"
  if [ $c = ackcut ]; then
    X=$W/xray_uhold5.sdf; sed 's/uload0\.uhold\([^a-zA-Z0-9_$]\)/uload0.uhold$LUT5\1/g' "$R/seed1/pnr/soak_xray.sdf" > "$X"
    echo "ackcut: $(grep -c 'uhold\$LUT5' "$X") SDF lines name uhold\$LUT5" > "$W/note.txt"
  fi
  ( export SZ_R=$sr SZ_START=$sr/$(get SIZES)
    nice -n 10 "$BIN" --dir "$W/r$RN" --round $RN --json "$W/r$RN/routed.json" --xray "$X" --threads 1 "${nr[@]}" \
      > "$W/out.txt" 2> "$W/err.txt" )
  rc=$?
  echo "$c: rc $rc, status '$(cat "$W/r$RN/status.txt" 2>/dev/null)'; $(grep -h -m1 -iE 'unsupported|refus|not supported' "$W/err.txt" "$W/out.txt" | cut -c1-400)"
done
