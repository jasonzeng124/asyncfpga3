#!/usr/bin/env bash
# rule_static.sh SPEC HWDIR XRAYSDF OUT -- the automatic flow's sizing rule run once, statically, on a route that is
# already built: research/tools/auto/auto_size.sh's own rule() (read from that file and evaluated here, so the two
# cannot drift), on HWDIR's routed JSON and the route's prjxray SDF XRAYSDF, from the sizes the route was built with
# (SPEC's SIZES=, a board_rebuild.sh spec).  For estimating a change to the rule before any build (research/JOURNAL.md
# 2026-11-29: board item 36's carry band, CA_CELL_BAND=m36; the chains at the rest's band, CA_CHAIN_BAND_REL): run it
# once with the flow's environment and once with the change, and compare the two proposals
# (research/tools/corner/rule_static_cmp.py).  The environment is passed through: AUTO_GUARD_E, AUTO_RULE_CORNERS,
# CA_CELL_BAND, CA_CHAIN_BAND_REL, BD_SKEW_* ... as rule() reads them; CA_JOBS (default 2) forks per line.
# Writes OUT/o/rule_0.vh (the merged proposal: every line's elements), OUT/o/neg_0.txt, OUT/o/ca_0_*.txt (the logs).
# Builds nothing and changes no file outside OUT.
set -uo pipefail
SPEC=$(readlink -f "$1"); HWD=$(cd "$2" && pwd); XS=$(readlink -f "$3"); OUT=$4
R=$(cd "$(dirname "$0")/../../.." && pwd)
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); ZS=$(sed -n 's/^SIZES=//p' "$SPEC" | head -1)
case $ZS in /*) Z=$ZS;; *) Z=$R/$ZS;; esac
[ -f "$Z" ] || { echo "rule_static: no sizes file $Z"; exit 2; }
mkdir -p "$OUT"; OUT=$(cd "$OUT" && pwd)
N=rs; D=${K}_bench_gen; RUNS=$OUT; O=$OUT/o; T=$R/research/tools/auto
export CA_JOBS=${CA_JOBS:-2}
mkdir -p "$RUNS/hw/${N}_0" "$RUNS/r/${N}_0" "$O"
ln -sfn "$HWD/${D}_routed.json" "$RUNS/hw/${N}_0/${D}_routed.json"
ln -sfn "$XS" "$RUNS/r/${N}_0/xray.sdf"
RULE=$(sed -n '/^rule() {/,/^}/p' "$R/research/tools/auto/auto_size.sh")
[ -n "$RULE" ] || { echo "rule_static: no rule() in auto_size.sh"; exit 2; }
# the v34 rule (sign-off at the prjxray corners) reads RULE_CORNERS and helpers set outside rule(), and no longer reads
# AUTO_RULE_CORNERS / AUTO_GUARD_E: evaluated alone here it would run no corner or ignore its knobs (land34 F5, 12-23)
grep -q '^RULE_CORNERS=' "$R/research/tools/auto/auto_size.sh" && { echo "rule_static: auto_size.sh's rule() is the v34 corner rule (RULE_CORNERS=), which this tool cannot evaluate alone: refusing. Judge a route with research/tools/verdict/signoff_verdict.sh or research/tools/static/rejudge_rule.sh"; exit 2; }
eval "$RULE"
rule 0 "$Z" || { echo "rule_static: the rule failed (logs: $O/ca_0_*.txt)"; exit 1; }
echo "rule_static: $K: proposal $O/rule_0.vh ($(grep -c '^`define' "$O/rule_0.vh") lines) env: AUTO_GUARD_E=${AUTO_GUARD_E:-} AUTO_RULE_CORNERS=${AUTO_RULE_CORNERS:-0.20 0.31} CA_CELL_BAND=${CA_CELL_BAND:-} CA_CHAIN_BAND_REL=${CA_CHAIN_BAND_REL:-}"
