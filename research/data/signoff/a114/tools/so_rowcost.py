#!/usr/bin/env python3
"""so_rowcost.py OUTDIR ROUTE_DIR ARCS_TSV TREE KEY... -- a114: so_cost2.py's pricing for single rows (the coordinator's
ask on formal A113 Q-S6: gather_s4 uaddi1 / horner_s2 uaddi20 at the FAST corner). Per row KEY and corner: (a), (b),
(b) minus joindip.tsv's dip (the published column), the plain all-MAX run's value (v_max: every arc at the corner's
MAX, formal's Q-S6 reading), the row's knob line, its current size (sizes.vh), its element delay at the corner's MIN
(median over the line's elements, IC g[i]/O6 -> g[i+1] + IO g[i+1] -> O6, from ARCS_TSV), and the elements a pad-only
fix needs: ceil(deficit / that element delay) (the line is on the must-be-later side). NOT a sizing: the pad's effect
on the row's own data leg and on other rows is not re-measured."""
import collections, csv, json, math, os, re, statistics, sys

out, rd, arcs, tree = sys.argv[1:5]
keys = sys.argv[5:]
prefix = "bridge_i.udut."
sys.path.insert(0, os.path.join(tree, "research", "tools"))
import corner_audit as CA  # noqa: E402
COL = {"slow": "slow_min_ps", "fast": "fast_min_ps"}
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
                if o is not None:
                    for c in COL.values():
                        elem[mac][c].append(int(r[c]) + int(o[c]))
dip = {}
jp = os.path.join(out, "joindip.tsv")
if os.path.exists(jp):
    for r in csv.DictReader(open(jp), delimiter="\t"):
        dip[r["key"]] = r
for key in keys:
    for corner in ("fast", "slow"):
        row = next((r for r in csv.DictReader(open(os.path.join(out, corner + ".tsv")), delimiter="\t")
                    if r["key"] == key), None)
        if row is None:
            print("%s %s: no row" % (key, corner))
            continue
        a, b = int(row["a_nocrpr"]), int(row["b_crpr"])
        jd = dip.get(key)
        if jd is None:
            bj, dtxt = b, "no dip tool"
        elif jd["dip"] in ("", "None") and jd.get("verdict_b") == "FAIL":
            bj, dtxt = None, "dip tool FAILED CLOSED: %s" % jd.get("note", "")[:80]
        elif jd["dip"] in ("", "None"):
            bj, dtxt = b, "no dip (%s)" % jd.get("verdict_b")
        else:
            bj, dtxt = math.floor(b - float(jd["dip"])), "dip %s" % jd["dip"]
        k = row.get("knob") or ""
        k = k if k.startswith(prefix) or not k else prefix + k
        mac = CA.macro(k) if k else None
        es = elem[mac][COL[corner]] if mac else []
        e = statistics.median(es) if es else None
        worst = min(x for x in (a, b, bj) if x is not None) if bj is not None else min(a, b)
        need = math.ceil(-(bj if bj is not None else b) / e) if e and (bj if bj is not None else b) < 0 else 0
        print("%s %s: (a) %+d (b) %+d published %s (%s); all-%s-MAX run (v_max) %s; knob %s size %s; element at "
              "%s_MIN %s ps (%d elements measured); pad-only fix of the published value: %s element(s)" % (
                  key.replace(prefix, ""), corner, a, b, "%+d" % bj if bj is not None else "FAIL", dtxt,
                  corner.upper(), row.get("v_max"), k.replace(prefix, "") or "-", sizes.get(mac, "?") if mac else "-",
                  corner.upper(), "%.0f" % e if e else "?", len(es), "+%d" % need if e else "?"))
