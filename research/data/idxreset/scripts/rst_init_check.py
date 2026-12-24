#!/usr/bin/env python3
"""rst_init_check.py ROUTED_JSON [LINK_REGEX] -- every bd_latch_rst bit (<link>.lat.gbit[i].u) in a routed netlist: its
INIT (logical order I0..I5 = d, en, q, rst, 0, 0, cells/rtl/bd_latch.v) evaluated as a function: with rst = 1 the output
must be RESET_VALUE (0) whatever d, en and q are; with rst = 0 it must be en ? d : q.  Also counts the plain bd_latch bits
(lat.pair[k] / lat.odd) of the same links, which must be 0 for a link the patch resets.  Prints one line per link."""
import json, re, sys, collections
top = list(json.load(open(sys.argv[1]))["modules"].values())[0]
rx = re.compile(sys.argv[2]) if len(sys.argv) > 2 else re.compile(".")
cells = top["cells"]
per = collections.defaultdict(lambda: {"gbit": 0, "ok": 0, "plain": 0, "bad": []})
for name, c in cells.items():
    m = re.match(r"^(.*)\.lat\.(gbit\[\d+\]|pair\[\d+\]|odd)\.u(\$LUT[56])?$", name)
    if not m or not rx.search(m.group(1)):
        continue
    link = re.sub(r"\.many\.stage\[\d+\]\.u$|\.one\.u$", "", m.group(1))
    if not m.group(2).startswith("gbit"):
        per[link]["plain"] += 1
        continue
    per[link]["gbit"] += 1
    init = c.get("parameters", {}).get("INIT", "")
    n = len(init)
    bit = lambda a: int(init[n - 1 - a]) if a < n else None
    ok = True
    for a in range(16):                  # I0..I3; I4 = I5 = 0
        d, en, q, rst = a & 1, (a >> 1) & 1, (a >> 2) & 1, (a >> 3) & 1
        want = 0 if rst else (d if en else q)
        if bit(a) != want:
            ok = False
    per[link]["ok"] += ok
    if not ok:
        per[link]["bad"].append(name)
for link, v in sorted(per.items()):
    print(f"{link}: gbit {v['gbit']} (function rst ? 0 : en ? d : q on {v['ok']}), plain bd_latch cells {v['plain']}"
          + (f", BAD {v['bad'][:3]}" if v["bad"] else ""))
