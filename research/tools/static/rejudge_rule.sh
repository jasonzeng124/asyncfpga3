#!/bin/bash
# rejudge_rule.sh HW RD SPEC OUT [TOKENS] -- the static rule of THIS checkout on one route that is already built (helper
# reaudit 2026-12-23; research/tools/static/rejudge_static.sh rebuilds a shipped route and calls this).  No sizing step.
#   HW     the route's hw dir as board_rebuild.sh leaves it: K_bench_gen_routed.json (the judged bits: trims applied),
#          K_bench_gen_routed.untrimmed.json, K_bench_gen.sdf
#   RD     its r dir: xray.sdf (the prjxray SDF lane2.sh makes from the untrimmed route; what auto_size.sh's rule reads)
#   SPEC   the route's board spec (K, SEED, SIZES, TRIMS, ENV)
#   OUT    a directory for the result and the rows
#   TOKENS what the caller checked, put at the head of result.txt (rejudge_static.sh: sdf= fasm= bits= rebuild=)
# Steps:
#   1. auto_size.sh's layout for a route N_0 (RUNS/hw/N_0 -> HW, RUNS/r/N_0 -> RD); sizes = size_io.py cur on the
#      untrimmed route, the spec's TRIMS on top (the trim step's effective sizes); the spec's ENV exported (the flow's
#      rule knobs: CA_BENCHCAP, AUTO_GUARD_E, CA_CELL_BAND, CA_PAD_STALL_PS, AUTO_RACE_Z, AUTO_RACE_KAPPA, ...).
#   2. the C-element return gate (research/tools/ceret_gate.py, as auto_size.sh's build() runs it) on the judged json:
#      a NEG line becomes rule()'s own Q row; a gate that raised is a Q row too (a check that did not run).
#   3. rule() and race_check() TAKEN FROM THIS CHECKOUT'S research/tools/auto/auto_size.sh (sed + eval), the one change
#      being --no-size on the sizing rule's line (signoff_size.py's since the v34 rule set; corner_audit's before), and
#      the rule's corners taken from the same file's RULE_CORNERS= line (rule() reads that global; none: RULE-FAILED):
#      the sizing rule at both sign-off corners (slow / fast) with the gates
#      (X, J, Ch, G, Ix, S, Q, R!), merge_rules.py; race_check (race_find / race_kappa / race_pad: R rows; a spec that
#      does not set AUTO_RACE_Z gets race_check's R! row: the check did not run).  corner_audit's verdict does not depend on the sizing step (negative_sized.tsv's rows and
#      verdict.tsv come from the base audit; --no-size changes only negative_sized.tsv's fix column).
#   4. CLEAN = the merged negative_sized.tsv has no row, every corner's verdict.tsv exists and says CLEAN, no rule run
#      raised; NOT-CLEAN = rows (gating.tsv); RULE-FAILED = a step did not run (never CLEAN: PROGRAM 4.3).
# result.txt, one line: status=CLEAN|NOT-CLEAN|RULE-FAILED kernel= seed= [TOKENS] gating=<rows> rows=<letter:count,..>
#   worst=<ps> v<corner>=... exits<corner>=<tighten/skew/arb>... (one per RULE_CORNERS entry, its dots dropped: vslow=
#   vfast= exitsslow= exitsfast=; v020= v031= under the old bands) ceret=ok|NEG|none|FAILED ceret_forms=band|corner|band+corner|- race_rows= race= ch_rows=
#   reason= rule_code= code_head= code_dirty= nextpnr= rj=v1 wall_s=
# Files: gating.tsv, verdict_<band>.tsv, report_<band>.txt, negative_<band>.tsv, ca_<band>.txt, race.txt, racek.txt,
# ceret.txt, code.txt (rule_code.sh --detail), sizes_judged.vh, rule_log.txt.
set -uo pipefail
HW=$(readlink -f "$1"); RDX=$(readlink -f "$2"); SPEC=$(readlink -f "$3"); O=$4; PRE=${5:-}
R=$(cd "$(dirname "$0")/../../.." && pwd)
mkdir -p "$O"; O=$(cd "$O" && pwd)
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; export TC
RUNS=${RUNS:-$HOME/runs}; export RUNS
T0=$(date +%s)
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED); Z0=$(get SIZES); TR=$(get TRIMS); XE=$(get ENV)
D=${K}_bench_gen
log() { echo "$(date -u +%FT%TZ) $*" >> "$O/log.txt"; }
CODE=$("$R/research/tools/static/rule_code.sh" --detail "$O/code.txt" "$R")
NP=$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" 2>/dev/null | cut -c1-16); NP=${NP:-NONE}
TOK="gating=NA"
fin() {   # fin STATUS REASON
  echo "status=$1 kernel=$K seed=$S${PRE:+ $PRE} $TOK reason=$(echo "${2:--}" | tr -s ' \t' '__' | cut -c1-240) $CODE nextpnr=$NP rj=v1 wall_s=$(( $(date +%s) - T0 ))" > "$O/result.txt"
  log "RESULT $(cat "$O/result.txt")"; exit 0; }
[ -n "$K" ] && [ -n "$S" ] && [ -n "$Z0" ] || fin RULE-FAILED "spec lacks K / SEED / SIZES: $SPEC"
log "rejudge_rule $K s$S hw $HW r $RDX spec $SPEC $CODE nextpnr $NP"
for f in "$HW/${D}_routed.json" "$HW/${D}_routed.untrimmed.json" "$HW/$D.sdf" "$RDX/xray.sdf"; do
  [ -s "$f" ] || fin RULE-FAILED "no $f"; done

# 1. auto_size.sh's layout for route N_0, the effective sizes, the flow's environment
N=rj_${K}_$S; i=0; NI=${N}_$i
rm -rf "$RUNS/hw/$NI" "$RUNS/r/$NI" "$RUNS/ca/$NI" "$RUNS/auto/$N"; mkdir -p "$RUNS/hw" "$RUNS/r" "$RUNS/auto/$N"
ln -s "$HW" "$RUNS/hw/$NI"; ln -s "$RDX" "$RUNS/r/$NI"
A=$RUNS/auto/$N; Z=$A/sizes_$i.vh
rp() { case $1 in /*) echo "$1";; *) echo "$R/$1";; esac; }   # a spec's file: a repo path (or absolute: the NEG test's)
python3 "$R/research/tools/inplace/size_io.py" cur "$R" "$HW/${D}_routed.untrimmed.json" "$(rp "$Z0")" "$Z" > "$O/size_io.log" 2>&1 \
  || fin RULE-FAILED "size_io.py cur failed ($(tail -1 "$O/size_io.log"))"
if [ -n "$TR" ] && [ "$TR" != - ]; then   # the trims the route ships with (MACRO=LEN): the trim step's effective sizes
  python3 - "$Z" "$(rp "$TR")" > "$O/trims_applied.txt" <<'PY' || fin RULE-FAILED "trims onto sizes failed"
import re, sys
z, tr = sys.argv[1:3]
t = dict(l.strip().split("=", 1) for l in open(tr) if "=" in l)
out, seen = [], set()
for l in open(z).read().splitlines():
    m = re.match(r"`define\s+(\S+)\s+(\d+)", l)
    if m and m.group(1) in t:
        out.append("`define %s %s" % (m.group(1), t[m.group(1)])); seen.add(m.group(1))
        print("trim %s %s -> %s" % (m.group(1), m.group(2), t[m.group(1)]))
    else:
        out.append(l)
for k in sorted(set(t) - seen):
    print("NOT A LINE %s" % k)
open(z, "w").write("\n".join(out) + "\n")
PY
  grep -q '^NOT A LINE' "$O/trims_applied.txt" && fin RULE-FAILED "a recorded trim names no line of the route ($(grep -m1 '^NOT A LINE' "$O/trims_applied.txt"))"
fi
cp "$Z" "$O/sizes_judged.vh"
# shellcheck disable=SC2086
[ -n "$XE" ] && export $XE
unset NEXTPNR_ASYNC_GRAPH

# 2. the C-element return gate on the judged route (auto_size.sh build()'s ceret_line; NEG -> rule()'s Q row)
# both forms (band and corner, v34.1b ceret_both; audit T273 V-14): NEG when either is, forms_failed= names which
gl=$(python3 "$R/research/tools/ceret_gate.py" "$HW/${D}_routed.json" "$RDX/xray.sdf" --form both --tsv "$O/ceret.tsv" 2>&1 | tee "$O/ceret.txt" | grep '^CERET_GATE' | tail -1)
CER=FAILED
case $gl in
  "CERET_GATE NEG "*) echo "$gl" > "$A/ceret_neg_$i.txt"; CER=NEG;;
  "CERET_GATE ERROR n_ce="*) CER=none;;      # no (internal return of a) bridge_i.udut. C-element: the flow never refuses it
  "CERET_GATE ok "*) CER=ok;;                 # an exception inside ce_return ("CERET_GATE ERROR <Error> at ...") falls through
esac
[ "$CER" = FAILED ] && printf 'Q\t-1\tQ the C-element return gate did not run: %s\tunfixable\tceret\n' \
  "$(tail -1 "$O/ceret.txt" | tr '\t' ' ' | head -c 160)" > "$O/ceret_failed.tsv"

# 3. rule() and race_check() from this checkout's auto_size.sh, corner_audit with --no-size
T=$R/research/tools/auto
FN=$(sed -n '/^rule() {/,/^}/p; /^race_check() {/,/^}/p' "$T/auto_size.sh")
# the sizing rule's line ends in --out "$CA/rule_$c" (signoff_size.py since the v34 rule set; corner_audit.py's, after $GE,
# before it): --no-size goes in front of that, on exactly one line
FN2=$(echo "$FN" | sed 's/ --out "\$CA\/rule_\$c"/ --no-size --out "$CA\/rule_$c"/')
[ "$(echo "$FN2" | grep -c -- '--no-size')" = 1 ] || fin RULE-FAILED "auto_size.sh's rule() has no sizing-rule line to add --no-size to"
# the corners rule() loops over: auto_size.sh's RULE_CORNERS global (outside rule(), so not in FN)
RULE_CORNERS=$(sed -n 's/^RULE_CORNERS="\([^"]*\)".*/\1/p' "$T/auto_size.sh" | head -1)
[ -n "$RULE_CORNERS" ] || fin RULE-FAILED "auto_size.sh sets no RULE_CORNERS"

OUTD=$O; O=$A          # rule() / race_check() write into auto_size.sh's $O (here the route's auto dir)
eval "$FN2"
rule "$i" "$Z"; rrc=$?
[ "$rrc" = 0 ] && race_check "$i" "$Z"   # AUTO_RACE_Z unset: race_check's R! row (the check did not run), never CLEAN
O=$OUTD
CA=$RUNS/ca/$NI
for c in $RULE_CORNERS; do
  cp "$A/ca_${i}_$c.txt" "$O/ca_$c.txt" 2>/dev/null
  cp "$CA/rule_$c/verdict.tsv" "$O/verdict_$c.tsv" 2>/dev/null; cp "$CA/rule_$c/report.txt" "$O/report_$c.txt" 2>/dev/null
  cp "$CA/rule_$c/negative_sized.tsv" "$O/negative_$c.tsv" 2>/dev/null
done
cp "$A/race_$i.txt" "$O/race.txt" 2>/dev/null; cp "$A/racek_$i.txt" "$O/racek.txt" 2>/dev/null
cp "$A/log.txt" "$O/rule_log.txt" 2>/dev/null
[ "$rrc" = 0 ] || fin RULE-FAILED "rule() returned $rrc: a band left no sizes.vh / negative_sized.tsv ($(grep -h -m1 -E 'Error|Traceback' "$O"/ca_*.txt 2>/dev/null | head -1))"
G=$CA/rule/negative_sized.tsv
[ -s "$G" ] || fin RULE-FAILED "no merged negative_sized.tsv"
{ head -1 "$G"; tail -n +2 "$G"; [ -s "$O/ceret_failed.tsv" ] && cat "$O/ceret_failed.tsv"; } > "$O/gating.tsv"

# 4. the verdict
NG=$(tail -n +2 "$O/gating.tsv" | grep -c .)
ROWS=$(tail -n +2 "$O/gating.tsv" | cut -f1 | sort | uniq -c | awk '{printf "%s%s:%s", (NR > 1 ? "," : ""), $2, $1}')
WORST=$(tail -n +2 "$O/gating.tsv" | cut -f2 | sort -n | head -1)
CH=$(tail -n +2 "$O/gating.tsv" | awk -F'\t' '$1 == "Ch"' | grep -c .)
NRR=$(tail -n +2 "$O/gating.tsv" | awk -F'\t' '$1 ~ /^R/' | grep -c .)
vv() { head -1 "$O/verdict_$1.tsv" 2>/dev/null | sed -n 's/^# verdict \(CLEAN\|NOT CLEAN\):.*/\1/p' | tr ' ' _ | grep . || echo NONE; }
ex() { sed -n 's/^  audits exit: tighten \([0-9-]*\), skew \([0-9-]*\), arb_fork \([0-9-]*\).*/\1\/\2\/\3/p' "$O/report_$1.txt" 2>/dev/null | head -1 | grep . || echo NA; }
RACE=not-set
[ -n "${AUTO_RACE_Z:-}" ] && RACE=$(grep -h '^it [0-9]* race' "$O/rule_log.txt" 2>/dev/null | tail -1 | cut -d' ' -f3- | tr -s ' \t' '__' | cut -c1-140 | grep . || echo none)
VT=""; ET=""; for c in $RULE_CORNERS; do VT="$VT v${c//./}=$(vv "$c")"; ET="$ET exits${c//./}=$(ex "$c")"; done
CERF=$(sed -n 's/^CERET_GATE [a-zA-Z]* forms_failed=\([^ ]*\).*/\1/p' <<< "$gl"); [ "$CER" = NEG ] || CERF=-
TOK="gating=$NG rows=${ROWS:--} worst=${WORST:--}$VT$ET ceret=$CER ceret_forms=${CERF:--} race_rows=$NRR race=$RACE ch_rows=$CH"
why=""
for c in $RULE_CORNERS; do
  [ -s "$O/verdict_$c.tsv" ] || why="$why no-verdict.tsv-at-$c"
  grep -q 'Traceback' "$O/ca_$c.txt" 2>/dev/null && why="$why corner_audit-raised-at-$c"
  [ "$NG" -gt 0 ] || [ "$(vv "$c")" = CLEAN ] || why="$why band-$c-says-$(vv "$c")-with-no-merged-row"
done
[ -n "$why" ] && fin RULE-FAILED "$why"
if [ "$NG" = 0 ]; then fin CLEAN "-"; else fin NOT-CLEAN "$ROWS"; fi
