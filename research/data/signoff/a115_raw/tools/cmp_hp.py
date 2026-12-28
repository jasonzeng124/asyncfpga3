#!/usr/bin/env python3
"""cmp_hp.py RUNS ROUTE... -- a115: the corner sign-off of head (0647ce6577) and patched (head + a115.patch) on the same
routes, per gating row and corner. RUNS/<tree>/<route>/{slow,fast}.tsv + joindip.tsv (signoff_joindip.py of the same
tree). Columns a, b, aj / bj = a / b minus joindip's dip (bj is the published column; a row the dip tool failed closed is
"closed"). Prints per route and corner the counts below 0, every verdict change (any column), every Ch / S row's
values in both trees, and every row whose numbers moved without a verdict change."""
import csv, os, sys
runs, routes = sys.argv[1], sys.argv[2:]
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
        for col in ("a", "b"):
            x = v[col]
            v[col + "j"] = None if x is None else ("closed" if k in closed else int((x - dip.get(k, 0.0)) // 1))
    return rows


bad = lambda x: x == "closed" or (x is not None and x < 0)
print("| route | corner | gating rows | (a) < 0 head / patched | (b) < 0 head / patched | (b)-dip < 0 head / patched |")
print("|---|---|---|---|---|---|")
changes, moved, chs = [], [], []
for route in routes:
    H, Pt = load("head", route), load("patched", route)
    if H is None or Pt is None:
        print("| %s | (not run: head %s, patched %s) |" % (route, H is not None, Pt is not None))
        continue
    for c in ("slow", "fast"):
        keys = sorted({k for T in (H, Pt) for (k, cc) in T if cc == c})
        cnt = lambda T, col: sum(1 for k in keys if (k, c) in T and bad(T[(k, c)][col]))
        print("| %s | %s | %d | %d / %d | %d / %d | %d / %d |" % (route, c, len(keys), cnt(H, "a"), cnt(Pt, "a"),
                                                                 cnt(H, "b"), cnt(Pt, "b"), cnt(H, "bj"), cnt(Pt, "bj")))
        for k in keys:
            o, n = H.get((k, c)) or {}, Pt.get((k, c)) or {}
            kk = k.replace("bridge_i.udut.", "")
            for col in ("a", "b", "aj", "bj"):
                vo, vn = o.get(col), n.get(col)
                if (vo is None) != (vn is None) or bad(vo) != bad(vn):
                    changes.append("%s %s %s %s: %s -> %s" % (route, c, col, kk, vo, vn))
            vals = lambda d: tuple(d.get(x) for x in ("a", "b", "aj", "bj"))
            if (n.get("rule") or o.get("rule")) in ("Ch", "S"):
                chs.append("%s %s %s: head a/b/aj/bj %s, patched %s" % (route, c, kk, vals(o), vals(n)))
            elif vals(o) != vals(n):
                moved.append("%s %s %s: head %s -> patched %s" % (route, c, kk, vals(o), vals(n)))
print("\nverdict changes head -> patched (%d):" % len(changes))
for x in changes:
    print("  " + x)
print("\nCh and S rows (%d):" % len(chs))
for x in chs:
    print("  " + x)
print("\nother gating rows whose a / b / bj moved (%d):" % len(moved))
for x in moved:
    print("  " + x)
