#!/bin/bash
# test_body_guards.sh [TREE] -- helper dynfair (12-23): mkreq.py's route-body template research/tools/dynbuf/req/route_body.sh
# carries helper dynwave's four v34.1b guards, so every request generated from it (the rolled / port-B / pick waves)
# refuses a checkout that lacks a v34.1b fix, as dynwave's drafts do; the template is not a fork of those drafts.
#   G0  the template's lines between the dynsta patch loop and PMD5= are byte-identical to the guard lines of every
#       committed dynwave draft (TREE/research/data/dynbuf/dynwave/drafts/dynrj341b_*.sh; they must agree among
#       themselves) and come right after the loop's `done` (the patch set is applied before the tokens are read)
#   G1-G4  the template's guard lines, run in a scratch copy of the four files they read (TREE's fasm2net.py,
#       xray_delay.py, wrap38.py; dynsta_cols.sh with TREE's runtime dynsta_cols.patch applied, as the loop does):
#       no refusal with every file as in TREE; with guard i's token deleted from its file (the fix reversed), the
#       refusal is status=FLOW-FAILED reason=<guard i's reason>, and with all four deleted the FIRST guard's reason
#   N1  NEG of G0's check: the same comparison on a copy of the template without guard 3 reports a mismatch
# Prints PASS / FAIL per check; exit 1 on any FAIL. A template without the guards (land341b n6, HEAD) fails G0-G4.
set -uo pipefail
T=$(readlink -f "${1:-$(cd "$(dirname "$0")/../../../.." && pwd)}")
TPL=$T/research/tools/dynbuf/req/route_body.sh
W=$(mktemp -d "${TMPDIR:-/tmp}/tbg.XXXXXX"); trap 'rm -rf "$W"' EXIT
bad=0; ok() { echo "PASS $1"; }; no() { echo "FAIL $1"; bad=1; }
REASONS="fasm2net-constlut-fix-not-in-checkout dynsta-clock-band-not-in-patch-set carry4-di-arcs-not-in-checkout portb-read-first-not-in-checkout"
guards() {  # the non-comment lines between the patch loop's `done` and PMD5= of a body ($1)
  awk 'f && /^PMD5=/ {exit} f && !/^#/ {print} /^done$/ {f=1}' "$1"; }
ls "$T"/research/data/dynbuf/dynwave/drafts/dynrj341b_*.sh > /dev/null 2>&1 || { echo "FAIL no dynwave drafts in $T"; exit 1; }
for d in "$T"/research/data/dynbuf/dynwave/drafts/dynrj341b_*.sh; do guards "$d" | md5sum; done | sort -u > "$W/ref.md5"
REF=$(ls "$T"/research/data/dynbuf/dynwave/drafts/dynrj341b_*.sh | head -1); guards "$REF" > "$W/ref.txt"
g0() { [ "$(wc -l < "$W/ref.md5")" = 1 ] && [ "$(grep -c . "$W/ref.txt")" = 4 ] && guards "$1" | cmp -s - "$W/ref.txt"; }
g0 "$TPL" && ok "G0 the template's guard lines = dynwave's drafts' ($(wc -l < "$W/ref.txt") lines, $(ls "$T"/research/data/dynbuf/dynwave/drafts/dynrj341b_*.sh | wc -l) drafts agree)" \
  || no "G0 template guard lines differ from dynwave's drafts ($(guards "$TPL" | grep -c .) lines in the template, $(wc -l < "$W/ref.md5") distinct draft sets)"
grep -v 'carry_di_lines' "$TPL" > "$W/tpl_no3.sh"
! g0 "$W/tpl_no3.sh" && ok "N1 NEG: a template without guard 3 fails G0's check" || no "N1 G0's check cannot fail"
mk() {  # a scratch tree with the four files as in TREE (dynsta_cols.sh patched by the runtime patch)
  rm -rf "$W/t"; mkdir -p "$W/t/cells/gls/fid" "$W/t/research/tools/static" "$W/t/research/tools/dyn38"
  cp "$T/cells/gls/fid/fasm2net.py" "$T/cells/gls/fid/xray_delay.py" "$W/t/cells/gls/fid/"
  cp "$T/research/tools/dyn38/wrap38.py" "$W/t/research/tools/dyn38/"
  cp "$T/research/tools/static/dynsta_cols.sh" "$W/t/research/tools/static/"
  ( cd "$W/t" && { git apply -R --check --include=research/tools/static/dynsta_cols.sh "$T/research/data/static/patches/dynsta/dynsta_cols.patch" 2> /dev/null \
      || git apply --include=research/tools/static/dynsta_cols.sh "$T/research/data/static/patches/dynsta/dynsta_cols.patch"; } ) || echo "mk: dynsta_cols.patch does not apply"; }
run() {  # the template's guard lines in the scratch tree; prints the refusal reason or 'none'
  { echo 'set -uo pipefail'; echo 'fail() { echo "status=FLOW-FAILED reason=$1" > "$OUT/result.txt"; exit 0; }'; guards "$TPL"; } > "$W/g.sh"
  rm -f "$W/result.txt"; ( cd "$W/t" && OUT=$W bash "$W/g.sh" > /dev/null 2>&1 )
  [ -s "$W/result.txt" ] && sed -n 's/^status=FLOW-FAILED reason=//p' "$W/result.txt" || echo none; }
FILES="cells/gls/fid/fasm2net.py research/tools/static/dynsta_cols.sh cells/gls/fid/xray_delay.py research/tools/dyn38/wrap38.py"
TOKS=("driven on the board by a LUT whose function is that" "--clock band" "def carry_di_lines" '.WRITE_MODE_B(\"READ_FIRST\")')
mk; r=$(run); n=$(guards "$TPL" | grep -c .)
[ "$r" = none ] && [ "$n" -ge 4 ] && ok "G1 every file as in TREE: no refusal ($n guard lines run)" || no "G1 TREE's files: refusal '$r', $n guard lines"
i=0; allok=1
for f in $FILES; do
  want=$(echo $REASONS | cut -d' ' -f$((i + 1))); mk
  grep -vF -- "${TOKS[$i]}" "$W/t/$f" > "$W/x" && cp "$W/x" "$W/t/$f"
  r=$(run); [ "$r" = "$want" ] || { allok=0; echo "     guard $((i + 1)): token deleted from $f -> '$r' (want $want)"; }
  i=$((i + 1))
done
[ $allok = 1 ] && ok "G2 each token deleted alone -> its own reason (4 / 4)" || no "G2 a deleted token is not refused with its reason"
mk; i=0; for f in $FILES; do grep -vF -- "${TOKS[$i]}" "$W/t/$f" > "$W/x" && cp "$W/x" "$W/t/$f"; i=$((i + 1)); done
r=$(run); [ "$r" = fasm2net-constlut-fix-not-in-checkout ] && ok "G3 all four deleted -> the first guard's reason" || no "G3 all deleted -> '$r'"
awk '/^done$/ {d=NR} /^PMD5=/ {p=NR} END {exit !(d && p && p > d)}' "$TPL" && [ "$(awk '/^done$/ {f=1; next} f && !/^#/ {print; exit}' "$TPL" | grep -c 'fasm2net')" = 1 ] \
  && ok "G4 the guards follow the patch loop's done (tokens read after the dynsta set is applied)" || no "G4 guard position"
exit $bad
