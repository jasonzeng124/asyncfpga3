#!/bin/bash
# ours_local_check.sh OE_DIR FARM_DIR -- the local edge_task.sh run (OE_DIR: result.txt, rows.tsv, g/) against the farm's
# (FARM_DIR: farm_result.txt, farm_rows.tsv): result.txt's fields, then every run: same (rung, META) set, same verdict word,
# same fasm md5; PASS rows identical (verdict text, latsum); FAIL rows: the stopped verdict text and its run.log's BENCHSTOP.
O=$1; F=$2
echo "== result.txt"; echo "  farm : $(cat $F/farm_result.txt)"; echo "  local: $(cat $O/result.txt)"
python3 - $F/farm_result.txt $O/result.txt <<'PY'
import re, sys
a, b = (dict(re.findall(r"(\w+)=(\S+)", open(x).read())) for x in sys.argv[1:3])
ks = "status kernel seed edge first_fail removed lat_ship lat_edge ratio cyc_ship cyc_edge ship_repro ke runs".split()
d = [k for k in ks if a.get(k) != b.get(k)]
print("  SAME: " + " ".join(ks) if not d else "  DIFFERENT: " + " ".join("%s %s/%s" % (k, a.get(k), b.get(k)) for k in d))
PY
echo "== rows (rung META verdict latsum md5)"
python3 - $F/farm_rows.tsv $O/rows.tsv <<'PY'
import sys
rd = lambda p: {(f[0], f[1]): f for f in (l.rstrip("\n").split("\t") for l in open(p) if l.strip())}
a, b = rd(sys.argv[1]), rd(sys.argv[2])
print("  runs: farm %d, local %d, same (rung, META) set: %s" % (len(a), len(b), set(a) == set(b)))
for k in sorted(set(a) | set(b)):
    x, y = a.get(k), b.get(k)
    if not x or not y: print("  ONLY IN ONE:", k, x, y); continue
    wx, wy = x[2].split()[0], y[2].split()[0]
    if wx == "PASS":
        print("  %s m%s: PASS rows identical (verdict, latsum, md5): %s" % (k[0], k[1], x[2:] == y[2:]))
    else:
        print("  %s m%s: farm  %s | latsum %s md5 %s" % (k[0], k[1], x[2], x[3], x[4]))
        print("  %s m%s: local %s | latsum %s md5 %s | verdict word same: %s, md5 same: %s" % (k[0], k[1], y[2], y[3], y[4], wx == wy, x[4] == y[4]))
PY
for r in "$O"/g/*_m*/; do l=$r/meas/env/run.log; [ -f "$l" ] && grep -q "^BENCHSTOP" "$l" && echo "  $(basename $r): $(grep '^BENCHSTOP' $l) (BENCHRES lines: $(grep -c '^BENCHRES' $l))"; done
