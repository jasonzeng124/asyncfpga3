#!/bin/bash
# ruleval_any.sh SPEC OLDTREE NEWTREE OUT -- research/tools/rulefast/ruleval.sh (2026-12-03, unchanged, quoted below its
# header) with ONE difference, for checking an exact rule speed-up on flow v30's routes (rulefast7 v3, research/data/
# speed/rule/README.md): the rebuilt route is used whether or not its SDF / trimmed-fasm md5 are the spec's. The question
# here is old code vs new code on the SAME inputs, and any deterministic v30 rebuild is a valid input for it; ruleval.sh's
# md5 gate guards claims about the shipped route, which this check does not make. Some v30 specs no longer rebuild byte for
# byte at HEAD (binary_search s1 cut1: sdf 39de5d0b, not 46615871), others carry the FASM=00000000 placeholder.
# The row gets one more column: route=as-spec, or route=rebuilt(<why not the spec's>) -- the md5 line board_rebuild
# printed; on such a route its trims may not be applied to the routed json (board_rebuild stops before them).
# Second difference: if trimset.py refuses the spec's trims on its sizes (some v30 specs' trims lengthen a line their
# start sizes hold shorter), the spec's sizes are used untrimmed, recorded as ',sizes=untrimmed(trimset_refused)'.
# --- ruleval.sh's header follows ---
# ruleval.sh SPEC OLDTREE NEWTREE OUT -- the sizing rule of two trees on one shipped route, byte for byte: the check
# npnr's rulefast.patch (npnr/data/rulefast/; corner_audit.py, ca_fast.py, cells/verify/skew.py, tighten.py) must pass
# on every kernel before it replaces the old code (research/FOR-NPNR.md 2026-12-03 22:33).
#   The route: research/tools/rebuild_prefix.sh SPEC (byte for byte, $TC as the caller sets it), its trimmed routed json,
#   its prjxray SDF (lane2.sh's), the spec's sizes with its trims applied (research/tools/ouredge/trimset.py).
#   The rule: corner_audit.py exactly as flow v18's in-place step runs it (research/tools/inplace/size_step.sh) under
#   v18's request environment (CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10, AUTO_GUARD_E 0.90,1.10 -> --guard-lo
#   0.90 --guard-hi 1.10, CA_JOBS=2), at 0.20 and 0.31, once with each tree's code.
#   Compared: every file each run writes (lines.tsv, negative_sized.tsv, sizes.vh, report.txt, verify.txt, tighten /
#   skew / arb_fork logs, ...) and its stdout, after replacing the two out paths and tree roots by one token and
#   dropping corner_audit's WALL line and skew's "walk() compiled / in Python" line (npnr's walkc: which walk ran; the
#   row's last column counts them in the new tree's stdout).
# Row (OUT/row.tsv): K S band0.20 band0.31 (SAME, or DIFFERENT: the files that differ) t_old t_new (s, both bands).
set -uo pipefail
SPEC=$(readlink -f "$1"); OT=$(cd "$2" && pwd); NT=$(cd "$3" && pwd); O=$4
mkdir -p "$O"; O=$(cd "$O" && pwd)
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1); D=${K}_bench_gen
Z=$OT/$(sed -n 's/^SIZES=//p' "$SPEC" | head -1); TRS=$(sed -n 's/^TRIMS=//p' "$SPEC" | head -1)
WS=$(sed -n 's/^SDF=//p' "$SPEC" | head -1)
row() { printf '%s\t%s\t%s\n' "$K" "$S" "$*" > "$O/row.tsv"; exit 0; }
BQ=$O/bq; HW=$BQ/hw/bq_${K}_$S
"$OT/research/tools/rebuild_prefix.sh" "$SPEC" "$BQ" rv > "$O/rebuild.txt" 2>&1 < /dev/null
RS=as-spec
grep -q "board_rebuild: $K seed $S OK" "$O/rebuild.txt" && [ "$(md5sum < "$HW/$D.sdf" 2>/dev/null | cut -c1-8)" = "$WS" ] \
  || RS="rebuilt($(tail -1 "$O/rebuild.txt" | grep -oE '(sdf|trimmed fasm) [0-9a-f]+, not [0-9a-f]+|[0-9]+ recorded trim\(s\) refused' | head -1 | tr ' ,()' '_._.'))"
[ "$RS" = "rebuilt()" ] && row "REBUILD-FAILED $(tail -1 "$O/rebuild.txt" | cut -c1-120)"
[ -s "$HW/${D}_routed.json" ] && [ -s "$BQ/r/bq_${K}_$S/xray.sdf" ] || row "REBUILD-FAILED (no routed json / xray sdf) $(tail -1 "$O/rebuild.txt" | cut -c1-100)"
C=$O/in/seed1; mkdir -p "$C/pnr"
cp "$BQ/r/bq_${K}_$S/xray.sdf" "$C/pnr/soak_xray.sdf" && cp "$HW/${D}_routed.json" "$C/pnr/soak_routed.json" || row "NO-INPUT"
T0=$O/trims.txt; if [ -n "$TRS" ] && [ "$TRS" != - ]; then cp "$OT/$TRS" "$T0"; else : > "$T0"; fi
python3 "$OT/research/tools/ouredge/trimset.py" sizes "$Z" "$T0" > "$C/pnr/sizes.vh" 2> "$O/trimset.err" \
  || { cp "$Z" "$C/pnr/sizes.vh" && RS="$RS,sizes=untrimmed(trimset_refused)"; } || row "NO-SIZES"
rule() {   # rule TREE NAME BAND
  local t0; t0=$(date +%s)
  BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
  CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=2 \
    python3 "$1/research/tools/corner_audit.py" "$C" --prefix bridge_i.udut. --band "$3" --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' \
      --guard-lo 0.90 --guard-hi 1.10 --out "$O/$2/rule_$3" > "$O/$2/stdout_$3.txt" 2>&1 < /dev/null
  echo $(( $(date +%s) - t0 )) > "$O/$2/t_$3"
}
mkdir -p "$O/old" "$O/new"
for b in 0.20 0.31; do rule "$OT" old "$b" & rule "$NT" new "$b" & wait; done
norm() { sed -e "s|$O/old|@OUT|g; s|$O/new|@OUT|g; s|$OT|@TREE|g; s|$NT|@TREE|g" -e '/^WALL /d' -e '/^skew: walk() \(compiled\|in Python\)/d' "$1"; }
res=()
for b in 0.20 0.31; do
  bad=""
  fl=$( { (cd "$O/old/rule_$b" 2>/dev/null && find . -type f); (cd "$O/new/rule_$b" 2>/dev/null && find . -type f); } | sort -u)
  [ -n "$fl" ] || bad="no-output"
  for f in $fl; do cmp -s <(norm "$O/old/rule_$b/$f" 2>/dev/null) <(norm "$O/new/rule_$b/$f" 2>/dev/null) && [ -f "$O/old/rule_$b/$f" ] && [ -f "$O/new/rule_$b/$f" ] || bad="$bad,${f#./}"; done
  cmp -s <(norm "$O/old/stdout_$b.txt") <(norm "$O/new/stdout_$b.txt") || bad="$bad,stdout"
  [ -z "$bad" ] && res+=("SAME") || res+=("DIFFERENT:${bad#,}")
done
to=$(( $(cat "$O/old/t_0.20") + $(cat "$O/old/t_0.31") )); tn=$(( $(cat "$O/new/t_0.20") + $(cat "$O/new/t_0.31") ))
wk=$(cat "$O"/new/stdout_*.txt | grep -o '^skew: walk() [a-z]*' | sort | uniq -c | awk '{printf "%s%s:%s", (NR>1?",":""), $4, $1}')
row "${res[0]}	${res[1]}	$to	$tn	${wk:-walk:unlogged}	route=$RS"
