#!/usr/bin/env python3
"""T258: does every LUT6_2 (NAME$LUT6 + NAME$LUT5 in nextpnr's routed JSON) sit on ONE site, A/B/C/D 6LUT + 5LUT of the same
letter, with every logical input the two halves share on the same physical pin and net?  usage: lut62_check.py ROUTED.json..."""
import json, re, sys
for p in sys.argv[1:]:
    d = json.load(open(p)); top = [m for m in d["modules"].values() if m.get("attributes", {}).get("top")][0]
    halves = {}
    for cn, c in top["cells"].items():
        m = re.match(r"(.*)\$LUT([56])$", cn)
        if m:
            halves.setdefault(m.group(1), {})[m.group(2)] = c
    n = bad_site = bad_pin = 0; ex = []
    for b, h in halves.items():
        if set(h) != {"5", "6"}:
            continue
        n += 1
        s6 = h["6"]["attributes"].get("NEXTPNR_BEL", ""); s5 = h["5"]["attributes"].get("NEXTPNR_BEL", "")
        if s6.split("/")[0] != s5.split("/")[0] or s6.split("/")[-1][0] != s5.split("/")[-1][0]:
            bad_site += 1; ex.append(("site", b, s6, s5)); continue
        def lmap(c):
            return {v: (k[len("X_ORIG_PORT_"):], c["connections"].get(k[len("X_ORIG_PORT_"):])) for k, v in c["attributes"].items()
                    if k.startswith("X_ORIG_PORT_A")}
        m6, m5 = lmap(h["6"]), lmap(h["5"])
        for lp in set(m6) & set(m5):
            if m6[lp] != m5[lp]:
                bad_pin += 1; ex.append(("pin", b, lp, m6[lp], m5[lp])); break
    print("%s: LUT6_2 pairs %d, split across sites %d, a shared input on different pins %d %s" % (p.split("/")[-2], n, bad_site, bad_pin, ex[:2]))
