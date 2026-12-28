#!/usr/bin/env python3
"""cmp3.py RUNS ROUTE... -- a114: the sign-off of three trees on the same routes, per gating row and corner.
RUNS/<tree>/<route>/{slow,fast}.tsv (+ joindip.tsv where the tree has a dip tool). Trees: base (research HEAD +
xray_fastmax: stage B, no dip), a113 (a113.patch: its capture-path dip |q1-q2|/4), v2 (a113v2.patch: A114's recursion).
Columns per tree: a, b, and for A'j rows aj / bj = a / b minus the tree's dip (the "published" column is bj; for base,
b). The dip per row is joindip.tsv's "dip" (a114: min corner - the gate value; a113: its bound); a row a114's tool failed
closed is FAIL. Prints per route and corner the counts below 0, then every verdict change v2 vs a113 and v2 vs base."""
import csv, os, sys
runs, routes = sys.argv[1], sys.argv[2:]
TREES = ("base", "a113", "v2")
iv = lambda x: None if x in (None, "", "None") else int(x)


def load(tree, route):
    d = os.path.join(runs, tree, route)
    rows = {}
    for c in ("slow", "fast"):
        p = os.path.join(d, c + ".tsv")
        if not os.path.exists(p):
            return None
        for r in csv.DictReader(open(p), delimiter="\t"):
            if r["status"] == "gate":
                rows[(r["key"], c)] = {"rule": r["rule"], "a": iv(r["a_nocrpr"]), "b": iv(r["b_crpr"]),
                                       "how": r["crpr_how"]}
    dip, closed = {}, set()
    jp = os.path.join(d, "joindip.tsv")
    if os.path.exists(jp):
        for r in csv.DictReader(open(jp), delimiter="\t"):
            if r["dip"] not in ("", "None"):
                dip[r["key"]] = float(r["dip"])
            elif r.get("verdict_b") == "FAIL":
                closed.add(r["key"])
    for (k, c), v in rows.items():
        dd = dip.get(k, 0.0)
        for col in ("a", "b"):
            x = v[col]
            v[col + "j"] = None if x is None else ("closed" if k in closed else int((x - dd) // 1))
    return rows


def bad(x):
    return x == "closed" or (x is not None and x < 0)


print("| route | corner | rows | (b) < 0 base / a113 / v2 | (b)-dip < 0 a113 / v2 | (a)-dip < 0 a113 / v2 |")
print("|---|---|---|---|---|---|")
changes = {"a113": [], "base": []}
for route in routes:
    T = {t: load(t, route) for t in TREES}
    if T["v2"] is None:
        print("| %s | (v2 not run) |" % route)
        continue
    for c in ("slow", "fast"):
        keys = sorted({k for t in TREES if T[t] for (k, cc) in T[t] if cc == c})
        cnt = lambda t, col: sum(1 for k in keys if T[t] and (k, c) in T[t] and bad(T[t][(k, c)][col])) \
            if T[t] else "-"
        print("| %s | %s | %d | %s / %s / %s | %s / %s | %s / %s |" % (
            route, c, len(keys), cnt("base", "b"), cnt("a113", "b"), cnt("v2", "b"), cnt("a113", "bj"), cnt("v2", "bj"),
            cnt("a113", "aj"), cnt("v2", "aj")))
        for k in keys:
            n = T["v2"].get((k, c))
            for old in ("a113", "base"):
                if not T[old]:
                    continue
                o = T[old].get((k, c))
                cols = ("a", "b", "aj", "bj") if old == "a113" else ("a", "b", "bj")
                for col in cols:
                    oc = "b" if (old == "base" and col == "bj") else col      # base has no dip: its published column is b
                    vo, vn = (o or {}).get(oc), (n or {}).get(col)
                    if (vo is None) != (vn is None) or bad(vo) != bad(vn):
                        changes[old].append("%s %s %s %s: %s -> %s  [%s]" % (
                            route, c, col if old == "a113" else ("b->bj" if col == "bj" else col),
                            k.replace("bridge_i.udut.", ""), vo, vn, ((n or o or {}).get("how") or "")[:90]))
for old in ("a113", "base"):
    print()
    print("verdict changes v2 vs %s (%d):" % (old, len(changes[old])))
    for x in changes[old]:
        print("  " + x)
