#!/usr/bin/env python3
"""so_cost2.py OUTDIR ROUTE_DIR ARCS_TSV [TREE] -- a114's copy of a113's so_cost.py (corner_audit from TREE, default the
a114 v2 snapshot; parts aj / bj = (a) / (b) minus joindip.tsv's dip, whichever tool wrote it: a113's capture-path bound or
a114's recursion; a row the dip tool failed closed is listed, not priced).  Original docstring: what signoff_audit.py's rows would cost the route's lines,
pad-only: per gating row below 0 under (a) / (b) / (c) at a corner, the deficit is charged to the row's knob (the
line the audit attributes it to), elements = ceil(deficit / the line's own element delay at that corner's MIN -- the
line is on the must-be-later side of the rows it is attributed on); per line the max over its rows and corners. Rows
without a knob are counted, not priced. NOT a sizing: no line is shortened (rows with room are not used), a pad's
effect on other rows is not re-measured, and the kernel-time figure is the added line delay, not a re-routed time."""
import collections, csv, json, math, os, re, statistics, sys

out, rd, arcs = sys.argv[1:4]
prefix = "bridge_i.udut."
sys.path.insert(0, os.path.join(sys.argv[4] if len(sys.argv) > 4 else "/tmp/bot/tmp/a114_trees/v2", "research", "tools"))
import corner_audit as CA  # noqa: E402
COL = {"slow": ("slow_min_ps", "slow_max_ps"), "fast": ("fast_min_ps", "fast_max_ps")}
RE_G = re.compile(r"^(?P<b>.+)\.chain\.g\[(?P<i>\d+)\]\.u$")
ic, io = {}, {}
for r in csv.DictReader(open(arcs), delimiter="\t"):
    (ic if r["kind"] == "IC" else io)[(r["src"], r["dst"])] = r
pnr = os.path.join(rd, "pnr")
cells = list(json.load(open(os.path.join(pnr, "soak_routed.json")))["modules"].values())[0]["cells"]
last_stage = {}
for n in cells:
    m = re.match(r"^(.*?)\.many\.stage\[(\d+)\]\.u\.", n)
    if m:
        last_stage[m.group(1)] = max(last_stage.get(m.group(1), -1), int(m.group(2)))
bases = collections.defaultdict(set)
for n in cells:
    m = RE_G.match(n)
    if m:
        bases[m.group("b")].add(int(m.group("i")))
sizes = CA.read_sizes(os.path.join(pnr, "sizes.vh"))[0]
# per-element delay of each line at each column: IC g[i]/O6 -> g[i+1]/pin + IO g[i+1]/pin -> O6
elem = collections.defaultdict(lambda: collections.defaultdict(list))
by_src = collections.defaultdict(list)
for (s, d), r in ic.items():
    by_src[s].append((d, r))
for b, ix in bases.items():
    mac = CA.macro(CA.knob_of_base(b, last_stage))
    for i in sorted(ix):
        src = "%s.chain.g[%d].u/O6" % (b, i)
        for d, r in by_src.get(src, ()):
            if d.startswith("%s.chain.g[%d].u/" % (b, i + 1)):
                o = io.get((d, "%s.chain.g[%d].u/O6" % (b, i + 1)))
                if o is None:
                    continue
                for c in ("fast_min_ps", "fast_max_ps", "slow_min_ps", "slow_max_ps"):
                    elem[mac][c].append(int(r[c]) + int(o[c]))
route_med = {c: statistics.median([v for m in elem.values() for v in m[c]] or [0])
             for c in ("fast_min_ps", "fast_max_ps", "slow_min_ps", "slow_max_ps")}
res = {}
# A113 Q-S5: an A'j row must carry the join dip at each corner (joindip.tsv from signoff_joindip.py): part "bj" is (b)
# minus formal's bound |q1 - q2| / 4 per join, "bx" (b) minus the crossing-aware dip (not the gate, not Lean-checked)
dip, closed = {}, []
jp = os.path.join(out, "joindip.tsv")
if os.path.exists(jp):
    for r in csv.DictReader(open(jp), delimiter="\t"):
        if r["dip"] not in ("", "None"):
            dip[r["key"]] = float(r["dip"])
        elif r.get("verdict_b") == "FAIL":
            closed.append(r["key"])
PARTS = (("a", "a_nocrpr", {}), ("b", "b_crpr", {}), ("aj", "a_nocrpr", dip), ("bj", "b_crpr", dip),
         ("c", "c_onevalue", {}))
for part, col, dd in PARTS:
    need, unk = collections.defaultdict(int), []
    for corner in ("slow", "fast"):
        p = os.path.join(out, corner + ".tsv")
        if not os.path.exists(p):
            continue
        for r in csv.DictReader(open(p), delimiter="\t"):
            if r["status"] != "gate" or r[col] in ("None", ""):
                continue
            m = int(r[col])
            if r["key"] in dd:
                m = math.floor(m - dd[r["key"]])
            if m >= 0:
                continue
            k = r.get("knob") or ""
            if k in ("", "None"):
                unk.append((corner, r["key"], m))
                continue
            if not k.startswith(prefix):
                k = prefix + k
            mac = CA.macro(k)
            lo = COL[corner][0]
            e = statistics.median(elem[mac][lo]) if elem[mac][lo] else route_med[lo]
            need[mac] = max(need[mac], math.ceil(-m / max(e, 1)))
    res[part] = (need, unk)
cur_total = sum(v for k, v in sizes.items() if k.startswith(CA.macro(prefix)))
print("route %s: %d lines in sizes.vh, %d elements; element (median, ps) fast_min %d fast_max %d slow_min %d slow_max %d"
      % (rd, len(sizes), cur_total, *(route_med[c] for c in ("fast_min_ps", "fast_max_ps", "slow_min_ps", "slow_max_ps"))))
for part, _, _ in PARTS:
    need, unk = res[part]
    add = sum(need.values())
    e288 = {m: (statistics.median(elem[m]["fast_min_ps"]) if elem[m]["fast_min_ps"] else route_med["fast_min_ps"],
                statistics.median(elem[m]["slow_max_ps"]) if elem[m]["slow_max_ps"] else route_med["slow_max_ps"])
            for m in need}
    ps288 = {m: n * (e288[m][0] + 0.288 * (e288[m][1] - e288[m][0])) for m, n in need.items()}
    print("  (%s) lines padded %d, elements +%d (%+.1f %% of the route's %d), per line %s; added line delay at band 0.288: "
          "sum %d ps, max %d ps; rows below 0 with no knob: %d%s"
          % (part, len(need), add, 100.0 * add / max(cur_total, 1), cur_total,
             ", ".join("%s %d->%d" % (m.replace(CA.macro(prefix), ""), sizes.get(m, -1), sizes.get(m, 0) + n)
                       for m, n in sorted(need.items(), key=lambda x: -x[1])[:8]) or "-",
             sum(ps288.values()), max(ps288.values(), default=0), len(unk),
             (" (" + "; ".join("%s %s %d" % u for u in unk[:4]) + ")") if unk else ""))
if closed:
    print("  dip tool failed closed (not priced): %d row(s): %s" % (len(closed), "; ".join(closed[:4])))
