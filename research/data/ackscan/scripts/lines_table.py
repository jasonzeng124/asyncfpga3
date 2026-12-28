#!/usr/bin/env python3
"""lines_table.py ROUTES_TSV FARM_DIR -> every line of every shipped route's final sizer round (farm lines_<it>_0.20 /
0.31: the larger proposal is the one merge_rules keeps), with its binding rule / site per corner, and the route's
cycle (cyc_<it>.txt) membership.  ROUTES_TSV: amscan's routes.tsv (set, kernel, seed, form, ..., it, build_dir)."""
import csv, os, re, sys
routes = list(csv.DictReader(open(sys.argv[1]), delimiter="\t"))
F = sys.argv[2]
RB = re.compile(r"bound by (?P<rule>\S+) (?P<site>\S+) \((?P<left>-?\d+) ps left\)")
print("set\tkernel\tseed\tform\tbuild_dir\tit\tmacro\tsize_shipped\tsize_proposed\tD_ps\tcorner_bind\trule\tsite\tleft_ps\twhy_0.20\twhy_0.31\toncycle")
for r in routes:
    if r["set"] not in ("hl37", "hl37_x2proxy", "val") or r["build_dir"] == "-":
        continue
    d = os.path.join(F, r["build_dir"])
    it = r["it"]
    rows = {}
    for cor in ("0.20", "0.31"):
        p = os.path.join(d, f"lines_{it}_{cor}.txt")
        if not os.path.exists(p):
            continue
        for ln in open(p).read().splitlines()[1:]:
            f = ln.split("\t")
            if len(f) < 8:
                continue
            rows.setdefault(f[0], {})[cor] = f
    cyc = ""
    cp = os.path.join(d, f"cyc_{it}.txt")
    if os.path.exists(cp):
        cyc = open(cp).read()
    for mac, per in rows.items():
        # the binding corner: the larger proposed size (merge_rules: per line the largest proposal)
        best = max(per.items(), key=lambda kv: int(kv[1][2]))
        cor, f = best
        m = RB.search(f[7])
        rule, site, left = (m.group("rule"), m.group("site"), m.group("left")) if m else (f[7].split(" ")[0], "", "")
        short = mac.replace("BD_SZ_BRIDGE_I_UDUT_", "")
        onc = "y" if (short in cyc or short.lower() in cyc) else ""
        print("\t".join([r["set"], r["kernel"], r["seed"], r["form"], r["build_dir"], it, short, f[1], f[2], f[3], cor, rule,
                         site.replace("bridge_i.udut.", ""), left, per.get("0.20", [""] * 8)[7][:120],
                         per.get("0.31", [""] * 8)[7][:120], onc]))
