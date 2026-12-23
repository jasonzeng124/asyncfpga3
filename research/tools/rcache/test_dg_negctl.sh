#!/bin/bash
# test_dg_negctl.sh MODE PART N WORK -- dg_task.sh's negative controls on a REAL Dynamatic route whose entry exists in
# $RCACHE_DIR (or $SHARED/rcache): the entry is made wrong, dg_task.sh runs (the whole task), and the test checks that the
# wrong entry was refused, the route built, the route check passed on the build, and the entry replaced.
#   MODE route  the entry re-packed with route/route.txt's synth LUT count changed by one and a manifest that agrees
#               (rcache.py's own checks pass: the entry claims another route): the route check must fail on it
#   MODE flip   one byte of the packed file flipped: rcache.py must refuse it
# $TC: the Dynamatic image's toolchain (nextpnr 6e5d224472232d5d). Prints PASS / FAIL; exit 1 on any FAIL.
set -uo pipefail
MODE=$1; PT=$2; N=$3; W=$4; mkdir -p "$W"; W=$(cd "$W" && pwd)
T=$(cd "$(dirname "$0")" && pwd); R=$(cd "$T/../../.." && pwd); RCP=$T/rcache.py
NM=$(python3 "$RCP" key-dyn "$PT" "$N") || { echo "FAIL no key"; exit 1; }
CD=${RCACHE_DIR:-$SHARED/rcache}; E=$CD/$NM.rc
python3 "$RCP" check "$NM" > /dev/null || { echo "FAIL $NM: no good entry to start from"; exit 1; }
cp "$E" "$W/good.rc"
case $MODE in
  route)
    python3 - "$E" <<'PY'
import io, json, hashlib, re, subprocess, sys, tarfile, os
p = sys.argv[1]
raw = subprocess.run(['zstd', '-q', '-d', '-c', p], capture_output=True, check=True).stdout
ms = []
with tarfile.open(fileobj=io.BytesIO(raw), mode='r:') as t:
    for ti in t:
        ms.append((ti, t.extractfile(ti).read()))
man = json.loads(ms[0][1]); idx = {m['path']: m for m in man['members']}
out = []
for ti, d in ms[1:]:
    if ti.name == 'b/route/route.txt':
        d = re.sub(rb'synth LUTs (\d+)', lambda m: b'synth LUTs %d' % (int(m.group(1)) + 1), d, count=1)
        idx[ti.name]['md5'] = hashlib.md5(d).hexdigest(); idx[ti.name]['size'] = len(d)
    out.append((ti.name, d, ti.mode))
mb = json.dumps(man, indent=1, sort_keys=True).encode()
buf = io.BytesIO()
with tarfile.open(fileobj=buf, mode='w:', format=tarfile.PAX_FORMAT) as t:
    for n, d, mo in [('MANIFEST.json', mb, 0o644)] + out:
        ti = tarfile.TarInfo(n); ti.size = len(d); ti.mode = mo; t.addfile(ti, io.BytesIO(d))
open(p + '.tmp', 'wb').write(subprocess.run(['zstd', '-q', '-c'], input=buf.getvalue(), capture_output=True, check=True).stdout)
os.replace(p + '.tmp', p)
PY
    python3 "$RCP" check "$NM" > "$W/check_bad.txt" 2>&1 && echo "PASS (control) the wrong entry passes rcache.py's own checks" \
      || { echo "FAIL the defect maker broke the archive: $(cat "$W/check_bad.txt")"; exit 1; };;
  flip)
    python3 - "$E" <<'PY'
import sys; p = sys.argv[1]; b = bytearray(open(p, 'rb').read()); b[len(b) // 3] ^= 0x10; open(p, 'wb').write(b)
PY
    python3 "$RCP" check "$NM" > "$W/check_bad.txt" 2>&1 && { echo "FAIL a flipped byte passes rcache.py check"; exit 1; } \
      || echo "PASS rcache.py check refuses the flipped entry: $(cut -c1-140 "$W/check_bad.txt")";;
  *) echo "usage: MODE route|flip"; exit 2;;
esac
cp "$E" "$W/bad.rc"; rm -rf "$W/dg"
TIMEFORMAT='%R %U %S'
{ time timeout "${NEG_TIMEOUT:-3600}" "$R/research/data/speed/gen/suite/dyn/dg_task.sh" "$PT" "$N" "$W/dg" > "$W/dg.out" 2>&1 < /dev/null ; } 2> "$W/time.txt"
NF=0
chk() { if grep -qE "$1" "$2"; then echo "PASS $3: $(grep -E "$1" "$2" | head -1 | cut -c1-220)"; else echo "FAIL $3"; NF=$((NF + 1)); fi; }
case $MODE in
  route) chk 'rcache: entry .* REFUSED by the route check \(REBUILD-DIFFERS\(route.txt' "$W/dg/log.txt" "the route check fails on the wrong entry"
         chk 'rcache=refused\+filled' "$W/dg/result.txt" "result.txt: refused, then built and filled";;
  flip)  chk 'rcache: REFUSED' "$W/dg/log.txt" "rcache.py refuses the corrupt entry"
         chk 'rcache=refused\+filled' "$W/dg/result.txt" "result.txt: refused, then built and filled";;
esac
chk '^status=SAME .*route=ok' "$W/dg/result.txt" "the task on the built route"
ls "$CD/$NM.rc.refused."* > /dev/null 2>&1 && echo "PASS the wrong entry was moved aside: $(ls "$CD/$NM.rc.refused."* | tail -1)" || { echo "FAIL no refused copy"; NF=$((NF + 1)); }
python3 "$RCP" check "$NM" > "$W/check_new.txt" 2>&1 && ! cmp -s "$E" "$W/bad.rc" && echo "PASS the new entry checks: $(cut -c1-140 "$W/check_new.txt")" || { echo "FAIL new entry: $(cat "$W/check_new.txt")"; NF=$((NF + 1)); }
echo "# dg negctl $MODE $NM: wall/user/sys $(tail -1 "$W/time.txt"); $NF FAIL"
[ "$NF" = 0 ]
