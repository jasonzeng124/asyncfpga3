#!/usr/bin/env python3
"""q4_qhalf.py RESEARCH_WORKTREE ROUTED_JSON SDF -- audit T261 (Q4): ce_return's twin timing (926ee6fbc7) on a
bd_c2n_split route at FAST_MIN.  ce_return analyses the hold half <C>$LUT5 (O5) only: its loop = IOPATH h->O5 + wire
O5->h pin + LAG (LAG = max over data pins of O5 - O6 IOPATH), its return to data pin p' = arrival at p' (timed from
q's O6 switch) + IOPATH p'->O5.  The q half <C>$LUT6 (O6, the readers' signal) reads the same pins and races the same
h: its own margin is  arrival + IOPATH p'->O6 - (LAG + wire + IOPATH h->O6)  = ce_return's margin - (lag[p'] - lag[h]),
lag[x] = IOPATH x->O5 - IOPATH x->O6.  This prints, per route: ce_return's gate figure (its own analyse(), every pin of
every split hold half, guarded as ceret_gate.py), the same with the q half's reference, and the IOPATHs read by the
audit's own SDF parser (FAST_MIN = the first number of each triple) checked against ce_return's."""
import os, re, sys, collections
W, RJ, SDF = sys.argv[1:4]
sys.path.insert(0, os.path.join(W, "research/tools"))
import ce_return  # the thing under test
GL, GH = [float(re.search(r"^%s\s*=\s*([0-9.]+)" % k, open(os.path.join(W, "cells/verify/skew.py")).read(), re.M).group(1))
          for k in ("GUARD_LO", "GUARD_HI")]
# ---- own SDF parse (FAST_MIN: field 0 of each (a:b:c), the larger of rise / fall) ----
RX_INST = re.compile(r"\(INSTANCE\s*([^)]*)\)"); RX_IO = re.compile(r"\(IOPATH\s+(\S+)\s+(\S+)\s+(.*)\)\s*$")
unesc = lambda s: re.sub(r"\\(.)", r"\1", s.strip())
own = collections.defaultdict(dict); inst = None
for line in open(SDF):
    m = RX_INST.search(line)
    if m: inst = unesc(m.group(1)); continue
    m = RX_IO.search(line)
    if m and inst and re.search(r"\.ctl\.u\.u\$LUT[56]$", inst):
        v = [float(t.split(":")[0]) for t in re.findall(r"\(([^()]*)\)", m.group(3)) if t.count(":") == 2]
        own[inst][(m.group(1), m.group(2))] = max(v)
adj, io, ic, ci, ces, info = ce_return.build(RJ, SDF, "fast_min", "bridge_i.udut.")
rows, mism, n_pairs = [], 0, 0
for r in ces:
    if not r.get("twin") or not r["name"].startswith("bridge_i.udut."): continue
    res = ce_return.analyse(adj, io, ic, ci, r, "bridge_i.udut.", 5000)
    if res is None: continue
    loop, prs = res; n_pairs += 1
    h5, h6 = r["name"], r["twin"]
    d5 = {p: v for (p, o), v in own[h5].items() if o == "O5"}; d6 = {p: v for (p, o), v in own[h6].items() if o == "O6"}
    # own parse vs ce_return's io (same corner)
    for p in d5:
        if (p, "O5") in io.get(h5, {}) and abs(io[h5][(p, "O5")][ci] - d5[p]) > 0.5: mism += 1
    fb = r["fb"]
    lag = {p: d5[p] - d6[p] for p in d5 if p in d6}
    for x in prs:
        if x["ret"] is None or x["cls"] != "INTERNAL": continue
        p = x["pin"]
        g5 = GL * x["ret"] - GH * loop
        ret6 = x["ret"] - lag[p]; loop6 = loop - lag[fb]
        g6 = GL * ret6 - GH * loop6
        rows.append((h5, p, fb, loop, x["ret"], lag[p], lag[fb], g5, g6))
print("route %s\nsplit hold halves analysed %d; IOPATH mismatches own parse vs ce_return %d; GUARD_LO %.2f GUARD_HI %.2f" % (
    RJ, n_pairs, mism, GL, GH))
if rows:
    w5 = min(rows, key=lambda t: t[7]); w6 = min(rows, key=lambda t: t[8])
    d = sorted(t[8] - t[7] for t in rows)
    print("pins %d; worst guarded, hold half (ceret_gate's reference): %.0f at %s/%s (loop %.0f ret %.0f)" % (len(rows), w5[7], w5[0], w5[1], w5[3], w5[4]))
    print("worst guarded, q half's reference: %.0f at %s/%s (lag[p'] %.0f lag[h] %.0f)" % (w6[8], w6[0], w6[1], w6[5], w6[6]))
    print("q-half minus hold-half guarded, over pins: min %.1f median %.1f max %.1f; pins where the q half is tighter: %d" % (
        d[0], d[len(d) // 2], d[-1], sum(1 for x in d if x < 0)))
    print("lag[h] over pairs: %s" % sorted(collections.Counter(int(t[6]) for t in rows).items()))
    print("lag[p'] over pins: %s" % sorted(collections.Counter(int(t[5]) for t in rows).items()))
