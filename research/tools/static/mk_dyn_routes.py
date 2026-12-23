#!/usr/bin/env python3
"""mk_dyn_routes.py > research/data/static/dyn_routes.tsv -- every Dynamatic route the static tables use (the headline's
dyn_u8ms / dyn_u8mbest, the validation's dyn_vals / dyn_valbest), with its build recipe: research/data/speed/gen/suite/
dyn/routes_dyn.tsv's (flow v30's front + the validation's) and, for the 35 u8 / p8 / u4b routes it does not hold, the
request that built them (front_u8 / front_u8b: research/data/unroll8/dynedge38_u8*.sh; front_p8: pred8v29; fold64's
u4b: dynedge38_u4b.sh, front_u4). Columns: n kernel seed form front manifest env ref_sta_ps ref_edge_ps tables."""
import csv
import glob
import os
import sys

R = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
D = os.path.join(R, "research/data")


def rows(p):
    return [r for r in csv.DictReader(open(p), delimiter="\t")]


use = {}
for t in ("headline38/dyn_u8ms.tsv", "headline38/dyn_u8mbest.tsv", "validation/table/dyn_vals.tsv",
          "validation/table/dyn_valbest.tsv"):
    for r in rows(os.path.join(D, t)):
        if r["status"] != "OK":
            continue
        use.setdefault((r["kernel"], r["seed"], r["sta_ps"]), dict(edge=r["edge_ps"], t=[]))["t"].append(
            os.path.basename(t).replace(".tsv", ""))
# recipes from routes_dyn.tsv; its reference sta from dyn_v30best (a) / dyn_all (v)
ref_a = {(r["kernel"], r["seed"]): r for r in rows(os.path.join(D, "headline38/dyn_v30best.tsv")) if r["status"] == "OK"}
ref_v = {(r["kernel"], r["seed"], r["form"]): r for r in rows(os.path.join(D, "validation/table/dyn_all.tsv"))
         if r["status"] == "OK"}
recipe = {}
for l in open(os.path.join(D, "speed/gen/suite/dyn/routes_dyn.tsv")):
    if l.startswith("#"):
        continue
    f = l.rstrip("\n").split("\t")
    n, part, k, s, form, front, mf, env = f[:8]
    ref = ref_a.get((k, s)) if part == "a" else (ref_v.get((k, s, form)) or ref_v.get((k, s, {"x4": "u4"}.get(form, form))))
    if ref is None:
        continue
    recipe[(k, s, ref["sta_ps"])] = (form, front, mf, env)
# the 35 others
extra = {}
for r in rows(os.path.join(D, "headline38/dyn_p8.tsv")):
    extra[(r["kernel"], r["seed"], r["sta_ps"])] = ("p8", "front_p8", "research/data/pred8v29/front_p8_manifest.sha256", "-")
for r in rows(os.path.join(D, "headline38/dynedge38_u4b.tsv")):
    extra[(r["kernel"], r["seed"], r["sta_ps"])] = ("x4", "front_u4", "research/data/dynsame/front_u4_manifest.sha256",
                                                    "-")
for p in glob.glob(os.path.join(D, "unroll8/dyn_*/*/edge.txt")):
    l = open(p).read().strip().split("\n")[-1].split("\t")
    b = os.path.basename(os.path.dirname(p))
    fr = "front_u8b" if b.startswith("u8b_") else "front_u8"
    extra[(l[0], l[1], l[6])] = ("u8", fr, "research/data/unroll8/%s_manifest.sha256" % fr, "-")
out = []
miss = []
for key, u in sorted(use.items()):
    rc = recipe.get(key) or extra.get(key)
    if rc is None:
        miss.append(key)
        continue
    out.append((key[0], key[1]) + rc + (key[2], u["edge"], ",".join(sorted(set(u["t"])))))
print("# n\tkernel\tseed\tform\tfront\tmanifest\tenv\tref_sta_ps\tref_edge_ps\ttables (mk_dyn_routes.py)")
for i, r in enumerate(out, 1):
    print("\t".join([str(i)] + list(r)))
for m in miss:
    print("# no recipe: %s s%s sta %s" % m)
sys.stderr.write("%d routes, %d without a recipe\n" % (len(out), len(miss)))
