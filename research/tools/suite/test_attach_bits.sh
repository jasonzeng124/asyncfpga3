#!/usr/bin/env bash
# test_attach_bits.sh -- research/tools/suite/attach_bits.py on synthetic farm tasks (a made-up bitstream packed by
# bitcfg.py exactly as ship_bit.sh packs it): --bit-ref as a repo-relative directory (the bits committed with the specs,
# research/data/boardtool/bits/ITEM) and as git:REF:DIR; the spec's BIT / BITCFG / NEXTPNR lines, the filled FASM, the
# source task, SHIPPED.tsv in both directories; and the refusals: bad --bit-ref forms (exit 2), a route attached twice,
# a base64 character changed in transport, a wrong BITCFG, another sdf. Prints "test_attach_bits: N of N ok"; exit 0
# only then. Needs python3 only; writes under a temp dir.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); A=$R/research/tools/suite/attach_bits.py; B=$R/research/tools/suite/bitcfg.py
T=$(mktemp -d "${TMPDIR:-/tmp}/tab.XXXXXX"); trap 'rm -rf "$T"' EXIT
n=0; ok=0
t() { n=$((n + 1)); if eval "$2"; then ok=$((ok + 1)); echo "ok   $1"; else echo "FAIL $1"; fi; }
mkbit() {   # mkbit OUT SALT: a well-formed .bit (header fields a-d, field e = payload with the sync word)
  python3 -I - "$1" "$2" <<'PY'
import sys, struct
out, salt = sys.argv[1], sys.argv[2].encode()
def f(k, v): v = v + b"\0"; return k + struct.pack(">H", len(v)) + v
pay = b"\xff" * 16 + b"\xaa\x99\x55\x66" + bytes((i * 7 + len(salt)) & 255 for i in range(4000)) + salt
b = b"\x00\x09" + b"\x0f\xf0" * 4 + b"\x00" + b"\x00\x01" + f(b"a", b"/tmp/task/x.frames;Generator=xc7frames2bit") \
    + f(b"b", b"xc7z010clg400-1") + f(b"c", b"2026/12/23") + f(b"d", b"01:02:03") + b"e" + struct.pack(">I", len(pay)) + pay
open(out, "wb").write(b)
PY
}
mktask() {   # mktask DIR K SEED SALT SDF: a farm task dir (ship.txt + K_sS.bit.xz.b64) and its source spec
  local d=$1 k=$2 s=$3; mkdir -p "$d"
  mkbit "$T/$k$s.bit" "$4"
  python3 "$B" pack "$T/$k$s.bit" "$d/${k}_s$s.bit.xz.b64" > /dev/null
  local cfg; cfg=$(python3 "$B" md5 "$T/$k$s.bit" | sed 's/^BITCFG=\([0-9a-f]*\).*/\1/')
  printf 'K=%s\nSEED=%s\nSDF=%s\nFASM=00000000\n' "$k" "$s" "$5" > "$T/${k}_s$s.spec"
  printf '# ship_bit.sh (synthetic)\nSPEC=%s\nK=%s\nSEED=%s\nSDF=%s\nFASM=%s\nBITCFG=%s\nFILE=%s\nFILE_MD5=%s\nTREE=%s\nNEXTPNR=%s\nPRJXRAY_SEGBITS=%s\n' \
    "$T/${k}_s$s.spec" "$k" "$s" "$5" 0123456789abcdef0123456789abcdef "$cfg" "${k}_s$s.bit.xz.b64" \
    "$(md5sum < "$d/${k}_s$s.bit.xz.b64" | cut -c1-32)" 9108505565f78bcb51b6a669551ace5c9571fcf1 8eb763d9512916cd d2da37c18c381f99 > "$d/ship.txt"
}
mktask "$T/results/reqA/1" tk 2 one aaaa0001
mktask "$T/results/reqA/2" tk 3 two aaaa0002
mktask "$T/results/reqA/3" tk 4 three aaaa0003
REF=research/data/boardtool/bits/itemT
out=$(python3 "$A" --bit-ref $REF "$T/specs" "$T/stage" "$T/results/reqA/1" "$T/results/reqA/2"); rc=$?
t "repo-relative --bit-ref: both routes ATTACHED, exit 0" '[ $rc = 0 ] && [ "$(grep -c ": ATTACHED $REF/tk_s[23].bit.xz" <<< "$out")" = 2 ]'
c2=$(sed -n 's/^BITCFG=//p' "$T/results/reqA/1/ship.txt")
t "spec: BIT= the repo path, BITCFG=, NEXTPNR=, FASM filled" 'grep -qx "BIT=$REF/tk_s2.bit.xz" "$T/specs/tk_s2.spec" && grep -qx "BITCFG=$c2" "$T/specs/tk_s2.spec" && grep -qx "NEXTPNR=8eb763d9512916cd" "$T/specs/tk_s2.spec" && grep -qx "FASM=01234567" "$T/specs/tk_s2.spec"'
t "spec comment names the farm task, no local path" 'grep -q "from results/reqA/1 (ship.txt: tree 9108505565" "$T/specs/tk_s2.spec" && ! grep -q "$T/results" "$T/specs/tk_s2.spec"'
t "staged file decodes to the BITCFG" 'python3 "$B" check "$T/stage/tk_s2.bit.xz" "$c2" > /dev/null'
t "SHIPPED.tsv: header + 2 rows, same in both dirs" 'cmp -s "$T/specs/SHIPPED.tsv" "$T/stage/SHIPPED.tsv" && [ "$(grep -c . "$T/specs/SHIPPED.tsv")" = 3 ] && head -1 "$T/specs/SHIPPED.tsv" | grep -q "^#route	source	nextpnr	bitcfg	xz_md5"'
t "SHIPPED.tsv row: source, nextpnr, bitcfg, the file md5 and bytes" 'awk -F"\t" -v m="$(md5sum < "$T/stage/tk_s2.bit.xz" | cut -c1-32)" -v b="$(stat -c %s "$T/stage/tk_s2.bit.xz")" -v c="$c2" "\$1==\"tk_s2\" && \$2==\"results/reqA/1\" && \$3==\"8eb763d9512916cd\" && \$4==c && \$5==m && \$6==b && \$9==\"$REF/tk_s2.bit.xz\"" "$T/specs/SHIPPED.tsv" | grep -q .'
out=$(python3 "$A" --bit-ref "$REF" "$T/specs" "$T/stage" "$T/results/reqA/1"); rc=$?
t "NEG: the same route again is REFUSED, no second row" '[ $rc = 1 ] && grep -q "tk_s2: REFUSED (.*already in" <<< "$out" && [ "$(grep -c "^tk_s2	" "$T/specs/SHIPPED.tsv")" = 1 ]'
out=$(python3 "$A" --bit-ref git:origin/claude/bits:itemT "$T/specs_g" "$T/stage_g" "$T/results/reqA/3"); rc=$?
t "git:REF:DIR --bit-ref still works" '[ $rc = 0 ] && grep -qx "BIT=git:origin/claude/bits:itemT/tk_s4.bit.xz" "$T/specs_g/tk_s4.spec"'
mktask "$T/results/reqA/7" tk 1005 five aaaa0005; mv "$T/tk_s1005.spec" "$T/tk_s5.spec"
sed -i "s#^SPEC=.*#SPEC=$T/tk_s5.spec#" "$T/results/reqA/7/ship.txt"
out=$(python3 "$A" --bit-ref "$REF" "$T/specs" "$T/stage" "$T/results/reqA/7"); rc=$?
t "a retry's placer seed (SEED=1005 in tk_s5.spec): the route keeps the spec's name tk_s5" '[ $rc = 0 ] && grep -qx "BIT=$REF/tk_s5.bit.xz" "$T/specs/tk_s5.spec" && grep -qx "SEED=1005" "$T/specs/tk_s5.spec" && [ -f "$T/stage/tk_s5.bit.xz" ] && [ ! -e "$T/specs/tk_s1005.spec" ]'
for bad in /abs/dir ../up research/../x git:onlyref git::dir ""; do
  python3 "$A" --bit-ref "$bad" "$T/specs_b" "$T/stage_b" "$T/results/reqA/3" > "$T/bad.txt" 2>&1; rc=$?
  t "NEG: --bit-ref '$bad' is a usage error (exit 2), nothing written" '[ $rc = 2 ] && [ ! -e "$T/specs_b/tk_s4.spec" ]'
done
cp -r "$T/results/reqA/3" "$T/results/reqA/4"; f=$T/results/reqA/4/tk_s4.bit.xz.b64
python3 -I -c "import sys; p=sys.argv[1]; b=bytearray(open(p,'rb').read()); i=200; b[i]=ord('A') if b[i]!=ord('A') else ord('B'); open(p,'wb').write(b)" "$f"
out=$(python3 "$A" --bit-ref "$REF" "$T/specs_n" "$T/stage_n" "$T/results/reqA/4"); rc=$?
t "NEG: one base64 character changed in transport is REFUSED" '[ $rc = 1 ] && grep -q "tk_s4: REFUSED (the text.s md5" <<< "$out" && [ ! -e "$T/specs_n/tk_s4.spec" ] && [ ! -e "$T/stage_n/tk_s4.bit.xz" ]'
cp -r "$T/results/reqA/3" "$T/results/reqA/5"; sed -i 's/^BITCFG=.*/BITCFG=00000000000000000000000000000000/' "$T/results/reqA/5/ship.txt"
out=$(python3 "$A" --bit-ref "$REF" "$T/specs_n" "$T/stage_n" "$T/results/reqA/5"); rc=$?
t "NEG: a ship.txt BITCFG that is not the file's is REFUSED" '[ $rc = 1 ] && grep -q "tk_s4: REFUSED (decoded BITCFG" <<< "$out"'
cp -r "$T/results/reqA/3" "$T/results/reqA/6"; sed -i 's/^SDF=.*/SDF=bbbb0003/' "$T/results/reqA/6/ship.txt"
out=$(python3 "$A" --bit-ref "$REF" "$T/specs_n" "$T/stage_n" "$T/results/reqA/6"); rc=$?
t "NEG: a ship.txt sdf that is not the spec's is REFUSED" '[ $rc = 1 ] && grep -q "tk_s4: REFUSED (ship.txt sdf bbbb0003, the spec.s aaaa0003" <<< "$out"'
t "NEG: no refused route left a row" '[ "$(grep -c . "$T/specs_n/SHIPPED.tsv")" = 1 ]'
echo "test_attach_bits: $ok of $n ok"
[ "$ok" = "$n" ]
