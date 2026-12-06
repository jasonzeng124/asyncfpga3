#!/usr/bin/env python3
"""tools-A/race/ramsafe.py MDIR  (shard A, 2026-11-29; UNTRUSTED extraction + arithmetic; the logic is B's outsafe.py
logic, i.e. Lean SettleAll.settle_all for the data side and ChainHold.chain_hold (v = 0) for the request side)

A lower bound (kappa_lo) for the SETUP race of every RAMB18 port of a decoded memory route (formal's decoder +
C's decode_bram.py / bram_gates.py: net.json gates of kind "ram", one per read DOADO bit, pin 0 = CLKARDCLK, the rest
WEA / ADDRARDADDR / DIADI, with prjxray's widest setup windows in g["ram"]["setup"]): address, write data and write
enable settle at the RAM's pins before ram_clk rises there, by at least the RAM's setup time.
  Request side: from the CLKARDCLK pin walk back through gates where one pin at 0 forces the output to 0 (ChainHold's
  premise, checked on the INIT): bd_mem's LUT1 clock buffer, the DSETUP line (bd_delay, plain or FASTFALL), the port's
  request OR (the other station claims at 0 as PREMISES, listed), back to a storage node J (the station's join).
  R_J(u) = the largest sum of minimum pin delays over such paths (any one is a valid bound); several J: the smallest.
  Data side: the backward cone of the site's non-clock, non-constant pins, stopped at storage LUTs / boundary nodes,
  acyclic; D = the longest path of maximum delays, every root counted as changing at A (J's rise; premise: the
  operand latches hold from the join's rise to the capture).
  Setup: needs (1 + kappa) (D_p + su_p) <= (1 - kappa) R for every changing pin p, su_p = prjxray's widest setup for
  p's role (A / W / D); kappa_lo = (R - max_p (D_p + su_p)) / (R + max_p (D_p + su_p)), min over the corners c in {0, 1}.
NOT covered: the hold half (the payload must not change before su_hold after the edge: bd_mem_ff's FASTFALL lines
make that a question of the station's release, which this does not walk); clock-to-out (DO before ack: C's
ramslack.py measures its consequence slack in simulation); the host port's own writes (C's hostrace.py)."""
import collections, json, re, sys
M = sys.argv[1]
# --ram-y Y (FOR-RESEARCH A73): price the RAM's setup checks at band position Y instead of their widest value. prjxray
# gives each check one (min::max) pair (BRAM_L.sdf, RAMB18 TDP write-first and the RAMBFIFO36E1 base cell): an SDF
# timing-check triple's min and max are its values at the min and max delay corners, so position Y is
# min + Y (max - min), the same reading as an arc's FAST_MIN + p (SLOW_MAX - FAST_MIN). Y = 1 is the widest (the default).
# --detail: also print the clock side's elements (claim OR, DSETUP line, buffer, routing) with their delays.
RAMY = float(sys.argv[sys.argv.index("--ram-y") + 1]) if "--ram-y" in sys.argv else None
DETAIL = "--detail" in sys.argv
SETUP_MINMAX = {"A": (-360, 566), "W": (-197, 532), "D": (-667, 737)}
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
storage = {g["out"] for g in G if g["kind"] in ("lut5", "lut6") and any(through(u) == g["out"] for u in g["ins"])}
lerp = lambda a, b, c: a + (b - a) * c
sys.setrecursionlimit(1000000)
def constval(u):
    s = through(u); gi = drv.get(s)
    if gi is None or G[gi]["kind"] != "const": return None
    return 1 if "VCC" in G[gi]["name"].upper() else 0 if "GND" in G[gi]["name"].upper() else None
def forces0(g, q, others0=False):
    if g["kind"] in ("pip", "hop"): return True
    if g["kind"] not in ("lut5", "lut6"): return False
    k = len(g["ins"]); init = int(g["init"])
    fix = {i: constval(u) for i, u in enumerate(g["ins"])}
    def ok(ad):
        if (ad >> q) & 1: return False
        for i, v in fix.items():
            if v is not None and ((ad >> i) & 1) != v: return False
            if v is None and others0 and i != q and (ad >> i) & 1: return False
        return True
    return all(not ((init >> ad) & 1) for ad in range(1 << k) if ok(ad))
def req_bound(target, c, PREM):
    memo, onst = {}, set()
    def R(u):
        if u in memo: return memo[u]
        if u in storage: return {u: 0.0}
        gi = drv.get(u)
        if gi is None or u in env or u in onst: return {}
        onst.add(u); g = G[gi]; out = {}
        single = [q for q in range(len(g["ins"])) if constval(g["ins"][q]) is None and forces0(g, q)]
        cand = single
        if not single and g["kind"] in ("lut5", "lut6"):
            cand = [q for q in range(len(g["ins"])) if constval(g["ins"][q]) is None and forces0(g, q, True)]
        for q in cand:
            v = g["ins"][q]
            if not single:
                for i, w in enumerate(g["ins"]):
                    if i != q and constval(w) is None:
                        PREM.add((cellof(g).replace("bridge_i.udut.", ""),
                                  cellof(G[drv[through(w)]]).replace("bridge_i.udut.", "") if through(w) in drv else names[through(w)]))
            for J, s in R(v).items():
                t = s + lerp(g["arcs"][q]["fmin"], g["arcs"][q]["smin"], c)
                if t > out.get(J, -1): out[J] = t
        onst.discard(u); memo[u] = out; return out
    return R(target)
# the RAM sites: clock node, payload nodes (non-constant), setup per role letter
sites = collections.OrderedDict()
for g in G:
    if g["kind"] != "ram": continue
    s = g["ram"]["site"]; d = sites.setdefault(s, {"clk": g["ins"][0], "pins": set(), "setup": g["ram"]["setup"], "cell": g["ram"].get("json_cell", s)})
    for p, u in enumerate(g["ins"]):
        if p >= 2 and constval(u) is None: d["pins"].add(u)
if not sites: sys.exit("ramsafe: no RAMB18 in this net")
def lname(u):
    u = through(u)
    return cellof(G[drv[u]]).replace("bridge_i.udut.", "") if u in drv else names[u]
def claims(clk):
    """Walk back from the clock pin along pins that ALONE force 0 (buffer, line elements) to the first LUT none of
    whose pins does: the port's OR of claims. Returns (the OR's non-constant inputs, the min-delay sum from each OR
    input to the clock pin per corner, the chain). A single-claim port (no OR) returns the walk's last node."""
    u = clk; chain = []; acc = [0.0, 0.0]   # from the pin itself: the clock net's routing to the BRAM counts
    parts = []                              # (element, delay at c = 0, delay at c = 1), for --detail
    for _ in range(200):
        gi = drv.get(u)
        if gi is None or u in env: return [u], {u: tuple(acc)}, chain
        g = G[gi]
        if g["kind"] in ("pip", "hop"):
            dd = [lerp(g["arcs"][0]["fmin"], g["arcs"][0]["smin"], c) for c in (0, 1)]
            for c in (0, 1): acc[c] += dd[c]
            if parts and parts[-1][0] == "routing": parts[-1] = ("routing", parts[-1][1] + dd[0], parts[-1][2] + dd[1])
            else: parts.append(("routing", dd[0], dd[1]))
            u = g["ins"][0]; continue
        if u in storage and chain: return [u], {u: tuple(acc)}, chain
        single = [q for q in range(len(g["ins"])) if constval(g["ins"][q]) is None and through(g["ins"][q]) != u and forces0(g, q)]
        if not single:   # the OR of claims: every input's driving LUT output is a launch (routing to the pin added)
            ws = [q for q in range(len(g["ins"])) if constval(g["ins"][q]) is None]
            R = {}; W = []
            for q in ws:
                r = [acc[c] + lerp(g["arcs"][q]["fmin"], g["arcs"][q]["smin"], c) for c in (0, 1)]
                v = g["ins"][q]
                for _ in range(400):
                    gv = drv.get(v)
                    if gv is None or G[gv]["kind"] not in ("pip", "hop"): break
                    for c in (0, 1): r[c] += lerp(G[gv]["arcs"][0]["fmin"], G[gv]["arcs"][0]["smin"], c)
                    v = G[gv]["ins"][0]
                R[v] = tuple(r); W.append(v)
            chain.append(lname(u)); claims.parts = parts + [("OR " + lname(u), None, None)]; return W, R, chain
        # the longest forcing pin (the line's previous element rather than its fast-fall input)
        best = None
        for q in single:
            v = g["ins"][q]; vv = through(v)
            # prefer the pin whose source is another element of the same line (its name shares the chain prefix)
            score = (1 if "chain" in lname(vv) else 0, -q)
            if best is None or score > best[0]: best = (score, q)
        q = best[1]; chain.append(lname(u))
        dd = [lerp(g["arcs"][q]["fmin"], g["arcs"][q]["smin"], c) for c in (0, 1)]
        for c in (0, 1): acc[c] += dd[c]
        parts.append((lname(u), dd[0], dd[1]))
        u = g["ins"][q]
    return [], {}, chain
su = max(max(d["setup"].values()) for d in sites.values())
worst = None
for s, d in sites.items():
    outs = sorted(d["pins"]); cellname = d["cell"].replace("bridge_i.udut.", "")
    ws, Rw, chain = claims(d["clk"])
    if not ws: print("%s (%s): no claim found on the clock's driver chain" % (s, cellname)); continue
    for w in ws:
        # data side, logic-aware: the launch w CHANGES; the other claims (the OR's other inputs) are 0 (the OR's
        # premise: claims are one-hot); every other source of the payload cone is STABLE (premise). A gate's output
        # changes only if, for some value of its stable pins, its function depends on a changing pin; the payload
        # settles D after A, D = the longest max-delay path through changing pins only.
        zero = {through(x) for x in ws if through(x) != through(w)}
        val = {}   # node -> 'X' (changing), 0 / 1 (fixed), 'S' (stable, unknown)
        def V(u):
            if u in val: return val[u]
            val[u] = 'S'   # cycle guard: a loop inside the cone counts as stable until shown changing
            if u == w: val[u] = 'X'; return 'X'
            cv = constval(u)
            if cv is not None: val[u] = cv; return cv
            if through(u) in zero and drv.get(u) is not None and G[drv[u]]["kind"] not in ("pip", "hop"):
                val[u] = 0; return 0
            gi = drv.get(u)
            if gi is None or u in env or (u in storage and u != w): val[u] = 'S'; return 'S'
            g = G[gi]
            if g["kind"] in ("pip", "hop"):
                val[u] = V(g["ins"][0]); return val[u]
            ins = [V(v) for v in g["ins"]]
            if g["kind"] not in ("lut5", "lut6"):
                val[u] = 'X' if 'X' in ins else 'S'; return val[u]
            if 'X' not in ins: val[u] = 'S'; return 'S'
            k = len(ins); init = int(g["init"]); xs = [i for i in range(k) if ins[i] == 'X']; ss = [i for i in range(k) if ins[i] == 'S']
            fixed = sum((1 << i) for i in range(k) if ins[i] == 1)
            dep = False
            for sa in range(1 << len(ss)):
                base = fixed | sum((1 << ss[j]) for j in range(len(ss)) if (sa >> j) & 1)
                outs = set()
                for xa in range(1 << len(xs)):
                    ad = base | sum((1 << xs[j]) for j in range(len(xs)) if (xa >> j) & 1)
                    outs.add((init >> ad) & 1)
                if len(outs) > 1: dep = True; break
            val[u] = 'X' if dep else 'S'; return val[u]
        memo = {}
        def L(u, c):
            key = (u, c)
            if key in memo: return memo[key]
            if u == w: return 0.0
            if V(u) != 'X': memo[key] = None; return None
            g = G[drv[u]]; best = None
            for p, v in enumerate(g["ins"]):
                if V(v) != 'X': continue
                x = L(v, c)
                if x is not None:
                    x += lerp(g["arcs"][p]["fmax"], g["arcs"][p]["smax"], c)
                    if best is None or x > best: best = x
            memo[key] = best; return best
        ks = []; txt = []
        for c in (0, 1):
            Ds = [L(u, c) for u in outs]; Ds = [x for x in Ds if x is not None]
            R = Rw[w][c]
            if not Ds:
                if "uarb.ustate" in lname(w):   # A82: a bd_arbiter's R0; the payload mux selects on its grants, which rise
                    # beside R0 from the same wires -- the race is real and NOT bounded here (lean_ramarb.py bounds it)
                    txt.append("corner %d: bd_arbiter claim: the payload mux selects on the grants, not on R0; that race is NOT "
                               "bounded here (formal A82: tools-A/race/lean_ramarb.py): clock >= A + %.0f ps" % (c, R)); continue
                txt.append("corner %d: no payload pin changes with the claim (the select race is empty): clock >= A + %.0f ps" % (c, R)); continue
            # each changing pin against its own setup window (prjxray's widest per role: A / W / D)
            def role(u):
                n = names[u]
                return "A" if "ADDR" in n else "W" if "WE" in n else "D"
            sut = (lambda r: d["setup"][r]) if RAMY is None else (lambda r: SETUP_MINMAX[r][0] + RAMY * (SETUP_MINMAX[r][1] - SETUP_MINMAX[r][0]))
            per = [(L(u, c) + sut(role(u)), u) for u in outs if L(u, c) is not None]
            Dsu, uw = max(per); su_w = sut(role(uw)); D = Dsu - su_w
            k = (R - Dsu) / (R + Dsu); ks.append(k)
            txt.append("corner %d: clock >= A + %.0f ps, payload <= A + %.0f ps (%s), setup %.0f ps: slack %+.0f ps at kappa 0, kappa_lo %.3f" % (c, R, D, names[uw].split('_')[-1], su_w, R - Dsu, k))
        nx = sum(1 for u in outs if V(u) == 'X')
        print("%s (%s), launch %s (%d of %d payload pins change with it): %s" % (s, cellname, lname(w), nx, len(outs), "; ".join(txt)))
        if DETAIL:
            pr = getattr(claims, "parts", [])
            print("    clock side, pin back to the claim OR: " + " | ".join(
                "%s %s" % (nm, "" if a is None else "%.0f/%.0f" % (a, b)) for nm, a, b in pr)
                  + " | OR input from %s %.0f/%.0f (ps at c = 0 / 1, min delays)" % (lname(w), Rw[w][0] - sum(a for _, a, _ in pr if a is not None), Rw[w][1] - sum(b for _, _, b in pr if b is not None)))
        if ks:
            m = min(ks)
            if worst is None or m < worst[0]: worst = (m, s, lname(w))
print("premises: the other claims on the port OR are 0 (one-hot claims); every other payload source (operand latches, the host port's payload) is stable from before the claim rises until the capture"
      " -- NOT true of a bd_arbiter's grants, which rise with its R0 (formal A82); lean_ramarb.py bounds arbitrated ports")
if worst is None: print("rams %d, no select race bounded" % len(sites))
else: print("rams %d, min kappa_lo %.3f (%s, launch %s)" % (len(sites), worst[0], worst[1], worst[2]))
