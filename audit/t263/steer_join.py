#!/usr/bin/env python3
"""T263 Q2 premise: every bd_steer's req is its own bd_join's output, and that join's inputs include the request of the
channel whose data bit is the steer's select (so the steer's req is high only while its select channel requests).
usage: steer_join.py DUT.V... -> per file: steers, ok, and the exceptions."""
import re, sys
tot = bad = 0
for f in sys.argv[1:]:
    s = open(f).read()
    joins = {}
    for m in re.finditer(r"bd_join\s*#\([^;]*?\)\s*(\w+)\s*\((.*?)\);", s, re.S):
        ri = re.search(r"\.req_in\(\{([^}]*)\}\)", m.group(2)); ro = re.search(r"\.req\((\w+)\)", m.group(2))
        if ri and ro:
            joins[ro.group(1)] = [x.strip() for x in ri.group(1).split(",")]
    for m in re.finditer(r"bd_steer\s+(\w+)\s*\((.*?)\);", s, re.S):
        tot += 1
        req = re.search(r"\.req\((\w+)\)", m.group(2)).group(1)
        sel = re.search(r"\.s\(([^)]*)\)", m.group(2)).group(1).strip()
        chan = re.sub(r"_data(\[\d+\])?$", "", sel)
        ins = joins.get(req)
        if ins is None or (chan + "_req") not in ins:
            bad += 1
            print("EXCEPTION", f, m.group(1), "req", req, "s", sel, "join inputs", ins)
print(f"{tot} bd_steers in {len(sys.argv) - 1} netlists; {bad} whose req is not a join over its select channel's request")
