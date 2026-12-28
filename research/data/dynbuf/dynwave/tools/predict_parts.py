#!/usr/bin/env python3
"""predict_parts.py HIST2.tsv ROUTES_DIR -- per dynrj341b part, the old rows' outcome classes (the farm results of the
requests the part replaces; a row run twice takes its LAST request: reruns f20cr) and the port-B rows, for the PREDICTION."""
import csv, sys, collections
H, RD = sys.argv[1], sys.argv[2]
rows = list(csv.DictReader(open(H), delimiter="\t"))
PARTS = [("1oma", "om", 1, 35), ("1omb", "om", 36, 275), ("1omc", "om", 276, 385), ("2f20a", "f20", 1, 71),
         ("2f22a", "f22", 1, 71), ("3edn22", "edn22", 1, 20), ("3f20b", "f20", 72, 311), ("3f20c", "f20", 312, 551),
         ("3f20d", "f20", 552, 625), ("3f22b", "f22", 72, 311), ("3f22c", "f22", 312, 551), ("3f22d", "f22", 552, 719),
         ("4ompb", "ompb", 1, 84), ("5alta", "alt", 1, 4), ("5altb", "alt", 5, 128)]
route = {}
for rt in set(p[1] for p in PARTS):
    for l in open("%s/routes_%s.tsv" % (RD, rt)):
        if l.startswith("#") or not l.strip(): continue
        f = l.rstrip("\n").split("\t"); route[(rt, int(f[0]))] = f
last = {}
for r in rows:   # requests in name order; the rerun (f20cr) after the wave part
    k = (r["rt"], int(r["task"]))
    if r["status"] == "-" and k in last: continue
    last[k] = r
def cls(r):
    if r is None: return "none"
    s = r["status"]
    if s == "OK": return "OK" if r["ctl_neg"] not in ("-", "") else "OK-noctl"
    if s == "-": return "noresult"
    if s == "NO-CHECK": return "NC-" + r["reason"]
    if "passed_at_P/2" in r["ctl_neg"]: return "CF-P/2"
    if "at_P_FAIL" in r["ctl_flip"]: return "CF-atP"
    return "CF-tool"
K = ["OK", "OK-noctl", "CF-P/2", "CF-atP", "CF-tool", "NC-GLS-FAILED", "NC-REBUILD-FAILED", "noresult", "none"]
print("part\trows\tportb\t" + "\t".join(K))
tot = collections.Counter()
for p, rt, a, b in PARTS:
    c = collections.Counter(); pb = 0
    for n in range(a, b + 1):
        c[cls(last.get((rt, n)))] += 1
        pb += "WRAP38_PORTB=1" in route[(rt, n)][6]
    tot.update(c); tot["rows"] += b - a + 1; tot["portb"] += pb
    print("%s\t%d\t%d\t%s" % (p, b - a + 1, pb, "\t".join(str(c[k]) for k in K)))
print("ALL\t%d\t%d\t%s" % (tot["rows"], tot["portb"], "\t".join(str(tot[k]) for k in K)))
