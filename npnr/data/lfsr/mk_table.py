#!/usr/bin/env python3
"""Summarize rp_cmp.py outputs (runs/lfsr/rp/cmp_<id>.txt) into one markdown table.

usage: mk_table.py RPDIR ID...   (e.g. runs/lfsr/rp cx_r1 cx_r2 cx_r3 cx_r4 py_r1 ...)
Per replay: which ways equal ref on every compared file, and the files where one differs.
"""
import re
import sys

rp = sys.argv[1]
ways = ["step", "rnd_c", "cx_a", "rnd_F", "cx_F", "lane"]
print("| replay | status (all ways) | " + " | ".join(ways) + " |")
print("|---|---|" + "---|" * len(ways))
for rid in sys.argv[2:]:
    txt = open(f"{rp}/cmp_{rid}.txt").read()
    diff = {w: [] for w in ways}
    seen = {w: 0 for w in ways}
    status = ""
    for line in txt.splitlines():
        m = re.match(r"\s{2}(\S.*?\S)\s{2,}(ref \S+\s+)?(.*)$", line)
        if not m or line.startswith("      ") or line.startswith("=="):
            continue
        name, rest = m.group(1), m.group(3)
        if name.startswith("status.txt"):
            status = rest.split("|", 1)[1].strip() if "|" in rest else ""
            status = re.sub(r"(\w+): ", "", status).split(";")[0].strip()
        rest = rest.split("|", 1)[0]
        for w, v in re.findall(r"(step|rnd_c|rnd_F|lane|cx_a|cx_F) (SAME|DIFFER|-)", rest):
            if v == "-":
                continue
            seen[w] += 1
            if v == "DIFFER":
                diff[w].append(name.replace("rule_", "").replace(" (merged)", " merged").replace(" (final)", " final")
                               .replace(" (after)", ""))
    cells = []
    for w in ways:
        if not seen[w]:
            cells.append("-")
        elif not diff[w]:
            cells.append(f"= ({seen[w]} files)")
        else:
            cells.append("differs: " + ", ".join(diff[w]))
    print(f"| {rid} | {status} | " + " | ".join(cells) + " |")
