#!/usr/bin/env bash
# test_attach.sh SHIPOUT_X2 SHIPOUT_U8 -- attach.sh on real ship outputs, with negatives (helper board80, item 80).
# Run from the repo root of a SCRATCH checkout with item 80's files (attach.sh writes specs, bits and LEFT_OUT rows into
# the tree; each case starts again from a copy of research/data/suite/board/v34c taken at the start, and the copy is put
# back at the end). SHIPOUT_X2 / SHIPOUT_U8: the OUT dirs of one ship_v34c task holding test_memory_12_s2 and one
# ship_v34cx8 task holding lfsrfind_s2 (the start test's; task 4 / task 3 of the lists).
#   POS     both shipped: 2 ATTACHED, every other listed route NOT-SHIPPED "no result dir", PART1.txt = the 2 routes,
#           0 check failures, exit 0
#   NEG 1   a second run: refused before anything (exit 1, "run once only")
#   NEG 2   test_memory_12_s2's task left "NOT SHIPPED (...)" (its ship_status.txt edited so): LEFT_OUT row with that
#           line, not in PART1.txt
#   NEG 3   lfsrfind_s2's .b64 text changed by one character: attach_bits.py REFUSES it (transport md5), LEFT_OUT row
#           "attach_bits.py: REFUSED", not in PART1.txt; with NEG 2 too, every part is EMPTY
#   NEG 4   vec/MD5SUMS's line for lfsrfind.hex changed: attach.sh's final check fails (exit 1)
set -uo pipefail
[ $# -eq 2 ] && [ -d "$1" ] && [ -d "$2" ] || { echo "usage: test_attach.sh SHIPOUT_X2 SHIPOUT_U8 (two existing dirs)"; exit 2; }
X2=$(readlink -f "$1"); U8=$(readlink -f "$2")
[ -n "$X2" ] && [ "$X2" != / ] && [ -n "$U8" ] && [ "$U8" != / ] || { echo "test_attach: bad SHIPOUT dir"; exit 2; }
D=research/data/suite/board/v34c; B=research/data/boardtool/bits/item80
[ -f "$D/attach.sh" ] || { echo "test_attach: run from the repo root of a checkout with $D"; exit 2; }
T=$(mktemp -d "${TMPDIR:-/tmp}/tatt.XXXXXX"); cp -a "$D" "$T/pristine"; bad=0
reset() { rm -rf "$D" "$B"; cp -a "$T/pristine" "$D"; }
stage() {  # stage DIR -- a RESULTS_ROOT with the two tasks
  mkdir -p "$1/results/ship_v34c/4" "$1/results/ship_v34cx8/3"
  cp -r "$X2"/. "$1/results/ship_v34c/4/"; cp -r "$U8"/. "$1/results/ship_v34cx8/3/"
}
chk() { if [ "$2" = y ]; then echo "ok   $1"; else echo "FAIL $1"; bad=$((bad + 1)); fi; }
nl=$(( $(grep -vc "^#" "$D/ship_v34c_list.txt") + $(grep -vc "^#" "$D/ship_v34cx8_list.txt") ))
# POS
reset; stage "$T/pos"; out=$("$D/attach.sh" "$T/pos" 2>&1); rc=$?
r=$(grep -v '^#' "$D/PART1.txt" 2>/dev/null | LC_ALL=C sort | paste -sd' ')
chk "POS: rc $rc, '$(echo "$out" | tail -1)'; PART1.txt: $r" \
  "$([ $rc = 0 ] && [ "$r" = "lfsrfind_s2 test_memory_12_s2" ] && echo "$out" | tail -1 | grep -q "2 ATTACHED, $((nl - 2)) NOT-SHIPPED (LEFT_OUT.tsv), 2 routes in 1 parts .*0 check failure" &&
     [ "$(grep -c 'NOT-SHIPPED (no result dir' "$D/LEFT_OUT.tsv")" = $((nl - 2)) ] && [ -f "$B/lfsrfind_s2.bit.xz" ] && [ -f "$B/test_memory_12_s2.bit.xz" ] && echo y)"
# NEG 1
out=$("$D/attach.sh" "$T/pos" 2>&1); rc=$?
chk "NEG 1 (second run): rc $rc, '$(echo "$out" | tail -1)'" "$([ $rc = 1 ] && echo "$out" | grep -q 'run once only' && echo y)"
# NEG 2
reset; stage "$T/n2"; echo "test_memory_12_s2: NOT SHIPPED (planted by test_attach.sh)" > "$T/n2/results/ship_v34c/4/test_memory_12_s2/ship_status.txt"
rm -f "$T/n2/results/ship_v34c/4/test_memory_12_s2/ship.txt"
out=$("$D/attach.sh" "$T/n2" 2>&1); rc=$?
chk "NEG 2 (not shipped): rc $rc, LEFT_OUT: $(grep '^test_memory_12_s2' "$D/LEFT_OUT.tsv" | cut -f6 | cut -c1-90)" \
  "$(grep -q '^test_memory_12_s2.*NOT-SHIPPED (test_memory_12_s2: NOT SHIPPED (planted' "$D/LEFT_OUT.tsv" && ! grep -qx test_memory_12_s2 "$D/PART1.txt" && grep -qx lfsrfind_s2 "$D/PART1.txt" && [ ! -f "$D/test_memory_12_s2.spec" ] && echo y)"
# NEG 3 (with NEG 2's task: no route ships)
reset; stage "$T/n3"; cp "$T/n2/results/ship_v34c/4/test_memory_12_s2/ship_status.txt" "$T/n3/results/ship_v34c/4/test_memory_12_s2/"
rm -f "$T/n3/results/ship_v34c/4/test_memory_12_s2/ship.txt"
f=$T/n3/results/ship_v34cx8/3/lfsrfind_s2/lfsrfind_s2.bit.xz.b64; c=$(head -c 200 "$f" | tail -c 1); [ "$c" = A ] && c2=B || c2=A
python3 -c "import sys; p=sys.argv[1]; b=bytearray(open(p,'rb').read()); b[199]=ord(sys.argv[2]); open(p,'wb').write(b)" "$f" "$c2"
out=$("$D/attach.sh" "$T/n3" 2>&1); rc=$?
chk "NEG 3 (bits text changed): rc $rc, '$(echo "$out" | tail -1)'; LEFT_OUT: $(grep '^lfsrfind_s2' "$D/LEFT_OUT.tsv" | cut -f6 | cut -c1-110)" \
  "$(grep -q '^lfsrfind_s2.*NOT-SHIPPED (attach_bits.py: REFUSED (.*changed in transport' "$D/LEFT_OUT.tsv" && [ ! -f "$D/PART1.txt" ] && echo "$out" | tail -1 | grep -q 'EMPTY, not to be filed: PART1 PART2' && echo y)"
# NEG 4
reset; stage "$T/n4"; sed -i -E 's/^[0-9a-f]{32}(  lfsrfind\.hex)$/00000000000000000000000000000000\1/' "$D/vec/MD5SUMS"
out=$("$D/attach.sh" "$T/n4" 2>&1); rc=$?
chk "NEG 4 (MD5SUMS changed): rc $rc, '$(echo "$out" | grep 'lfsrfind_s2: vec' | head -1)'" \
  "$([ $rc = 1 ] && echo "$out" | grep -q 'lfsrfind_s2: vec/lfsrfind.hex is not as MD5SUMS lists it' && echo y)"
reset; rm -rf "$B" "$T"
echo "test_attach: $([ $bad = 0 ] && echo "ALL PASS" || echo "$bad FAILED")"
[ $bad = 0 ]
