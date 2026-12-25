#!/usr/bin/env python3
"""census_agg.py CENSUS_DIR OUT_DIR -- the v341d census tables from census.sh's per-route TSVs (v341d_census.py output).

Per route key, four files: {slow,fast}_{new,old}.tsv (new = part (3)'s unescape, old = HEAD's).  Columns of a row:
kind corner base links t_fill t_exit tbH tbP tbVL tbV mH mP mVL mV statusV.  The walks: H = HEAD's blind shortest_to,
P = polf's walk (elem_arc on forced elements only), VL = elem_arc on LUT hops only (+ forced), V = the patch (elem_arc on
every cell hop).  So, per F row (margins at the sign-off twin, guard 0):
  part (3) alone        H_new  vs H_old           polf alone          P_old vs H_old
  part (2b) elem_arc    V_old  vs P_old (LUT hops: VL vs P; other cells: V vs VL)
  part (2) together     V_old  vs H_old           all parts           V_new vs H_old
Part (1) changes no margin by construction (margins are order-free); the per-route meta chains_reversed_same=True says
the F and F' rows are equal with the chains dict reversed, and the tie sample (tie_run.py) covers the level walks.
A row is VIOL when its margin < 0, NA when its walk gave none.  A route is NOT-CLEAN under a column when an F row (and,
for the patched columns, an F' row other than an exhaustive no-path) is VIOL or NA.  Writes rows.tsv and summary.txt."""
import collections, pathlib, statistics, sys

cdir, odir = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
odir.mkdir(parents=True, exist_ok=True)
COLS = ("H", "P", "VL", "V")
rows = {}            # (corner, unesc) -> {(key, kind, base): rec}
meta = collections.defaultdict(dict)
skipped, missing, nofast = [], [], set()
for d in sorted(p for p in cdir.iterdir() if p.is_dir()):
    key = d.name
    if (d / "skip").exists():
        skipped.append(key)
        continue
    if not (d / "done").exists():
        continue
    for c in ("slow", "fast"):
        for u in ("new", "old"):
            f = d / f"{c}_{u}.tsv"
            if not f.exists() or not f.stat().st_size:
                e = d / f"{c}_{u}.err"
                if c == "fast" and e.exists() and "has no FAST_MAX comment" in e.read_text():
                    nofast.add(key)
                else:
                    missing.append(f"{key} {c}_{u}")
                continue
            for line in f.read_text().splitlines():
                if line.startswith("# meta"):
                    for kv in line[7:].split():
                        k, _, v = kv.partition("=")
                        meta[(key, c, u)][k] = v
                    continue
                if not line.strip() or line.startswith("#"):
                    continue
                x = line.split("\t")
                kind, corner, base, n, t_fill, t_exit = x[:6]
                num = lambda s: None if s in ("NA", "LIMIT") else int(s)
                rec = dict(kind=kind, base=base, links=int(n), t_fill=num(t_fill), t_exit=num(t_exit),
                           tb={k: num(v) for k, v in zip(COLS, x[6:10])}, m={k: num(v) for k, v in zip(COLS, x[10:14])},
                           raw={k: v for k, v in zip(COLS, x[10:14])}, st=x[14])
                rows.setdefault((c, u), {})[(key, kind, base)] = rec

with open(odir / "rows.tsv", "w") as fo:
    fo.write("route\tcorner\tunescape\tkind\tbase\tlinks\tt_fill\tt_exit\tmH\tmP\tmVL\tmV\tstatusV\n")
    for (c, u), rr in sorted(rows.items()):
        for (key, kind, base), r in sorted(rr.items()):
            fo.write("\t".join([key, c, u, kind, base, str(r["links"]), str(r["t_fill"]), str(r["t_exit"])]
                               + [r["raw"][k] for k in COLS] + [r["st"]]) + "\n")

out = []
P = out.append


def verdict(r, col):
    if r["kind"] == "F'" and r["st"] == "NOPATH":
        return "excused"
    m = r["m"][col] if r["st"] not in ("NOPATH",) and not r["st"].startswith("NA") else None
    if r["st"].startswith("NA") or r["st"] == "NOPATH":
        m = None
    return "NA" if m is None else ("VIOL" if m < 0 else "ok")


def dist(v):
    if not v:
        return "-"
    v = sorted(v)
    return "%d / %d / %d" % (statistics.median(v), v[int(0.9 * (len(v) - 1))], v[-1])


def compare(name, a, b, corner):
    """rows (F only) whose margin differs between (setA, colA) and (setB, colB): count up / down, sizes."""
    (ua, ca), (ub, cb) = a, b
    A, B = rows.get((corner, ua), {}), rows.get((corner, ub), {})
    keys = [k for k in A if k[1] == "F"]
    keysb = {k for k in B if k[1] == "F"}
    both = [k for k in keys if k in keysb]
    up, down, na = [], [], 0
    for k in both:
        x, y = A[k]["m"][ca], B[k]["m"][cb]
        if A[k]["st"].startswith("NA"):
            x = None
        if B[k]["st"].startswith("NA"):
            y = None
        if x is None or y is None:
            na += (x is None) != (y is None)
            continue
        if y > x:
            up.append(y - x)
        elif y < x:
            down.append(x - y)
    routes_ch = len({k[0] for k in both if A[k]["m"][ca] != B[k]["m"][cb]})
    only = len(set(keys) ^ keysb)
    P(f"| {name} | {corner} | {len(both)} | {len(up)} | {dist(up)} | {len(down)} | {dist(down)} | {na} | {only} | {routes_ch} |")


routes = {k for rr in rows.values() for (k, _, _) in rr}
P(f"# v341d census: {len(routes)} routes with rows, {len(skipped)} skipped (no xray.sdf / routed json), "
  f"{len(missing)} missing files; {len(nofast)} routes have no FAST corner (old SDF, no FAST_MAX comment: no FAST rows)")
if missing:
    P("missing: " + ", ".join(missing))
P("")
P("## F rows: margin changes by part (sign-off twin, guard 0; ps)")
P("| part | corner | F rows | raised | median / p90 / max raise | lowered | median / p90 / max drop | NA<->number | rows in one arm only | routes changed |")
P("|---|---|---|---|---|---|---|---|---|---|")
for corner in ("slow", "fast"):
    compare("(3) alone: H old->new", ("old", "H"), ("new", "H"), corner)
    compare("polf alone: H->P (old)", ("old", "H"), ("old", "P"), corner)
    compare("(2b) elem_arc: P->V (old)", ("old", "P"), ("old", "V"), corner)
    compare("  LUT hops: P->VL (old)", ("old", "P"), ("old", "VL"), corner)
    compare("  other cells: VL->V (old)", ("old", "VL"), ("old", "V"), corner)
    compare("(2) together: H->V (old)", ("old", "H"), ("old", "V"), corner)
    compare("(3) on the patched rule: V old->new", ("old", "V"), ("new", "V"), corner)
    compare("all parts: H old -> V new", ("old", "H"), ("new", "V"), corner)
P("")
P("Part (1): margins are order-free by construction; chains_reversed_same per route-corner-unescape run:")
cnt = collections.Counter(m.get("chains_reversed_same") for m in meta.values())
P("  " + ", ".join(f"{k}={v}" for k, v in sorted(cnt.items(), key=str)))
P("")

P("## F' (rule F', the patch's walk V; new unescape)")
P("| corner | routes | FASTRISE lines | measured | excused (exhaustive no path) | gating NA | VIOL | min margin (route, line) | p10 margin |")
P("|---|---|---|---|---|---|---|---|---|")
for corner in ("slow", "fast"):
    rr = rows.get((corner, "new"), {})
    fr = {k: r for k, r in rr.items() if k[1] == "F'"}
    meas = [(r["m"]["V"], k) for k, r in fr.items() if r["st"] in ("ok", "VIOL")]
    nop = sum(r["st"] == "NOPATH" for r in fr.values())
    na = [k for k, r in fr.items() if r["st"].startswith("NA")]
    viol = [k for k, r in fr.items() if r["st"] == "VIOL"]
    mn = min(meas) if meas else (None, ("-", "-", "-"))
    ms = sorted(m for m, _ in meas)
    p10 = ms[int(0.1 * (len(ms) - 1))] if ms else "-"
    P(f"| {corner} | {len({k[0] for k in fr})} | {len(fr)} | {len(meas)} | {nop} | {len(na)} | {len(viol)} | "
      f"{mn[0]} ({mn[1][0]}, {mn[1][2]}) | {p10} |")
    for k in na:
        P(f"  gating NA {corner}: {k[0]} {k[2]} {rr[k]['st']}")
    for k in viol:
        P(f"  VIOL {corner}: {k[0]} {k[2]} margin {rr[k]['m']['V']}")
P("")
P("F' rows changed by part (3) (V old -> new):")
for corner in ("slow", "fast"):
    A, B = rows.get((corner, "old"), {}), rows.get((corner, "new"), {})
    ka = {k for k in A if k[1] == "F'"}
    kb = {k for k in B if k[1] == "F'"}
    ch = [k for k in ka & kb if (A[k]["m"]["V"], A[k]["st"]) != (B[k]["m"]["V"], B[k]["st"])]
    P(f"  {corner}: {len(ka & kb)} in both, {len(ch)} changed, {len(ka ^ kb)} in one arm only")
    for k in ch[:20]:
        P(f"    {k[0]} {k[2]}: {A[k]['st']} {A[k]['m']['V']} -> {B[k]['st']} {B[k]['m']['V']}")
P("")

P("## Verdicts (row level and route level, F and F')")
P("Row verdicts: ok / VIOL / NA (gating) / excused (F' exhaustive no path).  HEAD = F rows, column H, old unescape;")
P("patched = F rows column V + F' rows, new unescape.")
for corner in ("slow", "fast"):
    A, B = rows.get((corner, "old"), {}), rows.get((corner, "new"), {})
    trans = collections.Counter()
    listed = []
    for k in sorted(set(A) | set(B)):
        va = verdict(A[k], "H") if k in A and k[1] == "F" else ("absent" if k[1] == "F'" else "missing")
        vb = verdict(B[k], "V") if k in B else "missing"
        trans[(k[1], va, vb)] += 1
        if va != vb and not (k[1] == "F'" and vb in ("ok", "excused")):
            listed.append((k, va, vb))
    P(f"  {corner}: " + ", ".join(f"{kd} {a}->{b}: {n}" for (kd, a, b), n in sorted(trans.items())))
    for k, va, vb in listed:
        P(f"    CHANGE {corner} {k[0]} {k[1]} {k[2]}: {va} -> {vb}")
    rh = collections.defaultdict(lambda: "CLEAN")
    rp = collections.defaultdict(lambda: "CLEAN")
    for k, r in A.items():
        rh[k[0]]
        if k[1] == "F" and verdict(r, "H") in ("VIOL", "NA"):
            rh[k[0]] = "NOT-CLEAN"
    for k, r in B.items():
        rp[k[0]]
        if verdict(r, "V") in ("VIOL", "NA"):
            rp[k[0]] = "NOT-CLEAN"
    ch = [(k, rh[k], rp[k]) for k in sorted(set(rh) | set(rp)) if rh[k] != rp[k]]
    P(f"  {corner} routes: HEAD CLEAN {sum(v == 'CLEAN' for v in rh.values())} / {len(rh)}, patched CLEAN "
      f"{sum(v == 'CLEAN' for v in rp.values())} / {len(rp)}; CLEAN<->NOT-CLEAN changes: {len(ch)}")
    for k, a, b in ch:
        P(f"    ROUTE {corner} {k}: {a} -> {b}")
P("")
P("Meta: escaped_backslashes (routes with > 0, new-unescape slow runs): "
  + str(sum(int(m.get("escaped_backslashes", 0)) > 0 for (k, c, u), m in meta.items() if c == "slow" and u == "new")))
P("skipped: " + (", ".join(skipped) if skipped else "none"))
(odir / "summary.txt").write_text("\n".join(out) + "\n")
print("\n".join(out))
