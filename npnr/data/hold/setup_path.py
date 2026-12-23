#!/usr/bin/env python3
"""setup_path.py ARCS_TSV XRAY_SDF PERIOD_PS NODE... -- the slow-corner setup slack of one flop -> flop path given as its
nodes (launch Q, ..., capture D): launch clock SLOW_MAX (PS7 -> BUFG -> CK, from arcs.tsv) + clk->Q SLOW_MAX + every arc
SLOW_MAX + the SDF's setup (nextpnr's SETUPHOLD setup field, max) against the period + capture clock SLOW_MIN (no CRPR
credit: pessimistic by the shared spine's SLOW spread).  For the before / after cost of a detour on that path."""
import re, sys
arcs_tsv, sdf, period = sys.argv[1], sys.argv[2], float(sys.argv[3]); nodes = sys.argv[4:]
rows = {}
with open(arcs_tsv) as f:
    h = f.readline().rstrip("\n").split("\t"); ix = {k: i for i, k in enumerate(h)}
    for l in f:
        r = l.rstrip("\n").split("\t")
        rows.setdefault((r[ix["src"]], r[ix["dst"]]), []).append((int(r[ix["slow_min_ps"]]), int(r[ix["slow_max_ps"]])))
def arc(s, d, col):
    v = rows.get((s, d))
    if not v:
        sys.exit("no arc %s -> %s" % (s, d))
    return max(x[col] for x in v) if col == 1 else min(x[col] for x in v)
def clk(cell, col):
    ck = cell + "/CK"
    b = [k for k in rows if k[1] == ck]
    bufg = b[0][0].rsplit("/", 1)[0]
    ps = [k for k in rows if k[1].startswith(bufg + "/I")][0]
    return arc(ps[0], ps[1], col) + arc(bufg + "/I0", bufg + "/O", col) + arc(b[0][0], ck, col)
lc, cc = nodes[0].rsplit("/", 1)[0], nodes[-1].rsplit("/", 1)[0]
t = clk(lc, 1) + arc(lc + "/CK", nodes[0], 1); parts = ["launch clk+clk->Q %d" % t]
for a, b in zip(nodes, nodes[1:]):
    w = arc(a, b, 1); t += w; parts.append("%s->%s %d" % (a.rsplit("/", 1)[1], b.rsplit("/", 1)[1], w))
text = open(sdf).read()
inst = cc.replace("$", "\\$").replace(":", "\\:")
m = re.search(r"\(INSTANCE %s\)(.*?)\(CELL" % re.escape(inst), text, re.S)
su = max(int(x) for x in re.findall(r"\(SETUPHOLD \((?:pos|neg)edge %s\) \(posedge CK\) \((-?\d+):" % nodes[-1].rsplit("/", 1)[1], m.group(1)))
req = period + clk(cc, 0) - su
print("data %d ps (%s); setup %d; capture clk SLOW_MIN %d; slack %.0f ps at %.0f ps" % (t, ", ".join(parts), su, clk(cc, 0), req - t, period))
