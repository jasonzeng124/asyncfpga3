#!/usr/bin/env python3
"""tools-A/race/capsafe.py MDIR [--top N] [--cross | --joins] [--perbit]  (shard A, 2026-11-29; UNTRUSTED extraction + arithmetic)

A lower bound (kappa_lo) for the CAPTURE race of every Muller link stage fed by another link stage (research's rule I,
from the bits): the stage must close only after the data its upstream stage launched has arrived at its latches.
  Launch A: the upstream controller U rises (its latches open; the data wave starts).
  Close side (lower bound): this stage's node C can fall only after (1) U's rise reaches C (C held at 0 while its
  request pin is 0), (2) C's rise reaches U's acknowledge (U held at 1 while that pin holds), (3) U's fall reaches C (C
  held at 1 while its request pin is 1); then its latches close one enable-pin arc after the enable lands (the first
  bit to close: min). Each step is a forcing walk checked on the INITs (B's ChainHold logic) from the controller's pin
  back to the other controller, through combinational gates only (request / ack lines, joins' LUTs are NOT crossed:
  a C-element's value at A is not known to this walk), summing min arcs. The two controllers' own values are the
  four-phase premise: U = 1 from A, C = 0 until it rises, U stays 1 until C rose, C stays 1 until U fell.
  Data side (upper bound): U's rise -> U's latch enables -> U's latch outputs -> the cone -> this stage's data pins,
  the longest path of max arcs (every other source of the cone stable: premise), plus the data pin's own arc, plus
  (close races, A74) the latch's feedback window and H_RUNT's 20 ps: the new value must go round the latch's loop
  before the enable takes effect. Without it the bound was optimistic (refuted on a RAM capture latch in simx).
  kappa_lo = (Close - Data) / (Close + Data) per corner, min over c in {0, 1}; the slack Close - Data at kappa 0.
NOT covered: stages whose upstream is reached only through a C-element (a join, a fork, a mux's ack): reported
"not tied"; the hold half (holdsafe.py); decoupled controllers.

--cross: the walks cross C-elements (joins AND other link controllers) holding the source's old value: premise "no
token in flight", printed. --joins (2026-11-29): the same, but never through a link controller (its token is not this
pair's), and when the return walks (2) / (3) do not tie, the OPEN bound: the latches close after they opened, so
"close >= A + (1) + the enable arc" -- the matched-delay criterion (the stage opens only after its data has
settled; research's rule A at the latch). For a pipe-internal stage (stage i from stage i-1 of one link) the library
lets the request lead its data by one latch arc (cells/docs/LIBRARY.md), so an OPEN row there is NOT that stage's
design rule and a negative one is not a finding; for an operator's output link it is the operator's matched delay.
--perbit (2026-11-29): each latch's own enable against its own data, the least over the latches. Without it the bound
pairs the earliest-enabled latch with the latest data bit, which may be another latch's: sound, but on a 32-bit stage
whose enable fan-out spans ~1 ns it understates the race (A57's correction)."""
import collections, json, re, sys
M = sys.argv[1]; TOP = int(sys.argv[sys.argv.index("--top") + 1]) if "--top" in sys.argv else 12
N = json.load(open(M + "/net.json")); G = N["gates"]; names = N["nodes"]; idx = {n: i for i, n in enumerate(names)}
BB = json.load(open(M + "/bnd.json")); nid = lambda v: idx[v] if isinstance(v, str) else v
env = {nid(v) for v in BB.get("env", [])}
cells = json.load(open(M + "/routed.json"))["modules"]["top"]["cells"]
bel = {v["attributes"].get("NEXTPNR_BEL"): k for k, v in cells.items()}
drv = {g["out"]: gi for gi, g in enumerate(G)}
def cellof(g):
    m = re.match(r"^(SLICE_X\d+Y\d+)\.([A-D])LUT\.O([56])$", g["name"])
    return bel.get("%s/%s%sLUT" % m.groups(), "") if m else g["name"]
def through(u):
    for _ in range(400):
        gi = drv.get(u)
        if gi is None or G[gi]["kind"] not in ("pip", "hop"): return u
        u = G[gi]["ins"][0]
    return u
lerp = lambda a, b, c: a + (b - a) * c
amin = lambda e, c: lerp(e["fmin"], e["smin"], c)
amax = lambda e, c: lerp(e["fmax"], e["smax"], c)
storage = {g["out"] for g in G if g["kind"] in ("lut5", "lut6") and any(through(u) == g["out"] for u in g["ins"])}
def lname(u):
    gi = drv.get(through(u)); return cellof(G[gi]).replace("bridge_i.udut.", "") if gi is not None else names[u]
RST = nid(BB["boundary"]["rst"]) if "rst" in BB.get("boundary", {}) else None   # premise: reset deasserted (0)
def constval(u):
    s = through(u)
    if s == RST: return 0
    gi = drv.get(s)
    if gi is None or G[gi]["kind"] != "const": return None
    return 1 if "VCC" in G[gi]["name"].upper() else 0 if "GND" in G[gi]["name"].upper() else None
def fbpins(g): return {i for i, u in enumerate(g["ins"]) if through(u) == g["out"]}
def forces(g, q, v, w, fb=None):
    if g["kind"] in ("pip", "hop"): return v == w
    if g["kind"] not in ("lut5", "lut6"): return False
    k = len(g["ins"]); init = int(g["init"]); fb = fb or set()
    fix = {i: constval(u) for i, u in enumerate(g["ins"])}
    for ad in range(1 << k):
        if ((ad >> q) & 1) != v: continue
        if any(fix[i] is not None and ((ad >> i) & 1) != fix[i] for i in range(k)): continue
        if any(((ad >> i) & 1) != w for i in fb): continue
        if ((init >> ad) & 1) != w: return False
    return True
def pin_route(u, c, mx):
    t = 0.0
    for _ in range(400):
        gi = drv.get(u)
        if gi is None or G[gi]["kind"] not in ("pip", "hop"): return u, t
        t += (amax if mx else amin)(G[gi]["arcs"][0], c); u = G[gi]["ins"][0]
    return u, t
JOINS = "--joins" in sys.argv
PERBIT = "--perbit" in sys.argv
CROSS = "--cross" in sys.argv or JOINS
PREM = set(); OPEN = [False]; OPENS = set()
RUNT = 20.0   # H_RUNT(w), simx --w


def fbwin(g, c):
    """the latch's feedback window (FOR-RESEARCH A74): its output, once it has the new value, must go round the loop
    (routing to the feedback pin and that pin's arc, max) before the enable's change takes effect"""
    fb = [f for f, u in enumerate(g["ins"]) if through(u) == g["out"]]
    return max((pin_route(g["ins"][f], c, True)[1] + amax(g["arcs"][f], c) for f in fb), default=0.0)
def walk(u, v, src, vsrc, c, depth=0):
    """u holds v until at least the returned time after src stops holding vsrc; combinational gates only."""
    if depth > 80: return None
    if u == src: return 0.0 if v == vsrc else None
    gi = drv.get(u)
    if gi is None: return None
    g = G[gi]
    if g["kind"] in ("pip", "hop"):
        r = walk(g["ins"][0], v, src, vsrc, c, depth + 1)
        return None if r is None else r + amin(g["arcs"][0], c)
    if g["kind"] not in ("lut5", "lut6"): return None
    fb = set()
    if u in storage:
        # cross a C-element only when the value it must hold is the source's value before its transition: on the
        # path between two neighbouring controllers no token is in flight (premise, printed)
        if not CROSS or v != vsrc: return None
        if JOINS and ".ctl." in cellof(g): return None   # --joins: never a link controller (its token is not this pair's)
        fb = fbpins(g); PREM.add("%s = %d (no token in flight)" % (lname(u)[:40], v))
    best = None
    for q, x in enumerate(g["ins"]):
        if constval(x) is not None or q in fb: continue
        for vv in (0, 1):
            if forces(g, q, vv, v, fb):
                r = walk(x, vv, src, vsrc, c, depth + 1)
                if r is not None:
                    r += amin(g["arcs"][q], c)
                    if best is None or r > best: best = r
    return best
def held(C, w, src, vsrc, c):
    """Controller C (holding w) keeps w at least until the returned time after src stops holding vsrc: the largest,
    over C's pins that alone hold it at w (its own output at w), of the walk back to src."""
    g = G[drv[C]]; fb = fbpins(g); best = None
    for q, u in enumerate(g["ins"]):
        if q in fb or constval(u) is not None: continue
        for v in (0, 1):
            if not forces(g, q, v, w, fb): continue
            r = walk(u, v, src, vsrc, c)
            if r is not None:
                r += amin(g["arcs"][q], c)
                if best is None or r > best: best = r
    return best
ctls = [g["out"] for g in G if g["kind"] in ("lut5", "lut6") and ".ctl." in cellof(g) and g["out"] in storage]
latch_of = collections.defaultdict(list); enable_ctl = {}
for gi, g in enumerate(G):
    if g["kind"] not in ("lut5", "lut6") or ".lat." not in cellof(g) or g["out"] not in storage: continue
    for p, u in enumerate(g["ins"]):
        s = through(u); gs = drv.get(s)
        if gs is not None and ".ctl." in cellof(G[gs]) and s in storage:
            latch_of[s].append((gi, p)); enable_ctl[g["out"]] = s; break
def dpins(g, ep):
    k = len(g["ins"]); init = int(g["init"]); fb = fbpins(g)
    fix = {i: constval(u) for i, u in enumerate(g["ins"])}
    out = []
    for q in range(k):
        if q == ep or q in fb or fix[q] is not None: continue
        dep = False
        for ad in range(1 << k):
            if (ad >> q) & 1: continue
            if any(fix[i] is not None and ((ad >> i) & 1) != fix[i] for i in range(k)): continue
            for ev in (0, 1):
                a0 = (ad & ~(1 << ep)) | (ev << ep)
                if ((init >> a0) & 1) != ((init >> (a0 | (1 << q))) & 1): dep = True; break
            if dep: break
        if dep: out.append(q)
    return out
rows = []
for C in ctls:
    L = latch_of.get(C, [])
    if not L: continue
    # the upstream stages: controllers of the latches in this stage's data cones (one storage crossing: the latch)
    ups = collections.defaultdict(set)   # U -> data pins (gi, q) it feeds
    for gi, p in L:
        g = G[gi]
        for q in dpins(g, p):
            st = [g["ins"][q]]; seen = set()
            while st:
                u = st.pop()
                if u in seen: continue
                seen.add(u); gu = drv.get(u)
                if gu is None or u in env: continue
                if u in storage:
                    U = enable_ctl.get(u)
                    if U is not None and U != C: ups[U].add((gi, q))
                    continue
                st.extend(x for i, x in enumerate(G[gu]["ins"]) if constval(x) is None)
    res = []
    for U, pins in ups.items():
        per = []
        for c in (0, 1):
            r1 = held(C, 0, U, 0, c)      # C stays 0 until U's rise reaches it (U was 0 before A)
            r2 = held(U, 1, C, 0, c)      # U stays 1 until C's rise reaches it
            r3 = held(C, 1, U, 1, c)      # C stays 1 until U's fall reaches it
            if r1 is None or (None in (r2, r3) and not JOINS): per.append(None); continue
            OPEN[0] = None in (r2, r3)
            close = r1 + (0 if OPEN[0] else r2 + r3) + min(pin_route(G[gi]["ins"][p], c, False)[1] + amin(G[gi]["arcs"][p], c) for gi, p in L)
            base = r1 + (0 if OPEN[0] else r2 + r3)
            # data: U rises at A -> its latch enables -> latch outputs -> cone -> pins (max arcs), other sources stable
            memo = {}
            def lp(u, d=0):
                if u in memo: return memo[u]
                memo[u] = None
                gu = drv.get(u)
                if gu is None or u in env: return None
                g = G[gu]
                if u in storage:
                    if enable_ctl.get(u) != U: return None
                    ep = next((p for p, x in enumerate(g["ins"]) if through(x) == U), None)
                    if ep is None: return None
                    memo[u] = pin_route(g["ins"][ep], c, True)[1] + amax(g["arcs"][ep], c); return memo[u]
                best = None
                for p, x in enumerate(g["ins"]):
                    if constval(x) is not None: continue
                    t = lp(x, d + 1)
                    if t is not None:
                        t += amax(g["arcs"][p], c)
                        if best is None or t > best: best = t
                memo[u] = best; return best
            data = None; worst = None
            enb = {gi: pin_route(G[gi]["ins"][p], c, False)[1] + amin(G[gi]["arcs"][p], c) for gi, p in L}
            for gi, q in pins:
                t = lp(G[gi]["ins"][q])
                if t is not None:
                    t += amax(G[gi]["arcs"][q], c)
                    if not OPEN[0]:   # A74: a close race also needs the latch's feedback window (and H_RUNT's w)
                        t += fbwin(G[gi], c) + RUNT
                    if data is None or t > data: data = t
                    if PERBIT and gi in enb:   # this latch's own enable against this latch's own data
                        cl = base + enb[gi]; kk = (cl - t) / (cl + t)
                        if worst is None or kk < worst[2]: worst = (cl, t, kk)
            if data is None: per.append(None); continue
            per.append(worst if PERBIT and worst is not None else (close, data, (close - data) / (close + data)))
            if OPEN[0]: OPENS.add((lname(C), U))
        res.append((U, per))
    if not res: continue
    tied = [(U, per) for U, per in res if all(x is not None for x in per)]
    k = min((min(x[2] for x in per) for U, per in tied), default=None)
    rows.append((k, lname(C), len(L), res, sorted(PREM)[:3])); PREM.clear()
rows.sort(key=lambda r: (r[0] if r[0] is not None else 9))
for k, nm, nl, res, pm in rows[:TOP]:
    parts = []
    for U, per in res:
        if any(x is None for x in per): parts.append("from %s: not tied" % lname(U)[:38]); continue
        parts.append("from %s: %s >= A + %.0f / %.0f ps, data <= A + %.0f / %.0f ps, slack %+.0f / %+.0f, kappa_lo %.3f" % (
            lname(U)[:38], "OPEN (C rises; r2 / r3 not tied)" if (nm, U) in OPENS else "close", per[0][0], per[1][0], per[0][1], per[1][1], per[0][0] - per[0][1], per[1][0] - per[1][1], min(per[0][2], per[1][2])))
    print("%-45s %2d latches: %s%s" % (nm[:45], nl, "; ".join(parts), ("; premises: " + ", ".join(pm)) if pm else ""))
b = [r for r in rows if r[0] is not None]
print("premises: reset deasserted; four-phase order at the two controllers; other cone sources stable")
print("stages %d (fed by a link stage), bounded %d, min kappa_lo %s" % (len(rows), len(b), ("%.3f" % min(r[0] for r in b)) if b else "-"))
