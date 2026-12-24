#!/usr/bin/env bash
# run.sh FIRST LAST T OUT [JOBS] -- one.sh over seeds FIRST..LAST in parallel; OUT gets one line per seed, then a
# summary (kernels, kernels converted, patterns by kind, mismatches). IFCONV selects the fe_ifconv.py under test.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
F=$1; L=$2; T=$3; OUT=$4; J=${5:-${JOBS:-8}}
W=${WORK:-/tmp/ic/w}; mkdir -p "$W"
seq "$F" "$L" | xargs -P "$J" -I{} "$HERE/one.sh" {} "$T" "$W" > "$OUT.lines"
sort -n "$OUT.lines" > "$OUT"; rm -f "$OUT.lines"
python3 - "$OUT" >> "$OUT" <<'PY'
import re, sys
L = open(sys.argv[1]).read().splitlines()
n = len(L); conv = [l for l in L if "pattern(s) converted" in l]
pat = {"diamond": 0, "triangle": 0, "shared": 0, "reload": 0, "phis>3": 0}
for l in conv:
    for m in re.finditer(r"(diamond|triangle) \S+ (\(shared join\) )?\((\d+) phi -> select, (\d+) reload", l):
        pat[m.group(1)] += 1; pat["shared"] += bool(m.group(2)); pat["reload"] += int(m.group(4)) > 0
        pat["phis>3"] += int(m.group(3)) > 3
bad = [l for l in L if " MISMATCH" in l]; err = [l for l in L if " ERR " in l]
print("SUMMARY kernels %d converted %d patterns diamond %d triangle %d shared-join %d with-reload %d >3phis %d "
      "MISMATCH %d ERR %d" % (n, len(conv), pat["diamond"], pat["triangle"], pat["shared"], pat["reload"],
                              pat["phis>3"], len(bad), len(err)))
PY

tail -1 "$OUT"
