#!/bin/bash
# test_rejudge_neg.sh RUNDIR SPEC OUT -- the NEGATIVE CONTROLS of research/tools/static/rejudge_rule.sh on a REAL shipped
# route (helper reaudit 2026-12-23): the judge must fail a route with a defect larger than anything the harness could hide.
#   RUNDIR  the RUNS of a rejudge_static.sh run of SPEC that came out CLEAN (its bq/hw/bq_K_S and bq/r/bq_K_S: the
#           rebuilt route, sdf / fasm checked).  Nothing there is modified; the defects are made in copies under OUT.
#   SPEC    that route's spec
# NEG-L (every route): the route's LONGEST trimmable kernel line (trim_lines.py --list, size from the judged sizes) cut to
#   ONE element by bits (trim_lines.py --partial, the spec's own trims applied with it, as board_rebuild.sh applies
#   them): a delay line shortened by (N - 1) elements, i.e. several ns, against margins of a few hundred ps.  The line is
#   chosen by size, never by name.  Must come out NOT-CLEAN with a gating row <= -300 ps.
# NEG-S (a route with a RAM read into a latch): every RAM read-data wire into a latch stretched x2.5 in the prjxray SDF
#   (research/data/signoff/icap/tests/stretch_do.py, icap's own NEG): only rule S reads those arcs.  Must come out
#   NOT-CLEAN with an S row below 0.  A route with no such wire prints "NEG-S n/a".
# CONTROL: the same copies without a defect must come out CLEAN (else the NEGs prove nothing).
# Prints one line per case: "<case> CAUGHT|MISSED|OK|BROKEN|n/a: <result.txt fields>"; exit 0 only if every case is
# CAUGHT / OK (n/a allowed for NEG-S).
set -uo pipefail
RD0=$(readlink -f "$1"); SPEC=$(readlink -f "$2"); OUT=$3
R=$(cd "$(dirname "$0")/../../.." && pwd); mkdir -p "$OUT"; OUT=$(cd "$OUT" && pwd)
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED); TR=$(get TRIMS); D=${K}_bench_gen
H0=$RD0/bq/hw/bq_${K}_$S; X0=$RD0/bq/r/bq_${K}_$S
[ -s "$H0/${D}_routed.untrimmed.json" ] && [ -s "$X0/xray.sdf" ] || { echo "BROKEN: no rebuilt route in $RD0"; exit 2; }
f() { sed -n "s/.*\b$1=\([^ ]*\).*/\1/p" "$2" | head -1; }
rc=0
mkcopy() {  # mkcopy NAME: hw / r copies (the hw dir's three files the rule reads; r: xray.sdf)
  rm -rf "$OUT/$1"; mkdir -p "$OUT/$1/hw" "$OUT/$1/r"
  cp "$H0/${D}_routed.json" "$H0/${D}_routed.untrimmed.json" "$H0/$D.sdf" "$H0/$D.fasm" "$H0/$D.untrimmed.fasm" "$OUT/$1/hw/"
  cp "$X0/xray.sdf" "$OUT/$1/r/"
}
# CONTROL
mkcopy ctl
RUNS=$OUT/ctl/runs "$R/research/tools/static/rejudge_rule.sh" "$OUT/ctl/hw" "$OUT/ctl/r" "$SPEC" "$OUT/ctl/out" "neg=control" > /dev/null 2>&1
st=$(f status "$OUT/ctl/out/result.txt")
if [ "$st" = CLEAN ]; then echo "CONTROL OK: $(cut -d' ' -f1-8 "$OUT/ctl/out/result.txt")"
else echo "CONTROL BROKEN (the route must be CLEAN without a defect): $(cut -c1-300 "$OUT/ctl/out/result.txt" 2>/dev/null)"; rc=1; fi
# NEG-L
mkcopy negl
TRS=""; [ -n "$TR" ] && [ "$TR" != - ] && TRS=$(cat "$R/$TR")
L=$(python3 "$R/research/tools/auto/trim_lines.py" --list "$H0/${D}_routed.untrimmed.json" 2>/dev/null | awk -F'\t' '$2 == "trimmable" && $1 ~ /^BD_SZ_BRIDGE_I_UDUT_/' \
    | while IFS=$'\t' read -r m _ n; do echo "$m $(sed -n "s/^\`define $m \([0-9]*\).*/\1/p" "$OUT/ctl/out/sizes_judged.vh")"; done \
    | awk '$2 >= 2' | sort -k2,2nr -k1,1 | head -1)
M=${L% *}; NM=${L#* }
if [ -z "$L" ]; then echo "NEG-L BROKEN: no trimmable kernel line of 2+ elements"; rc=1
else
  echo "$TRS" | grep -v "^$M=" | grep . > "$OUT/negl/trims.txt"; echo "$M=1" >> "$OUT/negl/trims.txt"
  python3 "$R/research/tools/auto/trim_lines.py" --partial "$OUT/negl/hw/${D}_routed.untrimmed.json" "$OUT/negl/hw/$D.untrimmed.fasm" \
    "$OUT/negl/hw/${D}_routed.json" "$OUT/negl/hw/$D.fasm" $(cat "$OUT/negl/trims.txt") > "$OUT/negl/trim.log" 2>&1
  if grep -q '^REFUSED' "$OUT/negl/trim.log"; then echo "NEG-L BROKEN: trim refused ($(grep -m1 '^REFUSED' "$OUT/negl/trim.log"))"; rc=1
  else
    sed "s|^TRIMS=.*|TRIMS=$OUT/negl/trims.txt|" "$SPEC" > "$OUT/negl/neg.spec"
    RUNS=$OUT/negl/runs "$R/research/tools/static/rejudge_rule.sh" "$OUT/negl/hw" "$OUT/negl/r" "$OUT/negl/neg.spec" "$OUT/negl/out" \
      "neg=line:$M:$NM->1" > /dev/null 2>&1
    st=$(f status "$OUT/negl/out/result.txt"); w=$(f worst "$OUT/negl/out/result.txt")
    dep=$(awk -F'\t' -v m="${M#BD_SZ_BRIDGE_I_UDUT_}" 'NR > 1 {print}' "$OUT/negl/out/gating.tsv" | head -3 | cut -f1-3 | tr '\t\n' ' ;')
    if [ "$st" = NOT-CLEAN ] && [ -n "$w" ] && [ "$w" != - ] && [ "$w" -le -300 ]; then
      echo "NEG-L CAUGHT ($M $NM -> 1 element): $(cut -d' ' -f1-3 "$OUT/negl/out/result.txt") $(f rows "$OUT/negl/out/result.txt") worst=$w; rows: $dep"
    else echo "NEG-L MISSED ($M $NM -> 1): $(cut -c1-300 "$OUT/negl/out/result.txt")"; rc=1; fi
  fi
fi
# NEG-S
mkcopy negs
if python3 "$R/research/data/signoff/icap/tests/stretch_do.py" "$X0/xray.sdf" "$OUT/negs/r/xray.sdf" 2.5 > "$OUT/negs/stretch.txt" 2>&1; then
  RUNS=$OUT/negs/runs "$R/research/tools/static/rejudge_rule.sh" "$OUT/negs/hw" "$OUT/negs/r" "$SPEC" "$OUT/negs/out" "neg=do_x2.5" > /dev/null 2>&1
  st=$(f status "$OUT/negs/out/result.txt"); ns=$(awk -F'\t' '$1 == "S" && $2 < 0' "$OUT/negs/out/gating.tsv" 2>/dev/null | grep -c .)
  if [ "$st" = NOT-CLEAN ] && [ "$ns" -ge 1 ]; then
    echo "NEG-S CAUGHT ($(cat "$OUT/negs/stretch.txt")): $(cut -d' ' -f1-3 "$OUT/negs/out/result.txt") S rows below 0: $ns ($(awk -F'\t' '$1 == "S" {printf "%s ", $2}' "$OUT/negs/out/gating.tsv"))"
  else echo "NEG-S MISSED: $(cut -c1-300 "$OUT/negs/out/result.txt")"; rc=1; fi
else echo "NEG-S n/a: $(cat "$OUT/negs/stretch.txt")"; fi
rm -rf "$OUT"/*/runs "$OUT"/*/hw "$OUT"/*/r/xray.sdf
exit $rc
