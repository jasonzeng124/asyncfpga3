#!/bin/bash
# test_rcache.sh [WORKDIR] -- rcache.py's own checks, on synthetic entries in a private cache dir (RCACHE_DIR=WORKDIR/cache;
# nothing under $SHARED/rcache is touched).  Each case prints PASS / FAIL; exit 1 if any FAILs.  The negative controls:
# every way an entry can be wrong that this tool can see (a flipped byte, a truncated file, a member whose bytes are not
# the manifest's, a member the manifest does not list, a missing member, a file renamed to another route's name, a member
# path leaving its directory) must be REFUSED with exit 2 and must place no file.  What this tool CANNOT see -- an entry
# that is internally consistent but holds another route -- is the callers' check (board_rebuild.sh's SDF / trimmed-fasm
# md5, dg_task.sh's route check); test_board_rebuild_negctl.sh shows that one on a real route.
set -uo pipefail
T=$(cd "$(dirname "$0")" && pwd); RCP=$T/rcache.py
W=${1:-${TMPDIR:-/tmp}/rcache_test.$$}; rm -rf "$W"; mkdir -p "$W"; W=$(cd "$W" && pwd)
export RCACHE_DIR=$W/cache
rc() { python3 "$RCP" "$@"; }
NF=0; NP=0
ok() { echo "PASS $*"; NP=$((NP + 1)); }
bad() { echo "FAIL $*"; NF=$((NF + 1)); }
# a fake route: a large compressible text file, a random binary, a nested directory, a file holding the filler's path
S=$W/src; mkdir -p "$S/hw" "$S/r" "$S/sizer/r3"
seq 1 300000 | sed 's/^/(INTERCONNECT a b (1:2:3))/' > "$S/hw/k_bench_gen.sdf"
head -c 2000000 /dev/urandom > "$S/hw/k_bench_gen.bit"
seq 1 50000 > "$S/r/xray.sdf"; echo "sizes" > "$S/sizer/r3/sizes.vh"; echo "built in $S/hw" > "$S/hw/build.log"
N=o_k_s1_aaaaaaaa_bbbbbbbb_cccccccc_dddddddd
put() { rc put "$N" --kind test --root "$S" "hw/=$S/hw/" "r/=$S/r/" "sizer/=$S/sizer/" > "$W/put.log" 2>&1; }
same() { diff -r "$S/hw" "$1/hw" > /dev/null && diff -r "$S/r" "$1/r" > /dev/null && diff -r "$S/sizer" "$1/sizer" > /dev/null; }
getto() { rm -rf "$1"; rc get "$N" "hw/=$1/hw/" "r/=$1/r/" "sizer/=$1/sizer/" > "$W/get.log" 2>&1; }
noplace() { [ -z "$(find "$1" -type f 2>/dev/null | head -1)" ]; }
refused() { local d=$1; shift; if getto "$d"; then bad "$* (accepted: $(head -1 "$W/get.log"))"
  elif ! grep -q '^rcache: REFUSED' "$W/get.log"; then bad "$* (exit 2 but no REFUSED line: $(head -1 "$W/get.log"))"
  elif ! noplace "$d"; then bad "$* (refused but files placed)"
  else ok "$* -> $(head -1 "$W/get.log" | cut -c1-150)"; fi; }

# 1. a fill and a hit give the same bytes
put && ok "put: $(cat "$W/put.log")" || bad "put: $(cat "$W/put.log")"
rc check "$N" > "$W/chk.log" 2>&1 && ok "check: $(cat "$W/chk.log")" || bad "check: $(cat "$W/chk.log")"
getto "$W/d1" && same "$W/d1" && ok "get: every file identical ($(head -1 "$W/get.log" | cut -c1-120))" || bad "get: $(cat "$W/get.log")"
[ -z "$(ls "$RCACHE_DIR" | grep -v '\.rc$')" ] && ok "no temp file left after put" || bad "files left: $(ls "$RCACHE_DIR")"
# 2. a miss
rc get o_none_s1_0_0_0_0 "hw/=$W/dm/" > "$W/miss.log" 2>&1; [ $? = 2 ] && grep -q '^rcache: miss' "$W/miss.log" && ok "miss: exit 2, $(cat "$W/miss.log")" || bad "miss: $(cat "$W/miss.log")"
# 3. relocation: the filler's path in text files becomes the reader's
rm -rf "$W/d2"; rc get "$N" --relocate "$W/NEWROOT" "hw/=$W/d2/hw/" > "$W/rel.log" 2>&1
grep -q "built in $W/NEWROOT/hw" "$W/d2/hw/build.log" && cmp -s "$S/hw/k_bench_gen.bit" "$W/d2/hw/k_bench_gen.bit" \
  && ok "relocate: text path rewritten, binary untouched ($(head -1 "$W/rel.log" | cut -c1-120))" || bad "relocate: $(cat "$W/rel.log")"
E=$RCACHE_DIR/$N.rc; cp "$E" "$W/good.rc"
# 4. negative controls: corrupt entries are refused and place nothing
python3 - "$E" <<'PY'
import sys; p = sys.argv[1]; b = bytearray(open(p, 'rb').read()); b[len(b) // 2] ^= 0x40; open(p, 'wb').write(b)
PY
refused "$W/d3" "a flipped byte in the middle of the packed file"
cp "$W/good.rc" "$E"; head -c $(( $(stat -c %s "$E") * 2 / 3 )) "$W/good.rc" > "$E"
refused "$W/d4" "a truncated packed file (2/3)"
# a member whose bytes differ from its manifest md5 (the archive itself well formed)
mk() {   # mk MODE: re-pack good.rc with one defect
python3 - "$W/good.rc" "$E" "$1" <<'PY'
import io, json, subprocess, sys, tarfile
src, dst, mode = sys.argv[1:]
raw = subprocess.run(['zstd', '-q', '-d', '-c', src], capture_output=True, check=True).stdout
ms = []
with tarfile.open(fileobj=io.BytesIO(raw), mode='r:') as t:
    for ti in t:
        ms.append((ti, t.extractfile(ti).read()))
man = json.loads(ms[0][1])
out = []
for ti, d in ms[1:]:
    if mode == 'bytes' and ti.name.endswith('.sdf') and ti.name.startswith('hw/'):
        d = d.replace(b'(1:2:3)', b'(1:2:4)', 1)
    if mode == 'missing' and ti.name.startswith('r/'):
        continue
    out.append((ti.name, d))
if mode == 'extra':
    out.append(('hw/extra.txt', b'not in the manifest\n'))
if mode == 'escape':
    out.append(('hw/../../escape.txt', b'x\n'))
    man['members'].append({'path': 'hw/../../escape.txt', 'size': 2, 'md5': '401b30e3b8b5d629635a5c613cdb7919', 'mode': 420, 'mtime': 0})
if mode == 'rename':
    man['name'] = 'o_k_s1_eeeeeeee_bbbbbbbb_cccccccc_dddddddd'
mb = json.dumps(man).encode()
buf = io.BytesIO()
with tarfile.open(fileobj=buf, mode='w:', format=tarfile.PAX_FORMAT) as t:
    for n, d in [('MANIFEST.json', mb)] + out:
        ti = tarfile.TarInfo(n); ti.size = len(d); t.addfile(ti, io.BytesIO(d))
open(dst, 'wb').write(subprocess.run(['zstd', '-q', '-c'], input=buf.getvalue(), capture_output=True, check=True).stdout)
PY
}
mk bytes;   refused "$W/d5" "one SDF value changed, archive well formed, manifest md5 kept"
mk missing; refused "$W/d6" "a member the manifest lists is missing"
mk extra;   refused "$W/d7" "a member the manifest does not list"
mk rename;  refused "$W/d8" "the file of another route's name (manifest names another key)"
mk escape;  rm -f "$W/escape.txt"; refused "$W/d9" "a member path leaving its directory (hw/../../escape.txt)"
[ -e "$W/escape.txt" ] && bad "escape.txt was written outside the destination"
# 5. the positive control of the defect maker: the same re-pack with no defect is accepted
mk none; getto "$W/d10" && same "$W/d10" && ok "re-pack without a defect is accepted (the defect maker is not what refuses)" || bad "clean re-pack refused: $(cat "$W/get.log")"
# 6. refuse moves the entry aside; the next get is a miss
cp "$W/good.rc" "$E"; rc refuse "$N" "test" > /dev/null; [ ! -e "$E" ] && ls "$RCACHE_DIR" | grep -q "$N.rc.refused." && ok "refuse: moved aside" || bad "refuse: $(ls "$RCACHE_DIR")"
# 7. concurrent fills of one name: every reader sees a whole entry, the last rename wins, no temp file is left
rm -f "$RCACHE_DIR"/*.refused.*; P=()
for i in 1 2 3 4; do ( put ) & P+=($!); done
okc=0; for i in $(seq 1 6); do rc check "$N" > /dev/null 2>&1 && okc=$((okc + 1)); sleep 0.3; done; wait "${P[@]}"
rc check "$N" > /dev/null 2>&1 && [ -z "$(ls "$RCACHE_DIR" | grep -v '\.rc$')" ] && getto "$W/d11" && same "$W/d11" \
  && ok "4 concurrent fills: final entry checks, identical files, no temp file (checks during the fills that found an entry: $okc/6 OK)" || bad "concurrent fills: $(ls -la "$RCACHE_DIR")"
# 8. compiled simulators: addbin / getbin, the cap
B=$W/bins; for k in 0 1 2; do d=$B/000000000000000${k}_00000000000${k}; mkdir -p "$d"; printf 'bin%s' "$k" > "$d/gensim"; chmod 755 "$d/gensim"; done
mkdir -p "$B/not_a_key"; echo x > "$B/not_a_key/gensim"
rc addbin "$N" "$B" > "$W/ab.log" 2>&1 && rc getbin "$N" "$W/gb" > /dev/null 2>&1 && [ "$(ls "$W/gb" | wc -l)" = 3 ] && cmp -s "$B/0000000000000002_000000000002/gensim" "$W/gb/0000000000000002_000000000002/gensim" \
  && [ -x "$W/gb/0000000000000001_000000000001/gensim" ] && ok "addbin / getbin: 3 binaries, the non-key dir ignored, mode kept ($(cat "$W/ab.log"))" || bad "addbin: $(cat "$W/ab.log"); $(ls "$W/gb")"
rc addbin "$N" "$B" > "$W/ab2.log" 2>&1; grep -q 'nothing new' "$W/ab2.log" && ok "addbin again: nothing new" || bad "addbin again: $(cat "$W/ab2.log")"
getto "$W/d12" && same "$W/d12" && ok "the route's files unchanged by addbin" || bad "route after addbin: $(cat "$W/get.log")"
rc addbin o_absent_s1_0_0_0_0 "$B" > "$W/ab3.log" 2>&1; [ $? = 2 ] && ok "addbin to a missing entry: exit 2, nothing written" || bad "addbin missing: $(cat "$W/ab3.log")"
# 9. prune: keep what the list names, delete the rest, old temp / refused files
mkdir -p "$W/repo"; cp "$W/good.rc" "$RCACHE_DIR/o_other_s1_0_0_0_0.rc"; touch -d '8 hours ago' "$RCACHE_DIR/x.rc.tmp.host.1"
cp "$W/good.rc" "$RCACHE_DIR/y.rc.refused.1"; touch -d '3 days ago' "$RCACHE_DIR/y.rc.refused.1"
printf '%s\n' "$N" > "$W/keep_names.txt"
python3 - "$RCP" "$W/keep_names.txt" "$RCACHE_DIR" <<'PY' > "$W/prune.log" 2>&1
# prune's deletion rule on an explicit name list (current() is exercised on real specs by the README's commands)
import importlib.util, sys
spec = importlib.util.spec_from_file_location('rcache', sys.argv[1]); m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
names = [l.strip() for l in open(sys.argv[2]) if l.strip()]
m.current = lambda lst: names
m.cmd_prune(['-', '--apply'])
PY
[ -e "$E" ] && [ ! -e "$RCACHE_DIR/o_other_s1_0_0_0_0.rc" ] && [ ! -e "$RCACHE_DIR/x.rc.tmp.host.1" ] && [ ! -e "$RCACHE_DIR/y.rc.refused.1" ] \
  && ok "prune: kept the named entry, deleted the unnamed one, an 8 h old temp file and a 3 day old refused entry ($(tail -1 "$W/prune.log"))" || bad "prune: $(cat "$W/prune.log")"
echo "# $NP PASS, $NF FAIL ($W)"
[ "$NF" = 0 ]
