#!/usr/bin/env python3
"""carry_walk_own.py (audit, board item 36): own walk of every ring of carry_ro_top through the route's prjxray SDF.

    python3 -I carry_walk_own.py XRAY.sdf PREDICTED.tsv

For ring grp[g].ro[b]: the timing graph (every IOPATH and INTERCONNECT arc of the SDF) restricted to the ring's own cells
(instance names starting grp[g].ro[b].) and the nets between them; the one simple cycle through the ring's NAND
(".inv"). Period = 2 x loop (one inversion). Terms, from each arc's (FAST_MIN : SLOW_MIN : SLOW_MAX) triple:
  LO = 2 sum FAST_MIN; C = 2 sum span of CARRY4 IOPATH arcs; F = 2 sum span of SELMUX2_1 IOPATH arcs; R = 2 sum span
  of every other arc (LUT IOPATH, INTERCONNECT incl. site pips) -- the split carry_fit.py's model uses
  (P = LO + x R + yc C + yf F). Compared with research's PREDICTED.tsv (carry_predict.py) ring by ring.
No research code imported.
"""
import collections
import csv
import re
import sys

sdf, predp = sys.argv[1], sys.argv[2]
un = lambda s: s.replace("\\", "")
TR = r"\((-?\d+):(-?\d+):(-?\d+)\)"


def split_pin(ref):
    k = len(ref) - 1
    while k >= 0 and not (ref[k] == "/" and (k == 0 or ref[k - 1] != "\\")):
        k -= 1
    return un(ref[:k]), ref[k + 1:]


arcs = collections.defaultdict(list)   # node -> [(node, (lo, mid, hi), kind)]
ct = inst = None
for ln in open(sdf):
    s = ln.strip()
    if s.startswith("(CELLTYPE"):
        ct = s.split('"')[1]
    elif s.startswith("(INSTANCE"):
        inst = un(s[len("(INSTANCE"):].rstrip(")").strip())
    elif s.startswith("(IOPATH"):
        m = re.match(r"\(IOPATH\s+(\S+)\s+(\S+)\s+" + TR + r"\s*" + TR, s)
        if m:
            t1 = tuple(int(x) for x in m.group(3, 4, 5)); t2 = tuple(int(x) for x in m.group(6, 7, 8))
            tri = tuple(max(a, b) for a, b in zip(t1, t2))
            arcs[inst + "/" + m.group(1)].append((inst + "/" + m.group(2), tri, ct))
    elif s.startswith("(INTERCONNECT"):
        p = s.split()
        a, b = split_pin(p[1]), split_pin(p[2])
        m = re.findall(TR, s)
        t1 = tuple(int(x) for x in m[0]); t2 = tuple(int(x) for x in m[1]) if len(m) > 1 else t1
        tri = tuple(max(x, y) for x, y in zip(t1, t2))
        arcs[a[0] + "/" + a[1]].append((b[0] + "/" + b[1], tri, "IC"))


def ring_cycle(prefix):
    """the simple cycles from prefix+'inv/O6'-ish output back to the inv's inputs, inside the ring's cells"""
    inv = prefix + "inv"
    starts = [n for n in arcs if n.startswith(inv + "/")]
    outs = set()
    for n in starts:
        for d, tri, k in arcs[n]:
            if k != "IC" and d.startswith(inv + "/"):
                outs.add(d)
    cycles = []
    for o in outs:
        # DFS from inv output; end when we reach an inv input pin whose IOPATH leads to o
        stack = [(o, [o], [])]
        while stack:
            node, path, used = stack.pop()
            for d, tri, k in arcs.get(node, ()):
                cell = d.rsplit("/", 1)[0]
                if not cell.startswith(prefix):
                    continue
                if cell == inv and k == "IC":
                    # entered the NAND: close through its IOPATH to o
                    for d2, tri2, k2 in arcs.get(d, ()):
                        if d2 == o:
                            cycles.append(used + [(node, d, tri, k), (d, d2, tri2, k2)])
                    continue
                if d in path:
                    continue
                stack.append((d, path + [d], used + [(node, d, tri, k)]))
    return cycles


pred = list(csv.DictReader(open(predp), delimiter="\t"))
worst = {"lo": 0, "R": 0, "C": 0, "F": 0}
nbad = 0
multi = 0
for r in pred:
    g, b = r["g"], r["b"]
    prefix = "grp[%s].ro[%s]." % (g, b)
    cyc = ring_cycle(prefix)
    if len(cyc) != 1:
        multi += 1
        # several cycles (e.g. both CARRY4 outputs reachable): keep the one with the most arcs that end at CO3/O,
        # report it
    if not cyc:
        print("%s: NO CYCLE" % r["ring"])
        nbad += 1
        continue
    best = max(cyc, key=lambda c: sum(t[2][2] for t in c))
    lo = 2 * sum(t[2][0] for t in best)
    C = 2 * sum(t[2][2] - t[2][0] for t in best if t[3] == "CARRY4")
    F = 2 * sum(t[2][2] - t[2][0] for t in best if t[3] == "SELMUX2_1")
    R = 2 * sum(t[2][2] - t[2][0] for t in best if t[3] not in ("CARRY4", "SELMUX2_1"))
    own = {"lo": lo, "R": R, "C": C, "F": F}
    theirs = {"lo": float(r["lo_ps"]), "R": float(r["R_ps"]), "C": float(r["C_ps"]), "F": float(r["F_ps"])}
    d = {k: own[k] - theirs[k] for k in own}
    for k in d:
        worst[k] = max(worst[k], abs(d[k]))
    flag = "" if all(abs(v) <= 2 for v in d.values()) else "  DIFF"
    if flag:
        nbad += 1
    print("%s %s%s arcs %d cycles %d own LO %d R %d C %d F %d | pred %s %s %s %s%s" % (
        r["ring"], r["kind"], r["n"], len(best), len(cyc), lo, R, C, F, r["lo_ps"], r["R_ps"], r["C_ps"], r["F_ps"], flag))
print("rings %d; differing by > 2 ps: %d; rings with more than one cycle: %d; worst |diff| ps: %s" % (len(pred), nbad, multi, worst))
