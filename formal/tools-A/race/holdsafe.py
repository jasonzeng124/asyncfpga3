#!/usr/bin/env python3
"""tools-A/race/holdsafe.py MDIR [--top N]  (shard A, 2026-11-29; UNTRUSTED extraction + arithmetic)

A lower bound (kappa_lo) for the HOLD race of every Muller link stage of a decoded route (research's rule H, from the
bits): when a link controller's node C falls (time A), its latches close; the next value, released by the sender only
after it sees C's acknowledge fall, must not reach a latch's data pin before that latch has closed.
  Enable side (upper bound): E = max over the stage's latches of (C -> enable pin routing, max) + the latch LUT's arc
  from the enable pin (max): the latch holds from then on (research's t_en: "the latch closes one arc after the enable
  lands").
  Data side (lower bound): T = the earliest any data pin of those latches can change after A. Every node's earliest
  change is the min over its inputs of (their earliest change + min arc); C changes at A (0); a LATCH source (a storage
  LUT read through its enable from a controller C') can change only once C' rises: E(latch) = E_rise(C') + its enable
  pin's arc (min); E_rise(C') = the largest, over the pins of C' that alone hold it at 0 (checked on its INIT, its own
  output at 0), of the forcing walk from that pin back to C through gates whose pin value forces their output (the
  DACK line's FASTRISE elements, the ack fork's LUTs), summing min arcs. A source the walk cannot tie to A (another
  storage node, a boundary node) counts as changing at A: the bound gets weaker, never wrong. Premises (printed per
  stage): C is 1 and every sender controller C' is 0 just before A (the four-phase cycle: C' fell before C could).
  kappa_lo = (T - E) / (T + E) at each corner (min over c in {0, 1}); also the slack T - E at kappa 0.
NOT covered: the latch's own hold time inside the LUT (taken as the arc), the capture half (rule I / A), decoupled
controllers, latches not named `.lat.` under a `.ctl.` controller (bdc's bd_link)."""
import collections, json, re, sys
M = sys.argv[1]; TOP = int(sys.argv[sys.argv.index("--top") + 1]) if "--top" in sys.argv else 12
EXIT = "--exit" in sys.argv   # research rule H's premise for sources the walk cannot tie to A: they change no earlier than the ack leaves
N = json.load(open(M + "/net.json")); G = N["gates"]; names = N["nodes"]; idx = {n: i for i, n in enumerate(names)}
BB = json.load(open(M + "/bnd.json")); nid = lambda v: idx[v] if isinstance(v, str) else v
env = {nid(v) for v in BB.get("env", [])}
cells = json.load(open(M + "/routed.json"))["modules"]["top"]["cells"]
bel = {v["attributes"].get("NEXTPNR_BEL"): k for k, v in cells.items()}
drv = {g["out"]: gi for gi, g in enumerate(G)}
rd = collections.defaultdict(list)
for gi, g in enumerate(G):
    for p, i in enumerate(g["ins"]): rd[i].append((gi, p))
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
def constval(u):
    s = through(u); gi = drv.get(s)
    if gi is None or G[gi]["kind"] != "const": return None
    return 1 if "VCC" in G[gi]["name"].upper() else 0 if "GND" in G[gi]["name"].upper() else None
def forces(g, q, v, w, fb=None):
    """pin q at value v forces g's output to w, constants at their values; fb = the pins reading g's own output, at w."""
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
def fbpins(g):
    return {i for i, u in enumerate(g["ins"]) if through(u) == g["out"]}
def dpins(g, ep):
    """The pins of latch LUT g (enable pin ep) that its output reads when transparent: the enable at the value under
    which the output does not just repeat its feedback, constants fixed, feedback pins free; excluded: ep, feedback."""
    k = len(g["ins"]); init = int(g["init"]); fb = fbpins(g)
    fix = {i: constval(u) for i, u in enumerate(g["ins"])}
    if ep is None: return [q for q in range(k) if q not in fb and fix[q] is None]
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
# the link stages: controllers (".ctl." storage LUTs) and the latches whose enable pin they drive
def pin_route(u, c, mx):   # (src node, routing delay min or max) from a gate's input node back to its LUT / cell source
    t = 0.0
    for _ in range(400):
        gi = drv.get(u)
        if gi is None or G[gi]["kind"] not in ("pip", "hop"): return u, t
        t += (amax if mx else amin)(G[gi]["arcs"][0], c); u = G[gi]["ins"][0]
    return u, t
ctls = [g["out"] for g in G if g["kind"] in ("lut5", "lut6") and ".ctl." in cellof(g) and g["out"] in storage]
latch_of = collections.defaultdict(list)   # ctl node -> [(latch gate index, enable pin)]
enable_ctl = {}                            # latch node -> its controller node
for gi, g in enumerate(G):
    if g["kind"] not in ("lut5", "lut6") or ".lat." not in cellof(g) or g["out"] not in storage: continue
    for p, u in enumerate(g["ins"]):
        s = through(u)
        gs = drv.get(s)
        if gs is not None and ".ctl." in cellof(G[gs]) and s in storage:
            latch_of[s].append((gi, p)); enable_ctl[g["out"]] = s; break
def e_rise(cp, C, c):
    """Earliest time after A at which controller cp can rise, as a lower bound; None if no hold ties it to C."""
    g = G[drv[cp]]; fb = fbpins(g); best = None
    for q, u in enumerate(g["ins"]):
        if q in fb or constval(u) is not None: continue
        for v in (0, 1):
            if not forces(g, q, v, 0, fb): continue
            r = walk(u, v, C, c, 0)
            if r is not None:
                r += amin(g["arcs"][q], c)
                if best is None or r > best: best = r
    return best
WPREM = set()
def walk(u, v, C, c, depth):
    """u holds value v until at least the returned time after A (C falls at A), along gates whose pin alone forces
    their output; None if no such chain reaches C."""
    if depth > 80: return None
    gi = drv.get(u)
    if gi is None: return None
    if u == C: return 0.0 if v == 1 else None   # C is 1 until A
    g = G[gi]
    if g["kind"] in ("pip", "hop"):
        r = walk(g["ins"][0], v, C, c, depth + 1)
        return None if r is None else r + amin(g["arcs"][0], c)
    if g["kind"] not in ("lut5", "lut6"): return None
    # Storage is NOT crossed: a hold through a C-element needs its value at A, which this walk cannot establish, and
    # taking the largest of several such branches picked a false one (checked against simx 2026-11-29: a sender tied
    # through ucond_br12.uack changed ~290 ps before the bound). A sender reached only through storage is "untied".
    if u in storage: return None
    fb = set()
    best = None
    for q, x in enumerate(g["ins"]):
        if constval(x) is not None or q in fb: continue
        for vv in (0, 1):
            if forces(g, q, vv, v, fb):
                r = walk(x, vv, C, c, depth + 1)
                if r is not None:
                    r += amin(g["arcs"][q], c)
                    if best is None or r > best: best = r
    return best
rows = []
for C in ctls:
    L = latch_of.get(C, [])
    if not L: continue
    res = []
    for c in (0, 1):
        # enable side
        E = 0.0
        for gi, p in L:
            src, t = pin_route(G[gi]["ins"][p], c, True)
            E = max(E, t + amax(G[gi]["arcs"][p], c))
        # data side: earliest change at every data pin of every latch
        memo, held, prem = {}, {}, set(); WPREM.clear()
        texit = 0.0
        if EXIT:
            # the stage's acknowledge leaves at the tail of its uack line: the min path from C to the line's last element
            best = None; seen = {C: 0.0}; frontier = [C]
            while frontier:
                u = frontier.pop()
                for gi, p in rd.get(u, []):
                    g = G[gi]; t = seen[u] + amin(g["arcs"][p], c)
                    if g["kind"] in ("pip", "hop") or ".uack." in cellof(g):
                        if g["out"] not in seen or t < seen[g["out"]]:
                            seen[g["out"]] = t; frontier.append(g["out"])
                            if ".uack." in cellof(g): best = t if best is None else max(best, t)
            texit = best or 0.0
        def ec(u, depth=0):
            if u in memo: return memo[u]
            memo[u] = 0.0   # cycle guard
            if u == C: memo[u] = 0.0; return 0.0
            gi = drv.get(u)
            if gi is None or u in env: memo[u] = texit; prem.add(("exit " if EXIT else "") + "boundary " + names[u][:30]); return texit
            g = G[gi]
            if g["kind"] == "const": memo[u] = float("inf"); return memo[u]
            if u in storage:
                cp = enable_ctl.get(u)
                if cp == C:   # a latch of this same stage: it can change after A only by following its own data
                    lg = g; fbl = fbpins(lg); ep = next((p for p, x in enumerate(lg["ins"]) if through(x) == C), None)
                    best = float("inf")
                    for p in dpins(lg, ep):
                        best = min(best, ec(lg["ins"][p], depth + 1) + amin(lg["arcs"][p], c))
                    memo[u] = best; return best
                if cp is None:
                    memo[u] = texit; prem.add(("exit " if EXIT else "") + "source " + lname(u)[:40]); return texit
                if cp not in held: held[cp] = e_rise(cp, C, c)
                if held[cp] is None:
                    memo[u] = texit; prem.add(("exit " if EXIT else "") + "sender " + lname(cp)[:40] + " not tied to this ack"); return texit
                # the latch changes only after its enable pin sees cp's rise
                lg = g; ep = next((p for p, x in enumerate(lg["ins"]) if through(x) == cp), None)
                src, t = pin_route(lg["ins"][ep], c, False) if ep is not None else (None, 0.0)
                memo[u] = held[cp] + t + (amin(lg["arcs"][ep], c) if ep is not None else 0.0); return memo[u]
            fb = fbpins(g)
            best = float("inf")
            for p, x in enumerate(g["ins"]):
                if p in fb or constval(x) is not None: continue
                best = min(best, ec(x, depth + 1) + amin(g["arcs"][p], c))
            memo[u] = best; return best
        T = float("inf"); tp = None
        for gi, p in L:
            g = G[gi]
            for q in dpins(g, p):
                x = g["ins"][q]
                t = ec(x) + amin(g["arcs"][q], c)   # the change has to cross the data pin's own arc too
                if t < T: T, tp = t, (gi, q)
        prem |= {"hold " + x for x in WPREM}
        if T == float("inf"): res.append((c, E, None, None, prem)); continue
        res.append((c, E, T, (T - E) / (T + E) if T + E > 0 else -1.0, prem))
    ks = [r[3] for r in res if r[3] is not None]
    rows.append((min(ks) if ks else None, lname(C), len(L), res))
bounded = [r for r in rows if r[0] is not None]
rows.sort(key=lambda r: (r[0] if r[0] is not None else 9))
for k, nm, nl, res in rows[:TOP]:
    parts = []
    for c, E, T, kk, prem in res:
        parts.append("corner %d: enable closed by A + %.0f ps, data no earlier than A + %s ps: slack %s, kappa_lo %s" % (
            c, E, "%.0f" % T if T is not None else "never", ("%+.0f" % (T - E)) if T is not None else "-", ("%.3f" % kk) if kk is not None else "-"))
    pm = sorted(res[0][4])[:3]
    print("%-45s %2d latches: %s%s" % (nm[:45], nl, "; ".join(parts), ("; premises: " + ", ".join(pm)) if pm else ""))
mk = min((r[0] for r in bounded), default=None)
print("stages %d (with latches), bounded %d, min kappa_lo %s" % (len(rows), len(bounded), ("%.3f" % mk) if mk is not None else "-"))
