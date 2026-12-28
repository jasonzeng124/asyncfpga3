#!/usr/bin/env python3
"""mdtable.py RJDIR FINAL_ARM TASK... -- LANDING.md's per-route tables from rjx.sh arms (head, s5, s8, s9, FINAL_ARM):
(1) one row per route: verdict + rows + worst in each arm; (2) per route, the FINAL arm's binding rows (gating.tsv: rule,
corner, margin, key, fix) with the PAD target the corner's report gives, classed (b) a row class padding cannot fix
[fix != line, or rule in Q R R! Ix G X U J! Q!, or margin -1 = not measured], (c) a tool failure [status not CLEAN /
NOT-CLEAN], else (a) a line the corner sizer would lengthen; (b)/(c) listed first."""
import os, re, sys
D, F = sys.argv[1], sys.argv[2]; tasks = sys.argv[3:]
ARMS = ["head", "s5", "s8", "s9", F]
UNFIX = {"Q", "R", "R!", "Ix", "G", "X", "U", "J!", "Q!"}
def res(a, n):
    p = os.path.join(D, a, n, "result.txt")
    if not os.path.exists(p): return None
    return dict(re.findall(r"(?:^| )([a-z_0-9]+)=(\S*)", open(p).read().strip().splitlines()[-1]))
def cell(x):
    if not x: return "-"
    s = x.get("status")
    if s == "CLEAN": return "CLEAN"
    if s == "NOT-CLEAN": return "NOT-CLEAN %s (%s)" % (x.get("rows"), x.get("worst"))
    return "%s (%s)" % (s, x.get("reason", "")[:60])
out = ["| task | route | HEAD (bands) | 1-5 (bands) | 1-8 (corners) | 1-9 | all parts (v3) |", "|---|---|---|---|---|---|---|"]
for n in tasks:
    r = {a: res(a, n) for a in ARMS}; k = next(x for x in r.values() if x)
    out.append("| %s | %s s%s %s%s | %s |" % (n, k.get("kernel"), k.get("seed"), k.get("form"), " (RAM)" if k.get("mem") == "yes" else "",
                                           " | ".join(cell(r[a]) for a in ARMS)))
out.append("")
cls = {"a": 0, "b": 0, "c": 0}
for n in tasks:
    x = res(F, n)
    if not x: out.append("- task %s: no %s result" % (n, F)); continue
    hdr = "**%s s%s %s** (task %s, %s): %s" % (x.get("kernel"), x.get("seed"), x.get("form"), n, F, cell(x))
    if x.get("status") not in ("CLEAN", "NOT-CLEAN"):
        out.append(hdr + " -- class (c) tool failure"); cls["c"] += 1; continue
    rows = []
    g = os.path.join(D, F, n, "gating.tsv")
    for l in (open(g).read().splitlines()[1:] if os.path.exists(g) else []):
        f = l.split("\t") + [""] * 5
        rule, m, key, fix, corner = f[:5]
        c = corner.replace("rule_", "") or "?"
        node = key.split()[-1] if key.split() else key
        pad = ""
        rp = os.path.join(D, F, n, "report_%s.txt" % c)
        if os.path.exists(rp):
            for ln in open(rp):
                if node in ln and "PAD to" in ln:
                    pad = re.search(r"PAD to \d+", ln).group(0); break
        k_ = "b" if (fix != "line" or rule in UNFIX or m == "-1") else "a"
        cls[k_] += 1
        rows.append((0 if k_ == "b" else 1, k_, rule, c, int(m) if re.match(r"-?\d+$", m) else 0, key, fix, pad))
    rows.sort(key=lambda t: (t[0], t[3], t[4]))
    out.append(hdr)
    for _, k_, rule, c, m, key, fix, pad in rows:
        out.append("  - (%s) %s %s %d `%s` fix=%s%s" % (k_, rule, c, m, key, fix, ", " + pad if pad else ""))
out.append("")
out.append("Rows by class under %s: (a) %d, (b) %d, (c) %d routes" % (F, cls["a"], cls["b"], cls["c"]))
print("\n".join(out))
