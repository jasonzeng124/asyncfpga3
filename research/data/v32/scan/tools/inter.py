#!/usr/bin/env python3
import sys
# inter.py EMSCAN_FILE... -- each changed input of an emission scan: which bdc tree(s) change it, and whether the all-four tree emits exactly the single changing patch's netlist (OK) or something else (INTERACTION?)
# em_committed / em_fe lines: tag v30:.. base:.. dv:.. so:.. all:..
for fn in sys.argv[1:]:
    for l in open(fn):
        f = l.split()
        if not f: continue
        d = {x.split(":")[0]: x.split(":")[1].split("(")[0] for x in f[1:] if ":" in x}
        b = d.get("base"); ch = [t for t in ("dv", "so") if d.get(t) != b]
        allc = d.get("all") != b
        m3 = "v30" in d and d["v30"] != b
        tag = f[0]
        if ch or allc or m3 or b == "FAIL":
            single = {d[t] for t in ch}
            ok = (len(ch) == 0 and not allc) or (len(ch) == 1 and d["all"] == d[ch[0]])
            print("%-34s M3:%s changed_by:%-6s all=%s %s %s" % (tag, "Y" if m3 else "-", "+".join(ch) or "-", d.get("all"),
                  "OK(all = the single patch)" if ok else "INTERACTION?", "base=" + str(b)))
