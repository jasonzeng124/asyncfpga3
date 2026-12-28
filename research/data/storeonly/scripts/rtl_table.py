#!/usr/bin/env python3
"""rtl_table.py RESULTS -- rtl_so.sh's results as a markdown table (one row per kernel x variant)."""
import re, sys
rows = []
for l in open(sys.argv[1]):
    if l.startswith("DONE") or not l.strip():
        continue
    k, tag = l.split()[:2]
    verdict = re.search(r":: \S+ rtl (.*?) RTL \(route|:: \S+ rtl (.*?) ::", l)
    v = (verdict.group(1) or verdict.group(2)).strip() if verdict else "?"
    v = v.replace(" | void: arrays only", "")
    som = re.search(r"somon-FAIL=(\d*)", l).group(1) or "-"
    port = re.search(r"port-FAIL=(\d*)", l).group(1) or "-"
    fin = re.search(r"SOMON-FINAL \S+ \(([^)]*)\): ends (\d+) entered (\d+) landed (\d+) max-pending (\d+) bad-ends (\d+)", l)
    mon = f"{fin.group(6)} of {fin.group(2)} memEnds bad; max pending {fin.group(5)}; at sim end entered {fin.group(3)} / landed {fin.group(4)}" if fin else "-"
    ps = re.search(r"ps=(\d+)", l).group(1); nr = re.search(r"nr=(\d+)", l).group(1)
    rows.append((k, tag, nr, ps, v, som, port, mon))
print("| kernel | variant | runs | ps/arc | bench verdict (C oracle) | FAIL somon lines | port one-hot FAILs | monitor (entered vs landed at every memEnd) |")
print("|---|---|---|---|---|---|---|---|")
for r in rows:
    print("| " + " | ".join(r) + " |")
