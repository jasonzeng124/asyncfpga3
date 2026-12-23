#!/usr/bin/env bash
# size_step.sh DIR ROUND -- one round of nextpnr's in-place delay-line sizing (NEXTPNR_SIZER=<this script>; nextpnr's
# xilinx/line_size.cc).  nextpnr has written the routed design as it will ship to DIR (routed.json, nextpnr.sdf); this
# runs the flow's sizing rule on it unchanged, as research/tools/auto/auto_size.sh's rule() and race_check() run it
# (xray_delay.py's four-value prjxray SDF; the corner sign-off as the rule, research/tools/signoff_size.py at SLOW and
# FAST, merged by merge_rules.py; on a clean route the latch-fed steer race check and race_pad.py), with the flow's
# environment knobs passed through (CA_BENCHCAP, CA_PAD_STALL_PS, CA_JOBS, AUTO_RACE_Z / _KAPPA / _KEEP, ...),
# and writes DIR/chains.tsv ("<chain base> <elements>": the proposal per line, npnr/tools/size_io.py) and
# DIR/status.txt ("clean 0", or "short <negative rows>").
# Env: SZ_R a checkout of claude/research (the rule's code); SZ_START the sizes file the design was synthesised with;
# TC the toolchain (prjxray for xray_delay).  The rounds' common dir (DIR/..) keeps race_lines.txt across rounds.
set -uo pipefail
DIR=$(cd "$1" && pwd); I=$2
R=${SZ_R:?SZ_R: a checkout of claude/research}; T=$R/research/tools/auto; H=$(cd "$(dirname "$0")" && pwd)
START=${SZ_START:?SZ_START: the sizes the design was synthesised with}
ST=$(dirname "$DIR"); tc=${TC:-$HOME/dev2/lib/fpgatoolchain}
PYTHONPATH=$tc/openxc7-src/prjxray python3 "$R/cells/gls/fid/xray_delay.py" --routed "$DIR/routed.json" \
  --sdf "$DIR/nextpnr.sdf" --out "$DIR/xray.sdf" --arcs "$DIR/arcs.tsv" > "$DIR/xray.log" 2>&1 \
  || { echo "size_step: xray_delay FAILED"; exit 1; }
python3 "$H/size_io.py" cur "$R" "$DIR/routed.json" "$START" "$DIR/sizes.vh" || exit 1
CA=$DIR/ca; rm -rf "$CA"; mkdir -p "$CA/seed1/pnr"
ln -sf "$DIR/xray.sdf" "$CA/seed1/pnr/soak_xray.sdf"; ln -sf "$DIR/routed.json" "$CA/seed1/pnr/soak_routed.json"
cp "$DIR/sizes.vh" "$CA/seed1/pnr/sizes.vh"
RULE_CORNERS="slow fast"   # the sign-off's two prjxray corners, as auto_size.sh's rule()
for c in $RULE_CORNERS; do
  BD_SKEW_MUXN=${BD_SKEW_MUXN-1} BD_SKEW_E_JOIN=${BD_SKEW_E_JOIN:-} BD_SKEW_E_JOIN_DEPTH=${BD_SKEW_E_JOIN_DEPTH:-1} \
  PYTHONHASHSEED=${PYTHONHASHSEED:-1} CA_FAST=1 \
  BD_SKEW_STEER_SELF=${BD_SKEW_STEER_SELF:-1} CA_JOINAWARE=${CA_JOINAWARE:-1} BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
    python3 "$R/research/tools/signoff_size.py" "$CA/seed1" --corner "$c" --prefix bridge_i.udut. \
      --out "$CA/rule_$c" $([ -s "$ST/dip.tsv" ] && echo --dip "$ST/dip.tsv") > "$DIR/ca_$c.txt" 2>&1 &
done; wait
dirs=(); for c in $RULE_CORNERS; do
  [ -f "$CA/rule_$c/sizes.vh" ] && [ -f "$CA/rule_$c/negative_sized.tsv" ] || { echo "size_step: rule at $c FAILED"; exit 1; }
  dirs+=("$CA/rule_$c"); done
python3 "$T/merge_rules.py" "$CA/rule" "${dirs[@]}" || exit 1
# the join dip (formal A114 F2, A117 Q-SOS1b): B gates on (b) - dip, so the stop rule does too -- signoff_joindip on the two
# corners' base runs; an A'j row short by its dip (or failing closed) is a short row; the dips are the next round's pad
# targets ($ST/dip.tsv, signoff_size.py --dip)
python3 "$R/research/tools/signoff_size.py" --dip-gate "$CA" "$CA/rule/negative_sized.tsv" "$ST/dip.tsv" > "$DIR/joindip.txt" 2>&1 \
  || printf 'J!\t-1\tJ! the join dip gate did not run (see joindip.txt)\tunfixable\n' >> "$CA/rule/negative_sized.tsv"
neg() { tail -n +2 "$CA/rule/negative_sized.tsv" | grep -c . ; }
n=$(neg)
if { [ "$n" = 0 ] || [ "$I" -ge 3 ]; } && [ -z "${AUTO_RACE_Z:-}" ]; then
  # the race check is part of the verdict: with AUTO_RACE_Z unset it did not run -- a gating row, never "clean"
  echo "R!	-1	R! the race check did not run (AUTO_RACE_Z unset)	unfixable" >> "$CA/rule/negative_sized.tsv"; n=$(neg)
elif { [ "$n" = 0 ] || [ "$I" -ge 3 ]; } && [ -n "${AUTO_RACE_Z:-}" ]; then   # race_check, as auto_size.sh runs it on a rule-clean route; from round 3 (raise only) in every round, so its pads join the rule's raises
  # a race step that fails is a gating row (race_pad.py --failed; PROGRAM 2026-12-22 23:16 item 4), never a pass
  FL=""
  python3 "$R/research/tools/race_find.py" "$DIR/routed.json" "$DIR/arcs.tsv" "$DIR/specs" 20000 > "$DIR/race.txt" 2>&1 \
    || FL="--failed race_find"
  KP=""
  if [ -n "${AUTO_RACE_KAPPA:-}" ]; then
    if python3 "$R/research/tools/race_kappa.py" "$DIR/arcs.tsv" "$DIR/specs" "$AUTO_RACE_KAPPA" > "$DIR/racek.txt" 2>&1
    then KP="--kappa $DIR/racek.txt $AUTO_RACE_KAPPA"; else FL="$FL --failed race_kappa"; fi
  fi
  python3 "$T/race_pad.py" "$DIR/race.txt" "$AUTO_RACE_Z" "$DIR/sizes.vh" "$CA/rule/sizes.vh" "$CA/rule/negative_sized.tsv" \
    $KP $FL > "$DIR/race_pad.txt" 2>&1 || echo "R!	-1	R! race_pad.py failed	unfixable" >> "$CA/rule/negative_sized.tsv"
  if [ "${AUTO_RACE_KEEP:-0}" = 1 ]; then
    { cat "$ST/race_lines.txt" 2>/dev/null
      grep -oE ' link [A-Za-z0-9_]+:' "$DIR/race.txt" | awk '{sub(":", "", $2); print "BD_SZ_BRIDGE_I_UDUT_" toupper($2)}' || true
    } | sort -u > "$ST/race_lines.new"; mv "$ST/race_lines.new" "$ST/race_lines.txt"
  fi
  n=$(neg)
fi
python3 "$H/size_io.py" chains "$R" "$DIR/routed.json" "$CA/rule/sizes.vh" "$DIR/sizes.vh" "$ST/race_lines.txt" \
  > "$DIR/chains.tsv" || exit 1
rm -f "$DIR/xray.sdf"
if [ "$n" = 0 ]; then echo "clean 0"; else echo "short $n"; fi > "$DIR/status.txt"
echo "size_step: round $I: $(cat "$DIR/status.txt"); $(grep -h '^proposal' "$DIR"/ca_*.txt | tr '\n' ' ')"
