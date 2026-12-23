#!/usr/bin/env python3
"""chain_trace_check2.py pats DBG UP CTL ROUTED_JSON NETS_MAP OUT_PATS
   chain_trace_check2.py check DBG UP CTL ROUTED_JSON NETS_MAP TRACE
-- auditor helper b1 (T273 B1-3), the generic form of chain_trace_check.py: the rise and fall chains v2 accepted for
the pair (UP, CTL) (my instrumented run's LEG lines, DBG), mapped LUT output pin -> routed-JSON net -> netlist wire
(the GLS run's nets.map); 'pats' writes the grep patterns for gls_trace.sh; 'check' reads the filtered trace and, for
every token (UP's rise), checks: every chain node at its old value when its leg starts, each node's edge after its
predecessor's, no extra edge inside the leg; and prints the measured legs against v2's (the CLOSE line)."""
import json, re, sys
from collections import defaultdict
mode, dbg, UP, CTL, rj, nm = sys.argv[1:7]
legs, close, cur, last = {}, None, None, None
for l in open(dbg):
    m = re.match(r"LEG (rise|fall) up=(\S+) ctl=(\S+) t=(\S+) nodes=\d+ fail=(.*)$", l)
    if m:
        e, up, ctl, t, fail = m.groups()
        cur = None
        if UP in up and CTL in ctl and e not in legs:
            cur = []; legs[e] = (fail, cur, int(t)); last = e
        continue
    m = re.match(r"CLOSE up=(\S+) rise=(\d+) ack=(\d+) fall=(\d+) close_rel=(\d+) t_close=(\d+)", l)
    if m:
        if cur is not None or (last == "fall" and close is None and "fall" in legs and UP in m.group(1)):
            pass
        if last == "fall" and close is None and UP in m.group(1):
            close = tuple(int(x) for x in m.groups()[1:])
        cur = None; last = None
        continue
    m = re.match(r"\s+(\S+)\s+->\s+(\S+)\s+(\S+)\s+(-?\d+)$", l)
    if m and cur is not None:
        if not cur: cur.append(m.group(1))
        cur.append(m.group(2))
assert "rise" in legs and "fall" in legs, legs.keys()
J = json.load(open(rj))["modules"]
mod = [v for v in J.values() if v.get("cells")][0]
bit2net = {}
for n, v in mod["netnames"].items():
    for b in v["bits"]:
        if b not in bit2net or len(n) < len(bit2net[b]): bit2net[b] = n
def net_of(pin):
    c, p = pin.rsplit("/", 1)
    for cc in (c, c + ("$LUT5" if p == "O5" else "$LUT6")):
        if cc in mod["cells"] and p in mod["cells"][cc]["connections"]:
            return bit2net[mod["cells"][cc]["connections"][p][0]]
    raise KeyError(pin)
w2n = {}
for l in open(nm):
    if l.startswith("#"): continue
    w, n = l.split(); w2n.setdefault(n, w)
def nodes(e):
    return [p for p in legs[e][1] if re.search(r"/O[56]?$", p)]
rise, fall = nodes("rise"), nodes("fall")
allnets = {p: net_of(p) for p in rise + fall}
if mode == "pats":
    with open(sys.argv[7], "w") as f:
        for p, n in allnets.items():
            if n in w2n: f.write(" %s \n" % w2n[n])
            else: print("no wire for", n)
    print("rise chain %d nodes, fall chain %d nodes, v2 rise %d fall %d (fail %s / %s), CLOSE %s" % (
        len(rise), len(fall), legs["rise"][2], legs["fall"][2], legs["rise"][0], legs["fall"][0], close))
    sys.exit()
ev = defaultdict(list)
n2w = {allnets[p]: w2n.get(allnets[p]) for p in allnets}
wset = {w: n for n, w in n2w.items() if w}
for l in open(sys.argv[7]):
    t, w, v = l.split()
    if w in wset: ev[wset[w]].append((int(t), v))
def val_before(n, t):
    x = "?"
    for tt, v in ev[n]:
        if tt < t: x = v
        else: break
    return x
def nxt(n, t, v):
    for tt, vv in ev[n]:
        if tt >= t and vv == v: return tt
    return None
U, W = allnets[rise[0]], allnets[rise[-1]]
rn, fn = [allnets[p] for p in rise], [allnets[p] for p in fall]
t_first = min(t for t, _ in ev[U])
res = []; bad = 0
for t0, v in ev[U]:
    if v != "1" or t0 == t_first: continue
    errs = []
    tw = nxt(W, t0, "1"); tu = nxt(U, tw, "0") if tw else None; twf = nxt(W, tu, "0") if tu else None
    if twf is None:
        print("token %d cut by the window" % t0); continue
    for n in rn[1:]:
        if val_before(n, t0) != "0": errs.append("rise node %s not 0 at u+" % n)
    for n in fn[1:]:
        if val_before(n, tu) != "1": errs.append("fall node %s not 1 at u-" % n)
    for seq, t_start, val in ((rn, t0, "1"), (fn, tu, "0")):
        tp = t_start
        for n in seq[1:]:
            tc = nxt(n, tp, val)
            if tc is None or tc <= tp:
                errs.append("%s->%s at %s not after %s" % (n, val, tc, tp)); break
            if sum(1 for tt, _ in ev[n] if t_start <= tt <= tc) != 1: errs.append("%s: extra edge in the leg" % n)
            tp = tc
    bad += bool(errs)
    res.append((tw - t0, tu - tw, twf - tu))
    print("token u+ %9d rise %6d ack %5d fall %5d %s" % (t0, tw - t0, tu - tw, twf - tu, "OK" if not errs else "; ".join(errs)[:300]))
if res:
    mr, ma, mf = (min(r[i] for r in res) for i in range(3))
    print("tokens %d, errors in %d; min rise %d ack %d fall %d" % (len(res), bad, mr, ma, mf))
    if close:
        print("v2 (this dbg's corner): rise %d ack %d fall %d -> measured - v2: %+d / %+d / %+d" % (
            close[0], close[1], close[2], mr - close[0], ma - close[1], mf - close[2]))
