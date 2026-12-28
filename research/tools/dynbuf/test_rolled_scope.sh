#!/bin/bash
# test_rolled_scope.sh [TREE] -- audit T272 A4-1b (12-23): a second dynbuf scope (the rolled-C fronts,
# research/data/dynbuf/rolled/) must flow through stage2.py and mkreq.py without touching scope_all's files:
#   S1  stage2.py finds a kernel/front's frequencies in milp_out's sibling milp_in_rolled/ (milp_in/ is read-only):
#       the kernel/front with freq_vec.csv there is NOT refused
#   S2  NEG: the kernel/front with no freq_vec.csv anywhere IS refused ("no frequencies")
#   M1  mkreq.py --wave-name omr: routes file OUTDIR/routes_omr.tsv, request dynbuf_omra.sh, which reads OUTDIR's routes
#       file and OUTDIR's fronts_manifest.sha256 (relative to R), never research/data/dynbuf/'s
#   M2  the manifest is a union: a line already in OUTDIR/fronts_manifest.sha256 stays; the scope's lines are added
#   M3  WAVE om needs no OUTDIR/front_milp_manifest.sha256
#   M4  the request header names the md5 of THIS tree's dynsta patch set (research/data/static/patches/dynsta/*.patch in
#       C-locale order, the farm's patches= stamp), not a hard-coded one; NEG: the same md5 in another locale's order
#       (en_US: '_' and '.' ignored) differs, so the check can tell the order
# Uses two staged on-merges arms of $SHARED/dyn38/milp_out (fill@front, ipow@front: helper dynfair's rolled staging) and a
# scratch dyn38 tree; nothing under $SHARED is written. TREE defaults to this checkout; HEAD's tools (990f17e0a7) fail.
# Prints PASS / FAIL per check; exit 1 on any FAIL.
set -uo pipefail
T=$(readlink -f "${1:-$(cd "$(dirname "$0")/../../.." && pwd)}")
W=$(mktemp -d "${TMPDIR:-/tmp}/trs.XXXXXX"); trap 'rm -rf "$W"' EXIT
bad=0; ok() { echo "PASS $1"; }; no() { echo "FAIL $1"; bad=1; }
for k in fill ipow; do
  [ -s "$SHARED/dyn38/milp_out/$k@front/om.tar.gz" ] || { echo "FAIL no staged arm $SHARED/dyn38/milp_out/$k@front/om.tar.gz"; exit 1; }
  mkdir -p "$W/dyn38/milp_out/$k@front"; cp "$SHARED/dyn38/milp_out/$k@front/om.tar.gz" "$W/dyn38/milp_out/$k@front/"
done
mkdir -p "$W/dyn38/milp_in_rolled/fill@front"; echo "srcBlock,dstBlock,numTransitions,is_backedge" > "$W/dyn38/milp_in_rolled/fill@front/freq_vec.csv"
mkdir -p "$W/out" "$W/dest" "$W/req"
printf '# kf\tkernel\tform\tfront\tfixroot\tmanifest\tenv\tset\n' > "$W/out/scope.tsv"
for k in fill ipow; do printf '%s@front\t%s\trolled\tfront\tSHARED:milp_in_rolled/fixhist/%s@front\tresearch/data/dynsil/k38/front_manifest.sha256\t-\theadline\n' $k $k $k >> "$W/out/scope.tsv"; done
python3 "$T/research/tools/dynbuf/stage2.py" "$W/out/scope.tsv" "$W/dyn38/milp_out" "$W/dest" "$W/out" > "$W/st2.log" 2>&1
rf() { awk -F'\t' -v k="$1" '!/^#/ && $1 == k {print $4}' "$W/out/refused.tsv" 2>/dev/null; }
[ -z "$(rf fill)" ] && [ -f "$W/out/refused.tsv" ] && ok "S1 frequencies found in milp_in_rolled/: fill not refused" || no "S1 fill refused: '$(rf fill)' ($(tail -1 "$W/st2.log"))"
[ "$(rf ipow)" = "no frequencies" ] && ok "S2 NEG: ipow (no freq_vec.csv) refused 'no frequencies'" || no "S2 ipow: '$(rf ipow)'"
echo "0000000000000000000000000000000000000000000000000000000000000000  ./front/zz_other_scope/hw.mlir" > "$W/out/fronts_manifest.sha256"
printf 'STHEAD\tx\nSTRESULT\tx\nSTTIME\tx\nSTRSS\tx\nMANDATE\tx\nSTWHO\tx\n' > "$W/out/header_vars.txt"
printf '# kernel\tfront\tform\tenv\tmanifest_of_front\tstaged\tname\talgo\tCP\tarms\tcycles_sum\tbuffers\tcensus\tkind_group\tkind_rep\thw_md5\n' > "$W/plc.tsv"
cp "$W/out/refused.tsv" "$W/refused.tsv"
# mkreq.py runs from the repo root it belongs to (R = TREE), OUTDIR inside it, as on the farm's checkout
O=$T/research/data/dynbuf/zz_test_rolled_$$; mkdir -p "$O"; cp "$W/out/scope.tsv" "$W/out/fronts_manifest.sha256" "$W/out/header_vars.txt" "$O/"
( cd "$T" && R=$T python3 research/tools/dynbuf/mkreq.py om "$O/scope.tsv" "$W/plc.tsv" "$O" "$W/req" --wave-name omr ) > "$W/mq.log" 2>&1
cp -r "$O" "$W/outd"; rm -rf "$O"
REL=research/data/dynbuf/zz_test_rolled_$$
q=$W/req/dynbuf_omra.sh
[ -s "$W/outd/routes_omr.tsv" ] && [ -s "$q" ] && grep -q "^RT=$REL/routes_omr.tsv;" "$q" && grep -q "grep -F \"  ./\$FR/\$K/\" $REL/fronts_manifest.sha256 " "$q" \
  && ! grep -q "research/data/dynbuf/fronts_manifest.sha256 |" "$q" && ok "M1 --wave-name omr: OUTDIR's routes_omr.tsv and fronts_manifest.sha256, request dynbuf_omra" \
  || no "M1 wave-name / OUTDIR paths ($(tail -1 "$W/mq.log"))"
grep -q "./front/zz_other_scope/hw.mlir" "$W/outd/fronts_manifest.sha256" 2>/dev/null && [ "$(grep -c '  ./front/fill/' "$W/outd/fronts_manifest.sha256")" -gt 10 ] \
  && ok "M2 manifest union: the other scope's line kept, fill's front lines added" || no "M2 manifest union"
[ ! -e "$W/outd/front_milp_manifest.sha256" ] && [ -s "$q" ] && ok "M3 WAVE om ran without front_milp_manifest.sha256" || no "M3 WAVE om needs front_milp_manifest.sha256"
PS=$T/research/data/static/patches/dynsta
want=$(cd "$PS" && LC_ALL=C bash -c 'cat *.patch' | md5sum | cut -c1-12)
[ -s "$q" ] && grep -q "(set md5 $want)" "$q" && ok "M4 the header names this tree's dynsta set md5 $want" \
  || no "M4 header set md5: '$(grep -o 'set md5 [^)]*' "$q" 2>/dev/null)' (want $want)"
alt=$(cd "$PS" && python3 -c "import glob,hashlib; fs=sorted(glob.glob('*.patch'), key=lambda f: f.replace('_', '').replace('.', '')); print(hashlib.md5(b''.join(open(f,'rb').read() for f in fs)).hexdigest()[:12])")
[ "$alt" != "$want" ] && echo "     (NEG: the set in en_US order ('_' and '.' ignored) is $alt: M4 tells the two apart)" || echo "     (note: the set's order does not change its md5 here)"
exit $bad
