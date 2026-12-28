#!/usr/bin/env bash
# run.sh FIRST LAST T OUT [JOBS] -- one.sh over seeds FIRST..LAST in parallel; OUT gets one line per seed, then a
# summary (kernels, kernels rewritten, loops by exit form, mismatches). EXITMERGE selects the fe_exitmerge.py under test.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
F=$1; L=$2; T=$3; OUT=$4; J=${5:-${JOBS:-8}}
W=${WORK:-/tmp/em/w}; mkdir -p "$W"
seq "$F" "$L" | xargs -P "$J" -I{} "$HERE/one.sh" {} "$T" "$W" > "$OUT.lines"
sort -n "$OUT.lines" > "$OUT"; rm -f "$OUT.lines"
python3 - "$OUT" >> "$OUT" <<'PY'
import re, sys
L = open(sys.argv[1]).read().splitlines()
n = len(L); rw = [l for l in L if "given one exit" in l]
f = {"b": 0, "c": 0, "a": 0}
for l in rw:
    f["b"] += l.count("one exit, phis -> selects"); f["c"] += l.count("exit block X: selects")
    f["a"] += l.count("exit block X: dispatch")
bad = [l for l in L if " MISMATCH" in l]; err = [l for l in L if " ERR " in l]
ref = {}
for l in L:
    for m in re.finditer(r"bdcm\.\d+/bdcm\.\d+: ([^(;]+)", l):
        k = m.group(1).strip()[:40]; ref[k] = ref.get(k, 0) + 1
print("SUMMARY kernels %d rewritten %d loops %d (form b phis->selects %d, form c X selects %d, form a X dispatch %d) "
      "MISMATCH %d ERR %d" % (n, len(rw), sum(f.values()), f["b"], f["c"], f["a"], len(bad), len(err)))
gc = [int(m.group(1)) for l in rw for m in [re.search(r"guardcalls=(\d+)", l)] if m]
if gc:
    print("OVERFLOW-TRIP rewritten kernels with a call that breaks where the moved add overflows: %d of %d; such calls: %d"
          % (sum(1 for g in gc if g), len(gc), sum(gc)))
print("REFUSED " + "; ".join("%s: %d" % kv for kv in sorted(ref.items(), key=lambda kv: -kv[1])))
PY
tail -2 "$OUT"
