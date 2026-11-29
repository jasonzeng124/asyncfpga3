#!/usr/bin/env python3
"""tools-A/race/lean_ramrace.py MDIR (SITE LAUNCH | --all RAMSAFE.txt) --out FILE --ns NAME [--kappa KN/KD] [--slices N]
(shard A, 2026-11-29; UNTRUSTED extraction: Lean checks everything it emits)

Emits a Lean instance of Formal.Band.RamSetup.ram_setup for ONE RAMB18 port's setup race on a decoded route (formal's
decoder + C's decode_bram.py; for the board's measured band, the net rewritten by tools-A/band/pin_band.py), at
p5 = (g 1, kappa 1/20), every corner:
  - clock side: the walk ramsafe.py's claims() does, from the RAM's CLKARDCLK pin back through gates whose chain pin
    alone (constant pins fixed) forces 0, to the port's OR of claims; LAUNCH selects the claim (substring of its
    cell name, e.g. uload1.upr); the OR's other claims become the premise "held at 0";
  - data side: every ADDR / WE / DI pin whose driving LUT reads the claim: the pip chain to the pin, the LUT, and the
    one pin of it (the port's address bit) that, with the claim at 1, the other claims at 0 and the constants, forces
    the LUT's output to that bit's value; the shape must be exactly that (one LUT), otherwise the pin is refused and
    reported.
Each gate's pins read their sources through their copy chains (SpecChain.collapse); windows are offsets from t0.
The emitted file holds the gate records (from net.json), the table, `instOK I = true` by `decide +kernel`, and the
theorem. It prints the margin: bClk + 1 - su - (address pin's ao), per pin.
"""
import argparse, json, re, sys
class Refused(Exception): pass
ap = argparse.ArgumentParser()
ap.add_argument("mdir"); ap.add_argument("sites", nargs="+", help="RAMB18 sites whose port has a bd_arbiter claim")
ap.add_argument("--cases", default="", help="comma list of a0,a1,b0,b1,host (default: all); or plain (with --launch)")
ap.add_argument("--launch", default=None, help="case plain: a port with no bd_arbiter; the claim at the OR whose cell name "
                "contains this (as lean_ramrace.py), the other claims held at 0. Payload pins the claim forces to a constant "
                "(a store's write enable, a constant data bit) become constant pins")
ap.add_argument("--report-only", action="store_true")
ap.add_argument("--dump-params", default=None, help="JSON of every race's premise windows (claim node, pc, KA, holds, "
                "aoZ / aoO / Eclk / EclkC, clock node, aClkG): for checking the premises on a simulated run")
ap.add_argument("--dump-classes", default=None, help="simx --classes JSON for the first race and its binding pin: the "
                "data side's arcs S (slow), the clock side's F (fast); for an untrusted worst-mix simulation")
ap.add_argument("--out", default=None); ap.add_argument("--ns", default=None)
ap.add_argument("--su", type=int, default=None)
ap.add_argument("--ram-y", type=float, default=None, help="A77: the RAM's setup checks at band position Y: min + Y (max - min) "
                "of prjxray's (min::max) pair per role (ADDR -360::566, WE -197::532, DI -667::737 ps), floored at 0 "
                "(a negative check only weakens the requirement, so 0 proves more than needed)")
ap.add_argument("--desc", default="")
ap.add_argument("--kappa", default="1/20", help="within-die scatter kn/kd")
ap.add_argument("--slices", type=int, default=1, help="cut the corner range [0, 1] into this many slices")
A = ap.parse_args()
N = json.load(open(A.mdir + "/net.json")); G = N["gates"]; names = N["nodes"]
drv = {g["out"]: gi for gi, g in enumerate(G)}
cells = json.load(open(A.mdir + "/routed.json"))["modules"]["top"]["cells"]
bel = {v["attributes"].get("NEXTPNR_BEL"): k for k, v in cells.items()}

def cellof(g):
    m = re.match(r"^(SLICE_X\d+Y\d+)\.([A-D])LUT\.O([56])$", g["name"])
    return bel.get("%s/%s%sLUT" % m.groups(), "") if m else g["name"]

def chain(u):
    """The copy chain from node u back to its first non-copy source: (src, [gate indices, head drives u])."""
    cs = []
    for _ in range(400):
        gi = drv.get(u)
        if gi is None or G[gi]["kind"] not in ("pip", "hop"): return u, cs
        g = G[gi]
        assert len(g["ins"]) == 1 and int(g["init"]) == 2, g["name"]
        cs.append(gi); u = g["ins"][0]
    raise SystemExit("chain too long")

def through(u): return chain(u)[0]

def constval(u):
    s = through(u); gi = drv.get(s)
    if gi is None or G[gi]["kind"] != "const": return None
    return int(G[gi]["init"]) & 1

def lname(u):
    u = through(u)
    return cellof(G[drv[u]]).replace("bridge_i.udut.", "") if u in drv else names[u]

storage = {g["out"] for g in G if g["kind"] in ("lut5", "lut6") and any(through(u) == g["out"] for u in g["ins"])}

def upd(d, k, v):
    e = dict(d); e[k] = v; return e

def forces(g, asg, q):
    """ForcesP: every address agreeing with asg (pin -> bit) has INIT bit q."""
    k = len(g["ins"]); init = int(g["init"])
    for a in range(1 << k):
        if all(((a >> p) & 1) == b for p, b in asg.items()) and ((init >> a) & 1) != q: return False
    return True

KN, KD = (int(v) for v in A.kappa.split("/")); NS = A.slices
assert 0 < KD and KN <= KD and NS > 0
def lo_k(k, e): return ((KD - KN) * (NS * e["fmin"] + k * (e["smin"] - e["fmin"]))) // (KD * NS)
def hi_k(k, e): return ((KD + KN) * (NS * e["fmax"] + (k + 1) * (e["smax"] - e["fmax"])) + KD * NS - 1) // (KD * NS)

def pin_arcs(gi, pcs, j):
    return [G[gi]["arcs"][j]] + [G[c]["arcs"][0] for c in pcs[j][1]]

def Lp(k, gi, pcs, j): return sum(lo_k(k, e) for e in pin_arcs(gi, pcs, j))
def Up(k, gi, pcs, j): return sum(hi_k(k, e) for e in pin_arcs(gi, pcs, j))

def stN(gi): return max([e["smax"] for e in G[gi]["arcs"]] + [0])
def chainN(cs): return sum(stN(c) + G[c]["arcs"][0]["smax"] for c in cs)
def cStartN(gi, pcs):
    return stN(gi) + sum(chainN(pcs[i][1]) + G[gi]["arcs"][i]["smax"] for i in range(len(G[gi]["ins"])))

def pcs_of(gi): return [chain(u) for u in G[gi]["ins"]]

def port(site, case, side):
    """One race of an arbitrated port (bd_arbiter in front of a bd_mem port, the payload mux selected by the grants).
    case 'a': the requestor granted at q = side raises its request while q already favours it (q held at side);
    case 'b': q flips to side while that requestor is up (it held at 1 from its fastest arc into q's LUT before the
              flip, the other one held at 0 over the clock side's window); the claim is q, falling when side = 0;
    case 'host': the port's other claim (the host's), with R0 and both grants held at 0."""
    rep = []
    def out(*a): rep.append(" ".join(str(x) for x in a))
    ram = [g for g in G if g["kind"] == "ram" and g["ram"]["site"] == site]
    if not ram: raise Refused("no RAMB18 gate at " + site)
    r0 = ram[0]; clk = r0["ins"][0]; setup = r0["ram"]["setup"]
    pins = sorted({u for g in ram for p, u in enumerate(g["ins"]) if p >= 2 and constval(u) is None})

    # ---- clock side: the walk to the OR of claims (as lean_ramrace.py) ---------------------------------------------
    BIG = 10 ** 9
    consts = {}
    gi = drv[clk]; assert G[gi]["kind"] in ("pip", "hop")
    pcs = [chain(G[gi]["ins"][0])]
    walk = [(gi, pcs, [0])]
    u = pcs[0][0]
    for _ in range(100):
        gi = drv.get(u)
        if gi is None or G[gi]["kind"] not in ("lut5", "lut6"): raise Refused("clock walk reached %s (%s)" % (names[u], G[gi]["kind"] if gi is not None else "-"))
        g = G[gi]; pcs = pcs_of(gi); k = len(g["ins"])
        cp = {j: constval(g["ins"][j]) for j in range(k) if constval(g["ins"][j]) is not None}
        for j in cp: consts[pcs[j][0]] = drv[pcs[j][0]]
        if u in storage and len(walk) > 1:
            raise Refused("clock walk reached storage node %s before an OR of claims" % lname(u))
        single = [q for q in range(k) if q not in cp and pcs[q][0] != u and forces(g, upd(cp, q, 0), 0)]
        if single:
            best = None
            for q in single:
                score = (1 if "chain" in lname(pcs[q][0]) else 0, -q)
                if best is None or score > best[0]: best = (score, q)
            q = best[1]
            walk.append((gi, pcs, [q] + sorted(cp)))
            u = pcs[q][0]; continue
        ws = [q for q in range(k) if q not in cp]
        asg = dict(cp); asg.update({q: 0 for q in ws})
        if not forces(g, asg, 0): raise Refused("OR %s: all claims at 0 do not force 0" % g["name"])
        if case == "plain":
            hits = [q for q in ws if A.launch == lname(pcs[q][0])] or [q for q in ws if A.launch in lname(pcs[q][0])]
            if len(hits) != 1: raise Refused("OR %s: launch %r matches %d of its claims %s" % (g["name"], A.launch, len(hits), [lname(pcs[q][0]) for q in ws]))
            R0 = pcs[hits[0]][0]; others = [pcs[q][0] for q in ws if q != hits[0]]
            walk.append((gi, pcs, ws + sorted(cp)))
            break
        arbq = [q for q in ws if "uarb.ustate" in lname(pcs[q][0])]
        if len(arbq) != 1: raise Refused("OR %s: %d arbiter claims among %s" % (g["name"], len(arbq), [lname(pcs[q][0]) for q in ws]))
        R0 = pcs[arbq[0]][0]
        others = [pcs[q][0] for q in ws if q != arbq[0]]
        walk.append((gi, pcs, ws + sorted(cp)))
        break
    else:
        raise Refused("clock walk too long")

    if case == "plain":
        zeros, zerosC, hones = list(others), [], []
        pc = 0; aoO = 0; claimnode = R0
        what = "plain port: the claim %s rises with the port's other claims %s held at 0" % (lname(claimnode), [lname(z) for z in others])
    else:
        # ---- the arbiter: R0 = r_1 . q + r_0 . ~q (bd_arbiter's ustate O5), q its O6, the grants its ugrant LUT ------------
        gR = drv[R0]; gRg = G[gR]; pR = pcs_of(gR); kR = len(gRg["ins"]); srcR = [p[0] for p in pR]
        cpR = {j: constval(gRg["ins"][j]) for j in range(kR) if constval(gRg["ins"][j]) is not None}
        qj = [j for j in range(kR) if j not in cpR and lname(srcR[j]).endswith("uarb.ustate$LUT6")]
        if len(qj) != 1: raise Refused("R0 %s: %d inputs are the arbiter's q" % (lname(R0), len(qj)))
        qj = qj[0]; qn = srcR[qj]
        def decides(j, v):
            b = upd(dict(cpR), qj, v)
            return forces(gRg, upd(b, j, 0), 0) and forces(gRg, upd(b, j, 1), 1)
        reqj = {}
        for v in (0, 1):
            c = [j for j in range(kR) if j not in cpR and j != qj and decides(j, v)]
            if len(c) != 1: raise Refused("R0 %s: with q = %d, %d inputs decide it" % (lname(R0), v, len(c)))
            reqj[v] = c[0]
        pref = lname(R0).split("uarb.ustate")[0] + "uarb.ugrant"
        grants = sorted(G[gi2]["out"] for gi2, g2 in enumerate(G) if g2["kind"] in ("lut5", "lut6") and cellof(g2).replace("bridge_i.udut.", "").startswith(pref))
        zeros, zerosC, hones = list(others), [], []
        pc = 0; aoO = 0
        if case == "a":
            claimnode = srcR[reqj[side]]
            if side == 1: hones.append(qn)
            else: zeros.append(qn)
            psR = [reqj[side], qj] + sorted(cpR)
            if not forces(gRg, upd(upd(dict(cpR), reqj[side], 0), qj, side), 0): raise Refused("R0 not forced 0 (case a)")
            walk.append((gR, pR, psR))
            for j in cpR: consts[srcR[j]] = drv[srcR[j]]
            what = "requestor %s rises with q held at %d" % (lname(claimnode), side)
        elif case == "b":
            claimnode = qn; pc = 1 - side
            hones.append(srcR[reqj[side]]); zerosC.append(srcR[reqj[1 - side]])
            psR = [qj, reqj[1 - side]] + sorted(cpR)
            if not forces(gRg, upd(upd(dict(cpR), qj, 1 - side), reqj[1 - side], 0), 0): raise Refused("R0 not forced 0 (case b)")
            walk.append((gR, pR, psR))
            for j in cpR: consts[srcR[j]] = drv[srcR[j]]
            what = "q %s to %d with %s up (held from before the turn, by causality through q's own LUT) and %s down (over the clock side's window)" % (
                "rises" if side else "falls", side, lname(srcR[reqj[side]]), lname(srcR[reqj[1 - side]]))
        elif case == "host":
            if len(others) != 1: raise Refused("host case: %d other claims" % len(others))
            claimnode = others[0]; zeros = [R0] + grants
            what = "the host's claim %s rises with R0 and the grants %s held at 0" % (lname(claimnode), [lname(z) for z in grants])
        else:
            raise Refused("unknown case " + case)
    after = 1 - pc
    walk.reverse()   # the first gate after the roots first
    holdsC = set(zeros) | set(zerosC) | set(hones)

    # ---- data side: payload pins whose LUT reads the claim, or a LUT that reads it (the grants) ------------------------
    dtabs = []; ctabs = []; refused = []; notsw = []
    fmemo = {}
    role = lambda n: "A" if "ADDR" in n else "W" if "WE" in n else "D"
    def forced(s, depth):
        if s == claimnode: return (after, [])
        if s in zeros: return (0, [])
        if s in hones: return (1, [])
        gi = drv.get(s)
        if gi is not None and G[gi]["kind"] == "const": consts[s] = gi; return (int(G[gi]["init"]) & 1, [])
        if gi is None or G[gi]["kind"] not in ("lut5", "lut6") or depth == 0 or s in storage: return None
        if (s, depth) in fmemo: return fmemo[(s, depth)]
        fmemo[(s, depth)] = None
        g = G[gi]; pcs = pcs_of(gi); asg = {}; rows = []
        for j in range(len(g["ins"])):
            r = forced(pcs[j][0], depth - 1)
            if r is not None: asg[j] = r[0]; rows += [x for x in r[1] if x not in rows]
        res = None
        for v in (0, 1):
            if asg and forces(g, asg, v): res = (v, rows + [(gi, pcs, sorted(asg), v)]); break
        fmemo[(s, depth)] = res
        return res
    bmemo = {}
    def forced_before(s, depth):
        """Node s's value before the launch (the claim at pc, the zeros and clock-window zeros at 0, the holds at 1 when
        they hold from t0), or None. Untrusted bookkeeping: it only decides which constant pins count as switched."""
        if s == claimnode: return pc
        if s in zeros or s in zerosC: return 0
        if s in hones: return 1 if aoO == 0 else None
        gi = drv.get(s)
        if gi is not None and G[gi]["kind"] == "const": return int(G[gi]["init"]) & 1
        if gi is None or G[gi]["kind"] not in ("lut5", "lut6") or depth == 0 or s in storage: return None
        if (s, depth) in bmemo: return bmemo[(s, depth)]
        bmemo[(s, depth)] = None
        g = G[gi]; pcs = pcs_of(gi); asg = {}
        for j in range(len(g["ins"])):
            r = forced_before(pcs[j][0], depth - 1)
            if r is not None: asg[j] = r
        res = 1 if forces(g, asg, 1) else 0 if forces(g, asg, 0) else None
        bmemo[(s, depth)] = res
        return res
    def before_val(lut, pcs, srcs):
        g = G[lut]; asg = {}
        for j in range(len(g["ins"])):
            r = forced_before(srcs[j], 3)
            if r is not None: asg[j] = r
        return 1 if forces(g, asg, 1) else 0 if forces(g, asg, 0) else None
    derived = {claimnode} | {G[gi2]["out"] for gi2, g2 in enumerate(G) if g2["kind"] in ("lut5", "lut6") and claimnode in [chain(v)[0] for v in g2["ins"]]}
    for pn in pins:
        gi = drv.get(pn)
        if gi is None or G[gi]["kind"] not in ("pip", "hop"): refused.append((names[pn], "not driven by routing")); continue
        fpcs = [chain(G[gi]["ins"][0])]
        lut = drv.get(fpcs[0][0])
        if lut is None or G[lut]["kind"] not in ("lut5", "lut6"): refused.append((names[pn], "routing does not start at a LUT")); continue
        g = G[lut]; pcs = pcs_of(lut); k = len(g["ins"])
        srcs = [p[0] for p in pcs]
        if not (set(srcs) & derived): continue   # not switched by this claim
        cp = {j: constval(g["ins"][j]) for j in range(k) if constval(g["ins"][j]) is not None}
        base = dict(cp); sub = []
        for j in range(k):
            if srcs[j] == claimnode: base[j] = after
            elif srcs[j] in zeros: base[j] = 0
            elif srcs[j] in hones: base[j] = 1
        # every other input forced by the claim's after-value and the holds (the grants) becomes a derived row
        for j in range(k):
            if j in base: continue
            r = forced(srcs[j], 3)
            if r is not None: base[j] = r[0]; sub += [x for x in r[1] if x not in sub]
        for j in cp: consts[pcs[j][0]] = drv[pcs[j][0]]
        cval = 1 if forces(g, base, 1) else 0 if forces(g, base, 0) else None
        if cval is not None:
            # a pin forced to a constant is this access's race if it is a write enable, or if its value before the launch
            # is known and different (a store's constant data bit, forced 0 -> 1 by the claim); otherwise it does not switch
            bval = before_val(lut, pcs, srcs)
            if role(names[pn]) == "W" or (bval is not None and bval != cval):
                ctabs.append({"pin": pn, "fgi": gi, "fpcs": fpcs, "lut": lut, "pcs": pcs, "ps": sorted(base), "cval": cval, "sub": sub})
            else:
                notsw.append("%s=%d" % (names[pn].split("_")[-1], cval))
            continue
        found = None
        for d in range(k):
            if d in base: continue
            if forces(g, upd(base, d, 0), 0) and forces(g, upd(base, d, 1), 1): found = d; break
        if found is None:
            refused.append((names[pn], "no single pin decides the LUT with the claim's after-value and the holds")); continue
        dtabs.append({"pin": pn, "fgi": gi, "fpcs": fpcs, "lut": lut, "pcs": pcs, "ps": sorted(base) + [found],
                      "dsrc": srcs[found], "dpin": found, "sub": sub})
    if not dtabs and not ctabs and not refused: raise Refused("empty race: the claim switches no payload pin (%d pins): nothing to prove" % len(pins))
    if not dtabs and not ctabs: raise Refused("REFUSED: every switched payload pin has another shape: %s" % refused[:3])

    # ---- windows ------------------------------------------------------------------------------------------------
    cnodes = set(consts)
    aoZ = 0
    def clock_windows(k, KA):
        ao = {claimnode: 0}; bo = {claimnode: KA}
        for z in zeros + zerosC: ao[z] = aoZ; bo[z] = None
        for o in hones: ao[o] = aoO; bo[o] = None
        for c in cnodes: ao[c] = 0; bo[c] = BIG
        rows = []
        for gi, pcs, ps in walk:
            for j in ps:
                if pcs[j][0] not in ao: raise Refused("clock row %s reads %s, not a root or row" % (G[gi]["name"], lname(pcs[j][0])))
            a = max(ao[pcs[j][0]] + Up(k, gi, pcs, j) for j in ps)
            b = min((bo[pcs[j][0]] + Lp(k, gi, pcs, j)) for j in ps if bo[pcs[j][0]] is not None)
            ao[G[gi]["out"]] = a; bo[G[gi]["out"]] = b
            rows.append((gi, pcs, ps, a, b))
        zend = 0; zendC = 0
        for gi, pcs, ps, a, b in rows:
            for j in ps:
                if pcs[j][0] in zerosC: zendC = max(zendC, b - Lp(k, gi, pcs, j))
                elif pcs[j][0] in holdsC: zend = max(zend, b - Lp(k, gi, pcs, j))
        return rows, zend, zendC
    aCk, sLk = [], []
    for k in range(NS):
        rr, _, _ = clock_windows(k, 0)
        aCk.append(rr[-1][3]); sLk.append(rr[-1][4])
    KA = max(0, max(aCk) - min(sLk))
    if case == "b":
        # The requestor is held from before q's turn: q (bd_arbiter's ustate O6) can only turn to it through its own
        # LUT's reset / set condition, which reads the request; so the request was 1 at least that pin's fastest arc
        # (copy chain included) before the turn, and it stays up until its access completes (four-phase).
        gq = drv[qn]; pq = pcs_of(gq); rX = srcR[reqj[side]]
        jr = [j for j in range(len(G[gq]["ins"])) if pq[j][0] == rX]
        if len(jr) != 1: raise Refused("q's LUT reads the requestor %s on %d pins" % (lname(rX), len(jr)))
        aoO = max(0, KA + 1 - min(Lp(k, gq, pq, jr[0]) for k in range(NS)))
    slC = []; Eclk = 0; EclkC = 0
    for k in range(NS):
        rows, zend, zendC = clock_windows(k, KA)
        slC.append(rows); Eclk = max(Eclk, zend); EclkC = max(EclkC, zendC)
    aClkG = max(r[-1][3] for r in slC)
    role = lambda n: "A" if "ADDR" in n else "W" if "WE" in n else "D"
    def data_ao(d, k, aoD):
        aoN = {claimnode: KA + 1}
        for z in zeros: aoN[z] = aoZ
        for o in hones: aoN[o] = aoO
        for c in cnodes: aoN[c] = 0
        if aoD is not None: aoN[d["dsrc"]] = aoD
        subao = []
        for (gi, pcs, ps, v) in d["sub"]:
            a = max(aoN[pcs[j][0]] + Up(k, gi, pcs, j) for j in ps)
            aoN[G[gi]["out"]] = a; subao.append(a)
        lut, pcs = d["lut"], d["pcs"]
        a = max(aoN[pcs[j][0]] + Up(k, lut, pcs, j) for j in d["ps"] if j != d["dpin"] or aoD is not None)
        return a, subao
    for d in dtabs:
        d["aoD"] = min(max(0, data_ao(d, k, None)[0] - Up(k, d["lut"], d["pcs"], d["dpin"])) for k in range(NS))
        d["ao_lut"] = []; d["ao_pin"] = []; d["ao_sub"] = []
        for k in range(NS):
            a, subao = data_ao(d, k, d["aoD"])
            d["ao_lut"].append(a); d["ao_sub"].append(subao); d["ao_pin"].append(a + Up(k, d["fgi"], d["fpcs"], 0))
        sraw = setup[role(names[d["pin"]])]
        if A.ram_y is not None:
            lo_, hi_ = {"A": (-360, 566), "W": (-197, 532), "D": (-667, 737)}[role(names[d["pin"]])]
            sraw = max(0, -(-(lo_ * 1000 + round(A.ram_y * 1000) * (hi_ - lo_)) // 1000))
        d["su"] = A.su if A.su is not None else -(-(KD + KN) * sraw // KD)
    for d in ctabs:
        d["ao_lut"] = []; d["ao_pin"] = []; d["ao_sub"] = []
        for k in range(NS):
            aoN = {claimnode: KA + 1}
            for z in zeros: aoN[z] = aoZ
            for o in hones: aoN[o] = aoO
            for c in cnodes: aoN[c] = 0
            subao = []
            for (gi, pcs, ps, v) in d["sub"]:
                a = max(aoN[pcs[j][0]] + Up(k, gi, pcs, j) for j in ps)
                aoN[G[gi]["out"]] = a; subao.append(a)
            a = max(aoN[d["pcs"][j][0]] + Up(k, d["lut"], d["pcs"], j) for j in d["ps"])
            d["ao_lut"].append(a); d["ao_sub"].append(subao); d["ao_pin"].append(a + Up(k, d["fgi"], d["fpcs"], 0))
        rl = role(names[d["pin"]]); sraw = setup[rl]
        if A.ram_y is not None:
            lo_, hi_ = {"A": (-360, 566), "W": (-197, 532), "D": (-667, 737)}[rl]
            sraw = max(0, -(-(lo_ * 1000 + round(A.ram_y * 1000) * (hi_ - lo_)) // 1000))
        d["su"] = A.su if A.su is not None else -(-(KD + KN) * sraw // KD)
    Smax = max([2 * cStartN(d["lut"], d["pcs"]) for d in ctabs] + [2 * cStartN(d["fgi"], d["fpcs"]) for d in ctabs] +
               [2 * cStartN(gi, pcs) for d in ctabs for (gi, pcs, ps, v) in d["sub"]] +
               [2 * cStartN(gi, pcs) for gi, pcs, ps in walk] +
               [2 * cStartN(d["lut"], d["pcs"]) for d in dtabs] + [2 * cStartN(d["fgi"], d["fpcs"]) for d in dtabs] +
               [2 * cStartN(gi, pcs) for d in dtabs for (gi, pcs, ps, v) in d["sub"]] + [0])
    margin = {(k, i): slC[k][-1][4] + 1 - d["su"] - d["ao_pin"][k] for k in range(NS) for i, d in enumerate(dtabs)}
    marginK = {(k, i): slC[k][-1][4] + 1 - d["su"] - d["ao_pin"][k] for k in range(NS) for i, d in enumerate(ctabs)}

    # ---- report --------------------------------------------------------------------------------------------------
    out("site %s, case %s%s: %s" % (site, case, "" if side is None else " side %d" % side, what))
    out("  claim %s (node %d), %s; zeros %s; clock-window zeros %s; held at 1 %s" % (lname(claimnode), claimnode, "falls" if pc else "rises",
        [lname(z) for z in zeros], [lname(z) for z in zerosC], [lname(z) for z in hones]))
    out("  kappa %d/%d, %d slice(s); clock side %d gates: %s" % (KN, KD, NS, len(walk), " -> ".join(G[w[0]]["name"].split()[-1][:28] for w in walk)))
    out("  KA %d, aClkG %d, Eclk %d, EclkC %d, aoZ %d, aoO %d, Smax %d, su %s" % (KA, aClkG, Eclk, EclkC, aoZ, aoO, Smax, sorted({d["su"] for d in dtabs})))
    worst = min(list(margin.values()) + list(marginK.values()))
    for i, d in enumerate(ctabs):
        mk = min(range(NS), key=lambda k: marginK[(k, i)])
        out("  %-40s LUT %s forced to %d (%d derived rows); worst slice %d: settled at launch + %d, clock low until launch + %d, margin %+d ps" % (
            names[d["pin"]], G[d["lut"]]["name"], d["cval"], len(d["sub"]), mk, d["ao_pin"][mk] - KA - 1, slC[mk][-1][4] - KA, marginK[(mk, i)]))
    for i, d in enumerate(dtabs):
        mk = min(range(NS), key=lambda k: margin[(k, i)])
        out("  %-40s LUT %s pin %d <- %s (%d derived rows): source from %+d ps of the launch; worst slice %d: settled at launch + %d, clock low until launch + %d, margin %+d ps" % (
            names[d["pin"]], G[d["lut"]]["name"], d["dpin"], lname(d["dsrc"]), len(d["sub"]), d["aoD"] - KA - 1, mk, d["ao_pin"][mk] - KA - 1, slC[mk][-1][4] - KA, margin[(mk, i)]))
    for n, why in refused: out("  REFUSED %s: %s" % (n, why))
    if notsw: out("  forced to a constant, not this access's race: %s" % " ".join(notsw))
    out("min margin %+d ps" % worst)
    return locals()

# ---- emit ----------------------------------------------------------------------------------------------------
used = set()
def gref(gi): used.add(gi); return "g%d" % gi
def pcs_lean(pcs): return "[" + ", ".join("⟨%d, [%s]⟩" % (s, ", ".join(gref(c) for c in cs)) for s, cs in pcs) + "]"
pcs_defs = {}   # one def per distinct pin-chain list, shared by every slice and port of the file
def pcs_ref(pcs):
    t = pcs_lean(pcs)
    if t == "[]": return "[]"
    if t not in pcs_defs: pcs_defs[t] = "pc%d" % len(pcs_defs)
    return pcs_defs[t]
def row_lean(gi, pcs, ps, a, b, rk):
    return "{ gate := %s, pcs := %s, ps := %s, ao := %d, bo := %d, rk := %d }" % (gref(gi), pcs_ref(pcs), list(ps), a, b, rk)

def gate_lean(gi):
    g = G[gi]
    arcs = ", ".join("⟨%d, %d, %d, %d⟩" % (e["fmin"], e["fmax"], e["smin"], e["smax"]) for e in g["arcs"])
    return "def g%d : Gate := { name := %s, k := %d, init := %d, ins := %s, arcs := [%s], out := %d }" % (
        gi, json.dumps(g["name"]), len(g["ins"]), int(g["init"]), list(g["ins"]), arcs, g["out"])

def emit_port(P, sfx):
    """Lean text for one race: the table I<sfx>, hI<sfx>, setup<sfx> (RamArb.arb_setup) with its docstring."""
    consts, slC, claimnode, KA, aoZ, aoO, Eclk, EclkC = P["consts"], P["slC"], P["claimnode"], P["KA"], P["aoZ"], P["aoO"], P["Eclk"], P["EclkC"]
    zeros, zerosC, hones, pc = P["zeros"], P["zerosC"], P["hones"], P["pc"]
    dtabs, ctabs, cnodes, clk, aClkG, Smax = P["dtabs"], P["ctabs"], P["cnodes"], P["clk"], P["aClkG"], P["Smax"]
    margin, marginK, worst, BIG = P["margin"], P["marginK"], P["worst"], P["BIG"]
    one = lambda c: int(G[consts[c]]["init"]) & 1
    crow = [row_lean(cg, [], [], 0, BIG, 0) for c, cg in sorted(consts.items())]
    rowsC_l = []
    for k in range(NS):
        rs = list(crow) + [row_lean(gi, pcs, ps, a, b, i + 1) for i, (gi, pcs, ps, a, b) in enumerate(slC[k])]
        rowsC_l.append("[" + ",\n      ".join(rs) + "]")
    readC = {pcs[j][0] for gi, pcs, ps in P["walk"] for j in ps}
    rootsC_l = ["{ node := %d, ao := 0, bo := %d }" % (claimnode, KA)] + \
               ["{ node := %d, ao := %d, bo := %d }" % (z, aoZ, Eclk) for z in zeros if z in readC] + \
               ["{ node := %d, ao := %d, bo := %d }" % (z, aoZ, EclkC) for z in zerosC if z in readC] + \
               ["{ node := %d, ao := %d, bo := %d }" % (o, aoO, Eclk) for o in hones if o in readC]
    onesC = sorted(set([c for c in consts if one(c)] + hones + ([claimnode] if pc else [])))
    def side_rows(d, k, tail):
        """const rows, derived rows, the LUT and its route to the pin, for table d in slice k; and the nodes read."""
        used_c = {d["pcs"][j][0] for j in d["ps"]} | {pcs[j][0] for (gi, pcs, ps, v) in d["sub"] for j in ps}
        rs = [row_lean(consts[c], [], [], 0, 0, 0) for c in sorted(used_c & cnodes)]
        rank = {}
        for i2, (gi, pcs, ps, v) in enumerate(d["sub"]):
            r2 = 1 + max([rank.get(pcs[j][0], 0) for j in ps] + [0])
            rank[G[gi]["out"]] = r2
            rs.append(row_lean(gi, pcs, ps, d["ao_sub"][k][i2], 0, r2))
        rl = 1 + max([rank.get(d["pcs"][j][0], 0) for j in d["ps"]] + [0])
        rs.append(row_lean(d["lut"], d["pcs"], d["ps"], d["ao_lut"][k], 0, rl))
        rs.append(row_lean(d["fgi"], d["fpcs"], [0], d["ao_pin"][k], 0, rl + 1))
        return rs, used_c
    def side_roots(d, extra):
        read = {d["pcs"][j][0] for j in d["ps"]} | {pcs[j][0] for (gi, pcs, ps, v) in d["sub"] for j in ps}
        rq = ["{ node := %d, ao := %d, bo := 0 }" % (claimnode, KA + 1)] if claimnode in read else []
        rq += ["{ node := %d, ao := %d, bo := 0 }" % (z, aoZ) for z in zeros if z in read]
        rq += ["{ node := %d, ao := %d, bo := 0 }" % (o, aoO) for o in hones if o in read]
        return rq + extra
    def side_ones(d):
        return sorted(set([c for c in cnodes if one(c)] + [G[gi]["out"] for (gi, pcs, ps, v) in d["sub"] if v == 1] + hones +
                          ([claimnode] if not pc else [])))
    rowsA_l, rowsK_l = [], []
    for k in range(NS):
        rowsA_l.append("[" + ",\n      ".join("[" + ",\n        ".join(side_rows(d, k, None)[0]) + "]" for d in dtabs) + "]")
        rowsK_l.append("[" + ",\n      ".join("[" + ",\n        ".join(side_rows(d, k, None)[0]) + "]" for d in ctabs) + "]")
    rootsA_l = ["[" + ", ".join(side_roots(d, ["{ node := %d, ao := %d, bo := 0 }" % (d["dsrc"], d["aoD"])])) + "]" for d in dtabs]
    onesA_l = [side_ones(d) for d in dtabs]
    datA_l = [sorted([d["dsrc"], G[d["lut"]]["out"], d["pin"]]) for d in dtabs]
    rootsK_l = ["[" + ", ".join(side_roots(d, [])) + "]" for d in ctabs]
    onesK_l = [sorted(set(side_ones(d) + ([G[d["lut"]]["out"], d["pin"]] if d["cval"] else []))) for d in ctabs]
    lb = lambda v: "true" if v else "false"
    body = ["/-- The table of `setup%s` (generated). -/" % sfx, "def I%s : Inst where" % sfx,
            "  kn := %d" % KN, "  kd := %d" % KD, "  n := %d" % NS,
            "  rowsC := [" + ",\n    ".join(rowsC_l) + "]",
            "  rootsC := [" + ", ".join(rootsC_l) + "]",
            "  onesC := %s" % onesC, "  nClaim := %d" % claimnode, "  pc := %s" % lb(pc),
            "  zeros := %s" % zeros, "  zerosC := %s" % zerosC, "  hones := %s" % hones,
            "  aoZ := %d" % aoZ, "  aoO := %d" % aoO,
            "  KA := %d" % KA, "  nClk := %d" % clk, "  aClkG := %d" % aClkG, "  Smax := %d" % Smax, "  Eclk := %d" % Eclk,
            "  EclkC := %d" % EclkC,
            "  su := %s" % [d["su"] for d in dtabs],
            "  rowsA := [" + ",\n    ".join(rowsA_l) + "]",
            "  rootsA := [" + ",\n    ".join(rootsA_l) + "]",
            "  onesA := %s" % onesA_l, "  datA := %s" % datA_l,
            "  dsrc := %s" % [d["dsrc"] for d in dtabs], "  aoD := %s" % [d["aoD"] for d in dtabs],
            "  apin := %s" % [d["pin"] for d in dtabs],
            "  suK := %s" % [d["su"] for d in ctabs],
            "  rowsK := [" + ",\n    ".join(rowsK_l) + "]",
            "  rootsK := [" + ",\n    ".join(rootsK_l) + "]",
            "  onesK := %s" % onesK_l,
            "  cpin := %s" % [d["pin"] for d in ctabs],
            "  cval := [%s]" % ", ".join(lb(d["cval"]) for d in ctabs)]
    nA, nK = len(dtabs), len(ctabs)
    pinlist = "\n".join("- %d `%s`: source %d `%s` from `t0 + %d`; setup %d ps; margin %d ps." % (
        d["pin"], names[d["pin"]].split("/")[-1], d["dsrc"], lname(d["dsrc"]), d["aoD"], d["su"],
        min(margin[(k, i)] for k in range(NS))) for i, d in enumerate(dtabs))
    clist = "\n".join("- %d `%s`: forced to %d by the launch; setup %d ps; margin %d ps." % (
        d["pin"], names[d["pin"]].split("/")[-1], d["cval"], d["su"], min(marginK[(k, i)] for k in range(NS))) for i, d in enumerate(ctabs))
    nm = lambda us: ", ".join("`%s` (%d)" % (lname(u), u) for u in us) or "none"
    doc = """/-- **RAMB18 %s, %s: %d data pins and %d constant pins, margin %d ps** (kappa %d/%d, %d corner slice(s)).
Launch `%s` (node %d) shows %s on `[t0, t0 + %d]` and %s on `[t0 + %d, t1]`; held at 0 on `[t0 + %d, t1]`: %s; held at 0 on
`[t0 + %d, t0 + %d]`: %s; held at 1 on `[t0 + %d, t1]`: %s. Then every RAM clock rise in `[t0 + %d, t1]` (clock pin, node %d)
finds each listed pin settled for its setup window.
%s
%s -/""" % (P["site"], P["what"], nA, nK, worst, KN, KD, NS, lname(claimnode), claimnode, lb(pc), KA, lb(not pc), KA + 1,
            aoZ, nm(zeros), aoZ, EclkC, nm(zerosC), aoO, nm(hones), aClkG, clk, pinlist, clist)
    thm = """
theorem hI%s : instOK I%s = true := by decide +kernel

%s
theorem setup%s (N : Net) (x : Beh) (hN : N.WF) (hb : Behaves (pk %d %d) N x) (hmem : ∀ g ∈ coneOf I%s, g ∈ N.gates)
    (t0 t1 : Nat) (hS : %d ≤ t0) (h01 : t0 + %d ≤ t1) (vs : Nat → Bool)
    (hcl0 : ∀ t, t0 ≤ t → t ≤ t0 + %d → x %d t = %s)
    (hcl1 : ∀ t, t0 + %d + 1 ≤ t → t ≤ t1 → x %d t = %s)
    (hzero : ∀ u ∈ (%s : List Nat), ∀ t, t0 + %d ≤ t → t ≤ t1 → x u t = false)
    (hzeroC : ∀ u ∈ (%s : List Nat), ∀ t, t0 + %d ≤ t → t ≤ t0 + %d → x u t = false)
    (hone : ∀ u ∈ (%s : List Nat), ∀ t, t0 + %d ≤ t → t ≤ t1 → x u t = true)
    (hdat : ∀ i, i < %d → ∀ t, t0 + (%s : List Nat).getD i 0 ≤ t → t ≤ t1 → x ((%s : List Nat).getD i 0) t = vs i)
    (te : Nat) (hte0 : t0 + %d ≤ te) (hte1 : te ≤ t1) (hclk : x %d te = true) :
    (∀ i, i < %d → ∀ t, te - (%s : List Nat).getD i 0 ≤ t → t ≤ te → x ((%s : List Nat).getD i 0) t = vs i) ∧
    (∀ j, j < %d → ∀ t, te - (%s : List Nat).getD j 0 ≤ t → t ≤ te → x ((%s : List Nat).getD j 0) t = ([%s] : List Bool).getD j false) :=
  arb_setup I%s hI%s N x hN hb hmem t0 t1 hS h01 vs hcl0 hcl1 hzero hzeroC hone hdat te hte0 hte1 hclk
""" % (sfx, sfx, doc, sfx, KN, KD, sfx, Smax, Eclk, KA, claimnode, lb(pc), KA, claimnode, lb(not pc),
       zeros, aoZ, zerosC, aoZ, EclkC, hones, aoO,
       nA, [d["aoD"] for d in dtabs], [d["dsrc"] for d in dtabs], aClkG, clk,
       nA, [d["su"] for d in dtabs], [d["pin"] for d in dtabs],
       nK, [d["su"] for d in ctabs], [d["pin"] for d in ctabs], ", ".join(lb(d["cval"]) for d in ctabs), sfx, sfx)
    return "\n".join(body), thm

# ---- main ----------------------------------------------------------------------------------------------------
CASES = [("a", 0), ("a", 1), ("b", 0), ("b", 1), ("host", None)] + ([("plain", None)] if A.launch else [])
jobs = []
for site in A.sites:
    for c, s in CASES:
        if A.cases and ("%s%s" % (c, "" if s is None else s)) not in A.cases.split(","): continue
        jobs.append((site, c, s))
done = []; skipped = []
for site, c, s in jobs:
    try:
        P = port(site, c, s)
    except Refused as e:
        print("%s case %s%s: %s" % (site, c, "" if s is None else s, e)); skipped.append((site, c, s, str(e))); continue
    for l in P["rep"]: print(l)
    if P["worst"] < 0:
        print("%s case %s%s: NOT EMITTED: negative margin %d ps" % (site, c, "" if s is None else s, P["worst"]))
        skipped.append((site, c, s, "negative margin %d ps" % P["worst"])); continue
    done.append((site, c, s, P))
if A.dump_params:
    json.dump([{"site": site, "case": c + ("" if sd is None else str(sd)), "claim": P["claimnode"], "pc": P["pc"], "KA": P["KA"],
                "zeros": P["zeros"], "zerosC": P["zerosC"], "hones": P["hones"], "aoZ": P["aoZ"], "aoO": P["aoO"],
                "Eclk": P["Eclk"], "EclkC": P["EclkC"], "clk": P["clk"], "aClkG": P["aClkG"],
                "names": {str(u): names[u] for u in [P["claimnode"], P["clk"]] + P["zeros"] + P["zerosC"] + P["hones"]}}
               for site, c, sd, P in done], open(A.dump_params, "w"), indent=1)
    print("params of %d races -> %s" % (len(done), A.dump_params))
if A.dump_classes:
    allr = [(site, c, sd, P) for site, c, sd, P in done] + [(site, c, sd, None) for site, c, sd, w in skipped]
    # rerun the first job (emitted or not) to get its tables
    site, c, sd = jobs[0]
    P = port(site, c, sd)
    i = min(range(len(P["dtabs"]) + len(P["ctabs"])), key=lambda i: min(P["margin"][(k, i)] for k in range(NS)) if i < len(P["dtabs"]) else
            min(P["marginK"][(k, i - len(P["dtabs"]))] for k in range(NS)))
    d = P["dtabs"][i] if i < len(P["dtabs"]) else P["ctabs"][i - len(P["dtabs"])]
    def arcs(rows):
        out = []
        for gi, pcs, ps in rows:
            for j in ps:
                if G[gi]["kind"] in ("lut5", "lut6"): out.append([names[G[gi]["out"]], j])
                else: out.append(names[G[gi]["out"]])
                for cgi in pcs[j][1]: out.append(names[G[cgi]["out"]])
        return out
    dataRows = [(gi, pcs, ps) for (gi, pcs, ps, v) in d["sub"]] + [(d["lut"], d["pcs"], [j for j in d["ps"]])] + [(d["fgi"], d["fpcs"], [0])]
    Sx = arcs(dataRows); Fx = arcs(P["walk"])
    json.dump({"S": Sx, "F": Fx, "pin": names[d["pin"]], "site": site, "case": c + ("" if sd is None else str(sd))}, open(A.dump_classes, "w"))
    print("classes: %d S arcs (data side of %s), %d F arcs (clock side) -> %s" % (len(Sx), names[d["pin"]], len(Fx), A.dump_classes))
if A.report_only or not done: sys.exit(0 if done else "nothing emitted")
if not A.out or not A.ns: sys.exit("--out and --ns are needed to emit")
texts = [emit_port(P, "_%d" % i) for i, (site, c, s, P) in enumerate(done)]
gates = [gate_lean(gi) for gi in sorted(used)]
summary = "\n".join("- `setup_%d`: %s, %s: %d data pins, %d constant pins, margin %d ps." % (i, site, P["what"], len(P["dtabs"]), len(P["ctabs"]), P["worst"])
                    for i, (site, c, s, P) in enumerate(done))
skiplist = "\n".join("- %s, case %s%s: %s" % (s, c, "" if sd is None else sd, w[:200]) for s, c, sd, w in skipped) or "- none"
ARBP = """This port is shared by two of the kernel's accesses through a bd_arbiter, and by the host.
The RAM's clock comes from the arbiter's request R0 (and the host's claim) through the port's setup delay. The payload
mux selects on the arbiter's grants, computed beside R0 from the same wires. So when an access starts, the grant that
selects its address, data and write enable rises together with the request that clocks the RAM. Each payload pin
must still settle, for the RAM's setup time, before the clock can rise. Five launches per port: a requestor rising
while q already favours it (a0 / a1), q turning to it (b0 / b1), and the host's claim."""
PLAINP = """This port has no bd_arbiter: the access's claim reaches the RAM's clock through the port's
OR of claims and its setup delay, and the same claim switches the payload LUTs: address and data bits (selected from
their sources), and pins the claim forces to a constant (the write enable; a stored constant's bits). Each switched
pin must show its new value, for the RAM's setup time, before the clock can rise. One launch per entry: the claim
rising with the port's other claims held at 0."""
PROBLEM = PLAINP if all(c == "plain" for _, c, _ in jobs) else (
    ARBP if not any(c == "plain" for _, c, _ in jobs) else ARBP + " Plain ports (no arbiter) as well: " + PLAINP)
NOTCOV = ("""payload pins a launch leaves unswitched (the load's data pins, forced to 0); RAM hold and
clock-to-out; that the clock does rise; the premises (the launch's waveform, the holds, the data sources' stability:
the arbiter's and the requestors' own protocol, and the arbiter's metastability, which only hardware can measure);
that `coneOf` really is the route's net (the generator reads net.json; untrusted).""" if PROBLEM is not PLAINP else
"""payload pins the claim leaves unswitched; RAM hold and clock-to-out; that the clock does rise; the
premises (the claim's waveform, the port's other claims at 0, the data sources' stability: the port's own bundling);
that `coneOf` really is the route's net (the generator reads net.json; untrusted).""")
hdr = """import Formal.Band.RamArb

/-!
# %s -- GENERATED by formal/tools-A/race/lean_ramarb.py (shard A)

%s

**Problem, plainly.** %s
Delays: the band-rewritten net, every arc anywhere in its band at any corner `c` in `[0, 1]`, within-die scatter
%d/%d (`pk %d %d`), the corner range cut into %d slice(s).

**Proved** (each `setup_*` from `RamArb.arb_setup` and its `hI_*` by `decide +kernel`; statements in the docstrings):
%s

**Not proved here** (no table emitted):
%s

**Not covered:** %s
-/

namespace %s
open Formal.Target Formal.Timing.SpecChain Formal.Band.TabTree Formal.Band.RamArb
""" % (A.ns, A.desc, PROBLEM, KN, KD, KN, KD, NS, summary, skiplist, NOTCOV, A.ns)
pcsl = ["def %s : List PinChain := %s" % (nm, t) for t, nm in sorted(pcs_defs.items(), key=lambda kv: int(kv[1][2:]))]
open(A.out, "w").write(hdr + "\n" + "\n".join(gates) + "\n\n" + "\n".join(pcsl) + "\n\n" + "\n\n".join(b + "\n" + t for b, t in texts) + "\nend %s\n" % A.ns)
print("wrote %s: %d races, %d gates, %d skipped" % (A.out, len(done), len(used), len(skipped)))
