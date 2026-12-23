#!/usr/bin/env python3
"""fall_only_scan.py DATA -- auditor helper b1 (T273 B1-4/5): every Ix row in research's v2-arm verdict TSVs whose RISE leg
fell back but whose FALL leg kept v2's one-edge chain (row text names a 'rise leg enters' / 'rise leg: no walk' and no
'fall leg' reason). For such a row v2's own check never showed that the fall chain's nodes rose in this handshake, so
the fall leg's length rests on premise (d) alone. Prints the row with the HEAD arm's margin for the same key."""
import glob, os, re, sys
D = sys.argv[1]
def rows(p):
    out = {}
    for l in open(p):
        f = l.rstrip("\n").split("\t")
        if len(f) >= 5 and f[1] == "Ix":
            out[f[3].split()[-1]] = (f[0], int(f[2]), f[4])
    return out
pairs = []
for v in sorted(glob.glob(os.path.join(D, "rj", "*_v2_verdict_*.tsv"))):
    pairs.append((v.replace("_v2_", "_head_"), v))
for v in sorted(glob.glob(os.path.join(D, "verdicts", "*v2_*.tsv"))):
    h = re.sub(r"_(hv2|s4v2)_", lambda m: "_head_" if m.group(1) == "hv2" else "_s4_", v)
    pairs.append((h, v))
n = 0
for h, v in pairs:
    if not os.path.exists(h):
        continue
    H, V = rows(h), rows(v)
    for k, (st, m, why) in sorted(V.items()):
        if "FELL BACK" in why and re.search(r"rise leg (enters|:)", why) and "fall leg" not in why:
            hm = H.get(k, (None, None))[1]
            m2 = re.search(r"close >= (\d+) ps, data <= (\d+) ps, guard (\d+)", why)
            flag = "VERDICT DEPENDS" if hm is not None and hm < 0 <= m else ("margin up" if hm is not None and m > hm else "")
            n += 1
            print("%-34s %-58s HEAD %7s -> v2 %7s %-8s %-15s %s" % (os.path.basename(v), k.replace("bridge_i.udut.", ""),
                  hm, m, st, flag, re.search(r"rise leg[^;]*", why).group(0)[:90]))
print("rows with a fallen-back rise and a kept one-edge fall: %d" % n)
