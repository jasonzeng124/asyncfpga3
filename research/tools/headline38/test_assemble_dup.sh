#!/bin/bash
# test_assemble_dup.sh [MODE] -- audit T274 C1-11: the full-suite assemblers (assemble_full_v30.sh, assemble_full_v32.sh)
# declare no rerun, so a duplicate (kernel, seed) row on one side of one group -- identical or conflicting -- must stop them
# (rc != 0). Before this check the first row silently won (rc 0).
# Each assembler runs in a mini checkout under $TMPDIR holding only its inputs (copied from this checkout; nothing in it is
# written). v32's inputs do not exist yet: v30's are used under v32's names, the validation's projected on the 37's
# columns (assemble_full_v30.sh's all-NA drop, done here because assemble_full_v32.sh lacks it).
# Cases per assembler: POS the unmodified inputs (rc 0); NEG-identical one ours row of the 37 given twice; NEG-conflicting
# one Dynamatic validation row given twice, the copy's sta_ps changed. A NEG must stop the assembler with the
# duplicate named.
#   MODE head    : the assemblers as committed at HEAD (git show HEAD:...) -> the NEGs FAIL before the C1-11 patch lands
#        patched : the assemblers in this checkout (default) -> must PASS
set -uo pipefail; KEEP=${KEEP:-}
MODE=${1:-patched}
R=$(cd "$(dirname "$0")/../../.." && pwd)
T=$(mktemp -d "${TMPDIR:-/tmp}/test_asm.XXXXXX"); [ -n "$KEEP" ] || trap 'rm -rf "$T"' EXIT; [ -n "$KEEP" ] && echo "kept: $T"
bad=0
chk() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
src() { if [ "$MODE" = head ]; then git -C "$R" show "HEAD:research/tools/headline38/$1"; else cat "$R/research/tools/headline38/$1"; fi; }
mk() {  # mk DIR VER
  local D=$1 H=$1/research/data/headline38 V=$1/research/data/validation/table W=$1/research/data/v32/val21
  mkdir -p "$D/research/tools/headline38" "$H" "$V" "$D/research/data/dynsil" "$W"
  cp "$R"/research/tools/headline38/{table38.py,bodycmp.py,suite_full.txt} "$D/research/tools/headline38/"
  src "assemble_full_$2.sh" > "$D/research/tools/headline38/assemble_full_$2.sh" || return 1
  cp "$R"/research/data/headline38/{ours_v30.tsv,dyn_v30s.tsv,dyn_v30best.tsv,table_v30s.txt,table_v30best.txt} "$H/"
  cp "$R"/research/data/validation/table/{ours_val.tsv,dyn_vals.tsv,dyn_valbest.tsv,calls.tsv,table_vals.txt,table_valbest.txt} "$V/"
  cp "$R/research/data/validation/tasks_dyn.txt" "$D/research/data/validation/"
  cp "$R/research/data/dynsil/k38_calls.tsv" "$D/research/data/dynsil/"
  [ "$2" = v32 ] || return 0
  # the 37's committed v32 table = table38.py on the 37's paired rows, as assemble_full_v30.sh writes it (sub_h37_table_*:
  # v32 compares with cmp, and the committed v30 table predates table38.py's handshake column)
  cp "$H/ours_v30.tsv" "$H/ours_v32.tsv"; cp "$R/research/data/v32/ADOPTED" "$D/research/data/v32/"
  cp "$R/research/tools/headline38/assemble_full_v30.sh" "$D/research/tools/headline38/" && bash "$D/research/tools/headline38/assemble_full_v30.sh" > /dev/null 2>&1 || return 1
  for v in s best; do cp "$H/dyn_v30$v.tsv" "$H/dyn_v32$v.tsv"; cp "$V/table_val$v.txt" "$W/table_val21_v32$v.txt"
    cp "$H/full_v30/sub_h37_table_$v.txt" "$H/table_v32$v.txt"; done; rm -rf "$H/full_v30"
  python3 - "$H/ours_v30.tsv" "$V/ours_val.tsv" "$W/ours_val21_v32.tsv" "$H/dyn_v30s.tsv" "$V/dyn_vals.tsv" "$W/dyn_val21_v32s.tsv" \
           "$H/dyn_v30best.tsv" "$V/dyn_valbest.tsv" "$W/dyn_val21_v32best.tsv" <<'PY'
import sys
a = sys.argv[1:]
for want_p, src_p, out_p in zip(a[0::3], a[1::3], a[2::3]):
    want = open(want_p).readline().rstrip("\n").split("\t")
    L = open(src_p).read().rstrip("\n").split("\n"); h = L[0].split("\t"); R = [l.split("\t") for l in L[1:]]
    for c in h:
        assert c in want or all(r[h.index(c)] == "NA" for r in R), "%s: column %s not all NA" % (src_p, c)
    with open(out_p, "w") as f:
        f.write("\t".join(want) + "\n"); f.writelines("\t".join(r[h.index(c)] for c in want) + "\n" for r in R)
PY
}
dup() {  # dup FILE [COLUMN]: append a copy of the first data row (with COLUMN's value changed, if given)
  awk -F'\t' -v OFS='\t' -v c="${2:-}" 'NR == 1 {for (i = 1; i <= NF; i++) if ($i == c) j = i} {print} NR == 2 {r = $0; if (j) {$j = $j + 1000; r = $0}}
    END {print r}' "$1" > "$1.new" && mv "$1.new" "$1"; }
for VER in v30 v32; do
  if [ $VER = v30 ]; then O37=research/data/headline38/ours_v30.tsv; DVAL=research/data/validation/table/dyn_vals.tsv
  else O37=research/data/headline38/ours_v32.tsv; DVAL=research/data/v32/val21/dyn_val21_v32s.tsv; fi
  for CASE in pos identical conflicting; do
    D=$T/$VER-$CASE; mk "$D" $VER || { echo "FAIL $VER: cannot build the mini checkout"; bad=1; continue; }
    case $CASE in identical) dup "$D/$O37" ;; conflicting) dup "$D/$DVAL" sta_ps ;; esac
    bash "$D/research/tools/headline38/assemble_full_$VER.sh" > "$D/out.txt" 2> "$D/err.txt"; rc=$?
    if [ $CASE = pos ]; then
      chk "$VER POS unmodified inputs: rc $rc, CHECKS $(grep -c SAME "$D/research/data/headline38/full_$VER/CHECKS.txt" 2>/dev/null) SAME" \
          '[ $rc = 0 ] && ! grep -q DIFFERS "$D/research/data/headline38/full_$VER/CHECKS.txt"'
    else
      chk "$VER NEG-$CASE duplicate row stops the assembler (rc $rc: $(grep -o 'duplicate.*' "$D/err.txt" | cut -c1-90))" \
          '[ $rc != 0 ] && grep -q "duplicate (kernel, seed) rows.*($CASE)" "$D/err.txt"'
    fi
  done
done
exit $bad
