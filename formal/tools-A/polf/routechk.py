#!/usr/bin/env python3
"""Untrusted checks of the polf patch on one route (formal A124).  argv: TREE(patched) ROUTE_DIR(xray.sdf, routed.json)"""
import sys, pathlib, re, json, heapq, collections, os
tree, rd = map(pathlib.Path, sys.argv[1:3])
sys.path.insert(0, str(tree / "cells/verify"))
sdf = rd / "xray.sdf"
lnk = rd / "xray_routed.json"
if not lnk.exists(): os.symlink((rd / "routed.json").resolve(), lnk)
sys.argv = [sys.argv[0], str(sdf)]
import tighten as T
T.SDF = sdf
edges, _, _, _ = T.parse_sdf(sdf)
dead, _ = T.false_arcs(edges); T.prune_dead(edges, dead)
back = T.back_map(edges); stops = T.storage_nodes(edges)
unate = T.arc_unateness(sdf)
ff, fr = T.fastfall_side_arcs(edges), T.fastrise_side_arcs(edges)
print("pins", len(edges), "unate arcs", len(unate), "+1", sum(v == 1 for v in unate.values()), "-1", sum(v == -1 for v in unate.values()))
print("fall_only taps", len(ff), "rise_only taps", len(fr))
# 1. IOPATH spread per (cell, output) in the raw SDF (all three columns of the first triple)
txt = sdf.read_text()
spread = collections.Counter(); worst = []
for m in re.finditer(r'\(CELLTYPE "([^"]*)"\)\s*\(INSTANCE\s+(\S*)\s*\)(.*?)\n\s*\)\n', txt, re.S):
    ct, inst, body = m.groups()
    per = collections.defaultdict(list)
    for a, o, tri in re.findall(r"\(IOPATH\s+(\S+)\s+(\S+)\s+\(([-\d.:]+)\)", body):
        per[o].append(tuple(int(float(x)) for x in tri.split(":")))
    for o, v in per.items():
        if len(v) < 2: continue
        for col in range(3):
            s = max(x[col] for x in v) - min(x[col] for x in v)
            spread[(ct, o, col, s)] += 1
            if s and col == 0: worst.append((s, ct, inst, o))
print("IOPATH spread per output (celltype, out, column, max-min): count")
for k, n in sorted(spread.items()):
    if k[0] == "SLICE_LUTX": print("  ", k, n)
lut_max = {}
for (ct, o, col, sp), n in spread.items():
    if ct == "SLICE_LUTX": lut_max[(o, col)] = max(lut_max.get((o, col), 0), sp)
print("SLICE_LUTX max per-output spread by (output, SDF column 0/1/2):", dict(sorted(lut_max.items())))
# 2. every one-sided tap's element: INIT and the function in (chain, tap)
cells = T.canon_routed_cells(list(json.loads((rd / "routed.json").read_text())["modules"].values())[0]["cells"])
def func_of(inst):
    c = cells.get(inst)
    if not c: return None
    init = c["parameters"].get("INIT"); at = c.get("attributes", {})
    phys = {}
    for k in range(1, 7):
        o = at.get(f"X_ORIG_PORT_A{k}")
        if o and o.startswith("I") and o[1:].isdigit(): phys[f"A{k}"] = int(o[1:])
    return init, phys
bad = collections.Counter(); kinds = collections.Counter()
for side, want in ((ff, "and"), (fr, "or")):
    for (s, d) in side:
        inst, pin = T.pin_split(d)
        fo = func_of(inst)
        if fo is None: bad[("nocell", want)] += 1; continue
        init, phys = fo
        n = len(init).bit_length() - 1
        bit = lambda a: int(init[len(init) - 1 - a])
        tap = phys.get(pin)
        ins = [ip for ip in set(x for x in back) if T.pin_split(ip)[0] == inst and not T.is_output(ip)]
        live = [T.pin_split(ip)[1] for ip in ins if any(T.is_output(o) and T.pin_split(o)[0] == inst for o, _ in edges.get(ip, ()))]
        ch = [p for p in live if p != pin]
        if tap is None or len(ch) != 1 or ch[0] not in phys: bad[("pins", want, tuple(sorted(live)), pin)] += 1; continue
        c = phys[ch[0]]
        tab = {}
        for a in range(1 << n):
            tab.setdefault(((a >> c) & 1, (a >> tap) & 1), set()).add(bit(a))
        f = {k: (min(v) if len(v) == 1 else "x") for k, v in tab.items()}
        got = "and" if f == {(0,0):0,(0,1):0,(1,0):0,(1,1):1} else "or" if f == {(0,0):0,(0,1):1,(1,0):1,(1,1):1} else str(sorted(f.items()))
        kinds[(want, got, init[-4:] if n == 2 else init)] += 1
print("one-sided tap elements (wanted, function found in (chain, tap), INIT): count")
for k, n in sorted(kinds.items()): print("  ", k, n)
print("  unresolved:", dict(bad))
# 3. which cells carry -1 arcs
neg = collections.Counter()
for (i, o), v in unate.items():
    if v == -1: neg[re.sub(r"\[\d+\]", "[]", T.pin_split(i)[0])[-48:]] += 1
print("-1 arcs by instance pattern (top 8):", neg.most_common(8))
