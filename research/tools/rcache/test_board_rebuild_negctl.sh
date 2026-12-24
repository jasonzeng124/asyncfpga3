#!/bin/bash
# test_board_rebuild_negctl.sh MODE SPEC WORK -- board_rebuild.sh's negative controls on a REAL route whose entry exists
# in $RCACHE_DIR (or $SHARED/rcache): the entry is made wrong in one way, board_rebuild.sh runs, and the test checks that
# the wrong entry was refused, the route built, the spec's checks passed on the build, and the entry replaced by one that
# checks. Costs one full rebuild. $TC must be the toolchain that routed SPEC.
#   MODE sdf    the entry re-packed with ONE byte of its SDF changed and a manifest that agrees (rcache.py's own checks
#               pass): the spec's SDF check must fail on it ("REFUSED by the spec's check: sdf X, not Y")
#   MODE fasm   the same with one byte of the untrimmed fasm changed (the SDF still the spec's): the trimmed-fasm check
#               must fail on it (needs a spec with a real FASM md5, not the placeholder 00000000)
#   MODE flip   one byte of the packed file flipped: rcache.py must refuse it ("rcache: REFUSED ... md5 ...")
# Prints PASS / FAIL lines; exit 1 on any FAIL. WORK: BQ_RUNS and the saved entries.
set -uo pipefail
MODE=$1; SPEC=$(readlink -f "$2"); W=$3; mkdir -p "$W"; W=$(cd "$W" && pwd)
T=$(cd "$(dirname "$0")" && pwd); R=$(cd "$T/../../.." && pwd); RCP=$T/rcache.py
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; export TC
N=$(python3 "$RCP" key-ours "$SPEC") || { echo "FAIL no key"; exit 1; }
CD=${RCACHE_DIR:-$SHARED/rcache}; E=$CD/$N.rc
python3 "$RCP" check "$N" > /dev/null || { echo "FAIL $N: no good entry to start from"; exit 1; }
cp "$E" "$W/good.rc"
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1); D=${K}_bench_gen
case $MODE in
  sdf|fasm)
    python3 - "$E" "$MODE" "$D" <<'PY'
import io, json, hashlib, subprocess, sys, tarfile
p, mode, D = sys.argv[1:]
raw = subprocess.run(['zstd', '-q', '-d', '-c', p], capture_output=True, check=True).stdout
ms = []
with tarfile.open(fileobj=io.BytesIO(raw), mode='r:') as t:
    for ti in t:
        ms.append((ti, t.extractfile(ti).read()))
man = json.loads(ms[0][1]); idx = {m['path']: m for m in man['members']}
tgt = 'hw/%s.sdf' % D if mode == 'sdf' else 'hw/%s.fasm' % D
out = []
for ti, d in ms[1:]:
    if ti.name == tgt:
        if mode == 'sdf':   # one delay digit of the first INTERCONNECT line
            i = d.index(b'INTERCONNECT'); j = d.index(b'(', d.index(b')', i)) + 1
            while not d[j:j + 1].isdigit(): j += 1
            d = d[:j] + (b'1' if d[j:j + 1] != b'1' else b'2') + d[j + 1:]
        else:               # one LUT INIT bit of the first INIT line (a different circuit, the same placement)
            i = d.index(b'INIT['); k = d.index(b"'b", i) + 2
            d = d[:k] + (b'1' if d[k:k + 1] == b'0' else b'0') + d[k + 1:]
        idx[ti.name]['md5'] = hashlib.md5(d).hexdigest(); idx[ti.name]['size'] = len(d)
    out.append((ti.name, d, ti.mode))
mb = json.dumps(man, indent=1, sort_keys=True).encode()
buf = io.BytesIO()
with tarfile.open(fileobj=buf, mode='w:', format=tarfile.PAX_FORMAT) as t:
    for n, d, mo in [('MANIFEST.json', mb, 0o644)] + out:
        ti = tarfile.TarInfo(n); ti.size = len(d); ti.mode = mo; t.addfile(ti, io.BytesIO(d))
open(p + '.tmp', 'wb').write(subprocess.run(['zstd', '-q', '-c'], input=buf.getvalue(), capture_output=True, check=True).stdout)
import os; os.replace(p + '.tmp', p)
PY
    python3 "$RCP" check "$N" > "$W/check_bad.txt" 2>&1 && echo "PASS (control) the wrong entry passes rcache.py's own checks: $(cat "$W/check_bad.txt" | cut -c1-120)" \
      || { echo "FAIL the defect maker broke the archive: $(cat "$W/check_bad.txt")"; exit 1; };;
  flip)
    python3 - "$E" <<'PY'
import sys; p = sys.argv[1]; b = bytearray(open(p, 'rb').read()); b[len(b) // 3] ^= 0x10; open(p, 'wb').write(b)
PY
    python3 "$RCP" check "$N" > "$W/check_bad.txt" 2>&1 && { echo "FAIL a flipped byte passes rcache.py check"; exit 1; } \
      || echo "PASS rcache.py check refuses the flipped entry: $(cut -c1-140 "$W/check_bad.txt")";;
  *) echo "usage: MODE sdf|fasm|flip"; exit 2;;
esac
cp "$E" "$W/bad.rc"
TIMEFORMAT='%R %U %S'
{ time env BQ_RUNS="$W/bq" BQ_LANE="ng_$MODE" "$R/research/tools/suite/board_rebuild.sh" "$SPEC" > "$W/rebuild.txt" 2>&1 < /dev/null ; } 2> "$W/time.txt"
NF=0
chk() { if grep -qE "$1" "$W/rebuild.txt"; then echo "PASS $2: $(grep -E "$1" "$W/rebuild.txt" | head -1 | cut -c1-200)"; else echo "FAIL $2"; NF=$((NF + 1)); fi; }
case $MODE in
  sdf)  chk '^board_rebuild: rcache entry .* REFUSED by the spec.s check: sdf [0-9a-f]{8}, not ' "the spec's SDF check fails on the wrong entry";;
  fasm) chk '^board_rebuild: rcache entry .* REFUSED by the spec.s check: trimmed fasm [0-9a-f]{8}, not ' "the trimmed-fasm check fails on the wrong entry";;
  flip) chk '^board_rebuild: rcache REFUSED .*md5|^board_rebuild: rcache REFUSED .*(unreadable|zstd)' "rcache.py refuses the corrupt entry";;
esac
chk "^board_rebuild: rcache .*filled $N" "the route was built and the entry replaced"
chk "^board_rebuild: $K seed $S OK" "the rebuild passed the spec's checks"
ls "$CD/$N.rc.refused."* > /dev/null 2>&1 && echo "PASS the wrong entry was moved aside: $(ls "$CD/$N.rc.refused."* | tail -1)" || { echo "FAIL no refused copy"; NF=$((NF + 1)); }
python3 "$RCP" check "$N" > "$W/check_new.txt" 2>&1 && ! cmp -s "$E" "$W/bad.rc" && echo "PASS the new entry checks: $(cut -c1-140 "$W/check_new.txt")" || { echo "FAIL new entry: $(cat "$W/check_new.txt")"; NF=$((NF + 1)); }
echo "# negctl $MODE $N: wall/user/sys $(tail -1 "$W/time.txt"); $NF FAIL"
[ "$NF" = 0 ]
