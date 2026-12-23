#!/usr/bin/env python3
"""chain_trace_check.py SEL_TRACE PATS_MAP [RISE ACK FALL] -- auditor helper b1 (T273 B1-3): my own event check of the
sqrtsub s2 p8 (rj179) row Ix n13 -> n139_folink chain on a gensim trace (research's compiled simulator, run by bench_gate
on my rebuilt route): for every token (n13_req rise), (a) every chain node is at its OLD value when the leg starts,
(b) each node's edge follows its predecessor's edge (n13 -> joined (C3, also after n10/n11) -> either -> s[1] .. s[80]
-> n138_freq -> n139.c for the rise; n13 fall -> joined fall -> n138 fall (the gate tap) -> n139.c fall), (c) the
measured legs u+ -> w+, w+ -> u-, u- -> w- against v2's numbers (rule at the same corner) given as RISE ACK FALL."""
import re, sys
from collections import defaultdict
tr, pm = sys.argv[1], sys.argv[2]
v2 = [int(x) for x in sys.argv[3:6]] if len(sys.argv) >= 6 else None
name = {}
for l in open(pm):
    w, n = l.split(); name[w] = n.replace("bridge_i.udut.", "")
ev = defaultdict(list)       # net -> [(t, v)]
for l in open(tr):
    t, w, v = l.split()
    if w in name:
        ev[name[w]].append((int(t), v))
def val_at(n, t):          # value strictly before t (last change at time < t), '?' if none
    x = "?"
    for tt, v in ev[n]:
        if tt < t: x = v
        else: break
    return x
def next_edge(n, t, v):    # first time >= t the net takes value v
    for tt, vv in ev[n]:
        if tt >= t and vv == v: return tt
    return None
chain = ["joined", "either"] + ["uori6.udly.chain.s[%d]" % i for i in range(1, 81)] + ["n138_freq"]
chain = [c if c.startswith("n") or c.startswith("uori6.udly") else "uori6." + c for c in chain]
U, W = "n13_req", "ulink_n139_folink.c"
toks = [t for t, v in ev[U] if v == "1" and t > min(tt for tt, _ in ev[U])]
bad = 0; legs = []
for t0 in toks:
    errs = []
    olds = {c: val_at(c, t0) for c in chain + [W]}
    if any(v != "0" for v in olds.values()):
        errs.append("not old at u+: %s" % {c: v for c, v in olds.items() if v != "0"})
    tj = next_edge("uori6.joined", t0, "1")
    for o in ("n10_req", "n11_req"):
        to = None
        for tt, v in ev[o]:
            if tt <= tj and v == "1": to = tt
        if to is None or val_at(o, tj) != "1":
            errs.append("joined rose before %s" % o)
    prev, tp = U, t0
    for c in chain + [W]:
        tc = next_edge(c, tp, "1")
        if tc is None or tc <= tp:
            errs.append("%s rise at %s not after %s at %s" % (c, tc, prev, tp)); break
        # and no edge of c between t0 and its rise other than this one (no glitch)
        nchg = sum(1 for tt, _ in ev[c] if t0 <= tt <= tc)
        if nchg != 1: errs.append("%s: %d changes in the rise leg" % (c, nchg))
        prev, tp = c, tc
    tw = next_edge(W, t0, "1")
    tu = next_edge(U, tw, "0") if tw else None
    if tu is None or next_edge(W, tu, "0") is None:
        print("token u+ %9d  cut by the trace window: skipped" % t0); continue
    # fall: at u-, joined / s[80] / n138 at 1
    for c in ("uori6.joined", "uori6.udly.chain.s[80]", "n138_freq", W):
        if val_at(c, tu) != "1": errs.append("%s not 1 at u-" % c)
    tjf = next_edge("uori6.joined", tu, "0"); tnf = next_edge("n138_freq", tu, "0"); twf = next_edge(W, tu, "0")
    if not (tu < tjf < tnf < twf): errs.append("fall order u- %s joined- %s n138- %s w- %s" % (tu, tjf, tnf, twf))
    legs.append((t0, tw - t0, tu - tw, twf - tu))
    bad += bool(errs)
    print("token u+ %9d  rise %6d ack %5d fall %5d  u+->w- %6d  %s" % (t0, tw - t0, tu - tw, twf - tu, twf - t0,
          "OK" if not errs else "; ".join(errs)[:300]))
if legs:
    mr, ma, mf = (min(l[i] for l in legs) for i in (1, 2, 3))
    mt = min(l[1] + l[2] + l[3] for l in legs)
    print("tokens %d, order/old-value errors in %d; min rise %d ack %d fall %d, min u+->w- %d" % (len(legs), bad, mr, ma, mf, mt))
    if v2:
        print("v2 (same corner): rise %d ack %d fall %d sum %d -> measured - v2: rise %+d ack %+d fall %+d sum %+d" % (
            v2[0], v2[1], v2[2], sum(v2), mr - v2[0], ma - v2[1], mf - v2[2], mt - sum(v2)))
