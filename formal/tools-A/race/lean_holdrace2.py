#!/usr/bin/env python3
"""tools-A/race/lean_holdrace2.py MDIR --out FILE --ns NAME [--kappa KN/KD] [--slices N] [--top N] [--desc TEXT]
(shard A, 2026-11-29; UNTRUSTED extraction: Lean checks everything it emits)

Emits Lean instances of Formal.Band.HoldRace2.hold2_safe (research's rule H) for the link latches of a decoded route
whose single data pin reads a COMPUTE: a cone of LUTs / carries / muxes whose sources are sender latches S_i, each
tied to the stage's controller C by holdsafe.py's walk (its controller C'_i held at 0 while C is 1), and constants.
The latch then holds a constant from its close on. The --top N tightest latches by the plain margin.
"""
import argparse, collections, json, re, sys
ap = argparse.ArgumentParser()
ap.add_argument("mdir"); ap.add_argument("--out", required=True); ap.add_argument("--ns", required=True)
ap.add_argument("--desc", default=""); ap.add_argument("--kappa", default="1/20"); ap.add_argument("--slices", type=int, default=4)
ap.add_argument("--top", type=int, default=4)
A = ap.parse_args()
sys.setrecursionlimit(100000)
N = json.load(open(A.mdir + "/net.json")); G = N["gates"]; names = N["nodes"]
cells = json.load(open(A.mdir + "/routed.json"))["modules"]["top"]["cells"]
bel = {v["attributes"].get("NEXTPNR_BEL"): k for k, v in cells.items()}
drv = {g["out"]: gi for gi, g in enumerate(G)}
KN, KD = (int(v) for v in A.kappa.split("/")); NS = A.slices
BIG = 10 ** 9
def cellof(g):
    m = re.match(r"^(SLICE_X\d+Y\d+)\.([A-D])LUT\.O([56])$", g["name"])
    return bel.get("%s/%s%sLUT" % m.groups(), "") if m else g["name"]
def chain(u):
    cs = []
    for _ in range(400):
        gi = drv.get(u)
        if gi is None or G[gi]["kind"] not in ("pip", "hop"): return u, cs
        cs.append(gi); u = G[gi]["ins"][0]
    sys.exit("chain too long")
def through(u): return chain(u)[0]
def ncell(u): gi = drv.get(u); return cellof(G[gi]) if gi is not None else names[u]
def lname(u): return ncell(u).replace("bridge_i.udut.", "")
def constval(u):
    s = through(u); gi = drv.get(s)
    if gi is None or G[gi]["kind"] != "const": return None
    return int(G[gi]["init"]) & 1
def pcs_of(gi): return [chain(u) for u in G[gi]["ins"]]
storage = {g["out"] for g in G if g["kind"] in ("lut5", "lut6") and any(through(u) == g["out"] for u in g["ins"])}
def fbpins(gi): g = G[gi]; return [i for i, u in enumerate(g["ins"]) if through(u) == g["out"]]
def forcesA(gi, asg, w):
    g = G[gi]; k = len(g["ins"]); init = int(g["init"])
    for a in range(1 << k):
        if all(((a >> p) & 1) == b for p, b in asg.items()) and ((init >> a) & 1) != w: return False
    return True
def cpins(gi):
    g = G[gi]; return {i: constval(u) for i, u in enumerate(g["ins"]) if constval(u) is not None}

ctls = {g["out"] for g in G if g["kind"] in ("lut5", "lut6") and ".ctl." in cellof(g) and g["out"] in storage}
enable_ctl = {}; latches = []
for gi, g in enumerate(G):
    if g["kind"] not in ("lut5", "lut6") or ".lat." not in cellof(g) or g["out"] not in storage: continue
    for p, u in enumerate(g["ins"]):
        s = through(u)
        if s in ctls: latches.append((gi, p, s)); enable_ctl[g["out"]] = (s, p); break

# ---- the ack walk: u holds value v while C is 1 (holdsafe's walk, storage not crossed), with its path -------------
lerp = lambda a, b, c: a + (b - a) * c
def walk(u, v, C, depth=0):
    """(sum of min delays at corner 0, path rows [(gi, pin, pin value, out value)] from C side to u) or None"""
    if depth > 60: return None
    if u == C: return (0.0, []) if v == 1 else None
    gi = drv.get(u)
    if gi is None or G[gi]["kind"] not in ("lut5", "lut6") or u in storage: return None
    g = G[gi]; pcs = pcs_of(gi); cp = cpins(gi); best = None
    for q in range(len(g["ins"])):
        if q in cp: continue
        for vv in (0, 1):
            asg = dict(cp); asg[q] = vv
            if not forcesA(gi, asg, v): continue
            r = walk(pcs[q][0], vv, C, depth + 1)
            if r is None: continue
            d = sum(lerp(e["fmin"], e["smin"], 0) for e in [g["arcs"][q]] + [G[c2]["arcs"][0] for c2 in pcs[q][1]])
            if best is None or r[0] + d > best[0]: best = (r[0] + d, r[1] + [(gi, q, vv, v)])
    return best
def e_rise(Cp, C):
    gi = drv[Cp]; g = G[gi]; fb = fbpins(gi)
    if len(fb) != 1: return None
    pcs = pcs_of(gi); cp = cpins(gi); best = None
    for q in range(len(g["ins"])):
        if q in fb or q in cp: continue
        for v in (0, 1):
            asg = dict(cp); asg[q] = v; asg[fb[0]] = 0
            if not forcesA(gi, asg, 0): continue
            r = walk(pcs[q][0], v, C)
            if r is None: continue
            d = sum(lerp(e["fmin"], e["smin"], 0) for e in [g["arcs"][q]] + [G[c2]["arcs"][0] for c2 in pcs[q][1]])
            if best is None or r[0] + d > best[0]: best = (r[0] + d, r[1] + [(gi, q, v, 0)], fb[0])
    return best


# ---- candidate latches fed through a compute ---------------------------------------------------------------------
def cone_of(u0):
    """comb cone from u0 back to storage / constants: (rows set, roots set) or None if a boundary / DSP is reached"""
    isl, roots, stk = set(), set(), [u0]
    while stk:
        u = stk.pop()
        if u in isl or u in roots: continue
        gi = drv.get(u)
        if gi is None: return None
        g = G[gi]
        if g["kind"] in ("pip", "hop"): stk.append(g["ins"][0]); continue
        if g["kind"] == "const": isl.add(u); continue
        if u in storage: roots.add(u); continue
        if g["kind"] not in ("lut5", "lut6", "carry", "muxf"): return None
        isl.add(u)
        for w in g["ins"]: stk.append(w)
        if len(isl) > 400: return None
    return isl, roots
cands = []; skipped = collections.Counter()
for gi, ep, C in latches:
    g = G[gi]; pcs = pcs_of(gi); cp = cpins(gi); fb = fbpins(gi)
    if len(fb) != 1: skipped["feedback pins != 1"] += 1; continue
    def reads(q):
        k = len(g["ins"]); init = int(g["init"])
        for a in range(1 << k):
            if not ((a >> ep) & 1): continue
            if any(((a >> i) & 1) != v for i, v in cp.items()): continue
            if ((init >> a) & 1) != ((init >> (a ^ (1 << q))) & 1): return True
        return False
    data = [q for q in range(len(g["ins"])) if q != ep and q not in fb and q not in cp and reads(q)]
    if len(data) != 1: skipped["data pins != 1"] += 1; continue
    d = data[0]; D = pcs[d][0]
    if D in storage: skipped["data source is a latch (lean_holdrace.py)"] += 1; continue
    co = cone_of(D)
    if co is None: skipped["cone reaches a boundary / DSP / is too big"] += 1; continue
    isl, roots = co
    sends = []; ok = True
    for S in sorted(roots):
        if S not in enable_ctl: ok = False; skipped["a cone root is not a latch"] += 1; break
        Cp, sep = enable_ctl[S]
        if Cp == C: ok = False; skipped["a sender is the same stage"] += 1; break
        er = e_rise(Cp, C)
        if er is None: ok = False; skipped["a sender's controller is not tied to C"] += 1; break
        sgi = drv[S]; sfb = fbpins(sgi); scp = cpins(sgi)
        if len(sfb) != 1 or sep in scp or sfb[0] in scp: ok = False; skipped["sender shape"] += 1; break
        def sasg(v, sgi=sgi, sep=sep, sfb=sfb, scp=scp):
            a = dict(scp); a[sep] = 0; a[sfb[0]] = v; return a
        if not all(forcesA(sgi, sasg(v), v) for v in (0, 1)): ok = False; skipped["sender not held by enable 0"] += 1; break
        sends.append((S, Cp, sep, sfb[0], er))
    if not ok: continue
    if not sends: skipped["no sender (constant data)"] += 1; continue
    pd = None
    for pdv in (0, 1):
        good = True; k = len(g["ins"]); init = int(g["init"])
        for a in range(1 << k):
            if any(((a >> i) & 1) != v for i, v in cp.items()): continue
            if (a >> ep) & 1:
                if ((init >> a) & 1) != (((a >> d) & 1) ^ pdv): good = False; break
            elif ((init >> a) & 1) != ((a >> fb[0]) & 1): good = False; break
        if good: pd = pdv; break
    if pd is None: skipped["latch INIT not of the form en ? d^pd : q"] += 1; continue
    m0 = min(er[0] for (S, Cp, sep, sfbp, er) in sends)
    cands.append((m0, gi, ep, C, fb[0], d, D, isl, sends, pd, cp))
cands.sort(key=lambda t: t[0])
print("latches %d, compute-fed candidates %d, skipped %s" % (len(latches), len(cands), dict(skipped)))
if not cands: sys.exit("no candidate")

def lo_k(k, e): return ((KD - KN) * (NS * e["fmin"] + k * (e["smin"] - e["fmin"]))) // (KD * NS)
def hi_k(k, e): return ((KD + KN) * (NS * e["fmax"] + (k + 1) * (e["smax"] - e["fmax"])) + KD * NS - 1) // (KD * NS)
def pin_arcs(gi, pcs, j): return [G[gi]["arcs"][j]] + [G[c2]["arcs"][0] for c2 in pcs[j][1]]
def Lp(k, gi, pcs, j): return sum(lo_k(k, e) for e in pin_arcs(gi, pcs, j))
def Up(k, gi, pcs, j): return sum(hi_k(k, e) for e in pin_arcs(gi, pcs, j))
def stN(gi): return max([e["smax"] for e in G[gi]["arcs"]] + [0])
def chainN(cs_): return sum(stN(c2) + G[c2]["arcs"][0]["smax"] for c2 in cs_)
def cStartN(gi, pcs): return stN(gi) + sum(chainN(pcs[i][1]) + G[gi]["arcs"][i]["smax"] for i in range(len(G[gi]["ins"])))
used = set(); pcs_defs = {}
def gref(gi): used.add(gi); return "g%d" % gi
def pcs_lean(pcs): return "[" + ", ".join("⟨%d, [%s]⟩" % (s2, ", ".join(gref(c2) for c2 in cs_)) for s2, cs_ in pcs) + "]"
def pcs_ref(pcs):
    t = pcs_lean(pcs)
    if t == "[]": return "[]"
    if t not in pcs_defs: pcs_defs[t] = "pc%d" % len(pcs_defs)
    return pcs_defs[t]
def gate_lean(gi):
    g = G[gi]
    arcs = ", ".join("⟨%d, %d, %d, %d⟩" % (e["fmin"], e["fmax"], e["smin"], e["smax"]) for e in g["arcs"])
    return "def g%d : Gate := { name := %s, k := %d, init := %d, ins := %s, arcs := [%s], out := %d }" % (
        gi, json.dumps(g["name"]), len(g["ins"]), int(g["init"]), list(g["ins"]), arcs, g["out"])
def bl(b): return "true" if b else "false"

def build(idx, cand):
    m0, lgi, ep, C, lj, ld, D, isl, sends, pd, lcp = cand
    sfx = "_%d" % idx
    # ack table: every sender's walk rows + its controller (dedupe by gate)
    rows = []; seen = set(); consts = {}
    for (S, Cp, sep, sfbp, er) in sends:
        for (gi, q, vv, vo) in er[1]:
            if gi in seen: continue
            seen.add(gi); pcs = pcs_of(gi); cp = cpins(gi)
            for j in cp: consts[pcs[j][0]] = drv[pcs[j][0]]
            fb = er[2] if drv[Cp] == gi else None
            rows.append((gi, pcs, sorted([q] + list(cp)), fb, vo))
    # ranks / windows need sources before readers: walks start at C; dedupe keeps the first occurrence
    lconst = set()
    senders = []
    for (S, Cp, sep, sfbp, er) in sends:
        sgi = drv[S]; spcs = pcs_of(sgi); scp = cpins(sgi)
        if spcs[sep][0] != Cp: return None
        for j in scp: lconst.add(drv[spcs[j][0]])
        senders.append((S, sgi, spcs, sep, sfbp, Cp, sorted(scp.items())))
    lg = G[lgi]; lpcs = pcs_of(lgi)
    if lpcs[ep][0] != C or lpcs[ld][0] != D or lpcs[lj][0] != lg["out"]: return None
    for j in lcp: lconst.add(drv[lpcs[j][0]])
    # cone rows
    cconst = {}; crow = {}
    for u in isl:
        gi = drv[u]
        if G[gi]["kind"] == "const": cconst[u] = gi; continue
        pcs = pcs_of(gi); ss = []; ks = []
        for j in range(len(G[gi]["ins"])):
            s2 = pcs[j][0]
            if s2 in drv and G[drv[s2]]["kind"] == "const": cconst[s2] = drv[s2]; ks.append((j, bool(int(G[drv[s2]]["init"]) & 1)))
            else: ss.append(j)
        crow[u] = (gi, pcs, ss, ks)
    rk = {}
    def rank(u):
        if u in rk: return rk[u]
        if u not in crow: return 0
        rk[u] = -1; gi, pcs, ss, ks = crow[u]
        r = 1 + max([rank(pcs[j][0]) for j in ss] + [0]); rk[u] = r; return r
    for u in crow: rank(u)
    if any(v < 0 for v in rk.values()) or D not in crow: return None
    def windows(k, KA):
        ao = {C: 0}; bo = {C: KA}
        for c2 in consts: ao[c2] = 0; bo[c2] = BIG
        out = []
        for (gi, pcs, ps, fb, val) in rows:
            if any(pcs[j][0] not in ao for j in ps): return None
            a = max(ao[pcs[j][0]] + Up(k, gi, pcs, j) for j in ps)
            if fb is not None: a = max(a, Up(k, gi, pcs, fb))
            b = min(bo[pcs[j][0]] + Lp(k, gi, pcs, j) for j in ps)
            u = G[gi]["out"]; ao[u] = a; bo[u] = b
            out.append((gi, pcs, ps, fb, val, a, b))
        sa, sb = [], []
        for (S, sgi, spcs, sep, sfbp, Cp, sh) in senders:
            a = max(Up(k, sgi, spcs, sfbp), ao[Cp] + Up(k, sgi, spcs, sep)); sa.append(a)
            sb.append(bo[Cp] + Lp(k, sgi, spcs, sep))
        return out, sa, sb, None, ao, bo
    def cone_ao(k, gsa):
        """the cone's window starts in slice k, the senders (stable roots) starting at their global starts gsa"""
        aoN = {S: gsa[i] for i, (S, *_r) in enumerate(senders)}
        for c2 in cconst: aoN[c2] = 0
        cao = {}
        for u in sorted(crow, key=lambda u: rk[u]):
            gi, pcs, ss, ks = crow[u]
            a = max([aoN[pcs[j][0]] + Up(k, gi, pcs, j) for j in ss] + [aoN[pcs[j][0]] + Up(k, gi, pcs, j) for j, _ in ks] + [0])
            aoN[u] = a; cao[u] = a
        return cao
    KA = 0
    for k in range(NS):
        w = windows(k, 0)
        if w is None: return None
        KA = max([KA] + [a for (gi, pcs, ps, fb, val, a, b) in w[0] if fb is not None] + w[1])
    for _ in range(4):
        need = 0
        ws_ = [windows(k, KA) for k in range(NS)]
        gsa = [max(ws_[k][1][i] for k in range(NS)) for i in range(len(senders))]
        for k in range(NS):
            cao = cone_ao(k, gsa); hi = lambda i: Up(k, lgi, lpcs, i); lo = lambda i: Lp(k, lgi, lpcs, i)
            We = hi(ep) - lo(ep) + hi(lj); Wd = max(0, hi(ld) - lo(ep) + hi(lj))
            need = max(need, We - 1, cao[D] + Wd - 1, max(gsa))
        if need <= KA: break
        KA = need
    sl = [windows(k, KA) for k in range(NS)]
    gsa = [max(sl[k][1][i] for k in range(NS)) for i in range(len(senders))]
    sl = [(w[0], w[1], w[2], cone_ao(k, gsa), w[4], w[5]) for k, w in enumerate(sl)]
    aL, We, Wd, Hh, margin, Ec = [], [], [], [], [], []
    for k in range(NS):
        hi = lambda i: Up(k, lgi, lpcs, i); lo = lambda i: Lp(k, lgi, lpcs, i)
        A_ = KA + 1 + lo(ep) - hi(lj)
        if A_ < 0: return None
        aL.append(A_); We.append(hi(ep) - lo(ep) + hi(lj)); Wd.append(max(0, hi(ld) - lo(ep) + hi(lj)))
        Hh.append(max(hi(i) for i in range(len(lg["ins"]))))
        e_ = min(sl[k][2]); Ec.append(e_)
        margin.append(e_ + lo(ld) + 1 - (KA + 1 + hi(ep)))
    aLG = max(aL)
    Smax = max([2 * cStartN(gi, pcs) for (gi, pcs, ps, fb, val) in rows] + [2 * cStartN(lgi, lpcs)] +
               [2 * cStartN(sgi, spcs) for (S, sgi, spcs, *_r) in senders] + [2 * cStartN(crow[u][0], crow[u][1]) for u in crow] + [0])
    onesA = sorted({C} | {c2 for c2 in consts if int(G[consts[c2]]["init"]) & 1} | {G[gi]["out"] for (gi, pcs, ps, fb, val) in rows if val == 1})
    rowsA = []
    for k in range(NS):
        rs = ["{ gate := %s, pcs := [], ps := [], fb := none, ao := 0, bo := %d, rk := 0 }" % (gref(cg), BIG) for c2, cg in sorted(consts.items())]
        for i, (gi, pcs, ps, fb, val, a, b) in enumerate(sl[k][0]):
            rs.append("{ gate := %s, pcs := %s, ps := %s, fb := %s, ao := %d, bo := %d, rk := %d }" % (
                gref(gi), pcs_ref(pcs), ps, "none" if fb is None else "some %d" % fb, a, b, i + 1))
        rowsA.append("[" + ",\n      ".join(rs) + "]")
    rowsS = []
    for k in range(NS):
        rs = ["{ gate := %s, pcs := [], ss := [], ks := [], ao := 0, rk := 0 }" % gref(cg) for c2, cg in sorted(cconst.items())]
        for u in sorted(crow, key=lambda u: rk[u]):
            gi, pcs, ss, ks = crow[u]
            rs.append("{ gate := %s, pcs := %s, ss := %s, ks := [%s], ao := %d, rk := %d }" % (
                gref(gi), pcs_ref(pcs), ss, ", ".join("(%d, %s)" % (j, bl(b)) for j, b in ks), sl[k][3][u], rk[u]))
        rowsS.append("[" + ",\n      ".join(rs) + "]")
    sendl = ["{ sg := %s, spcs := %s, en := %d, fb := %d, cp := %d, held := [%s] }" % (
        gref(sgi), pcs_ref(spcs), sep, sfbp, Cp, ", ".join("(%d, %s)" % (j, bl(v)) for j, v in sh)) for (S, sgi, spcs, sep, sfbp, Cp, sh) in senders]
    rootsS = ["{ node := %d, val := none, ao := %d }" % (S, gsa[i]) for i, (S, *_r) in enumerate(senders)]
    held = sorted(lcp.items())
    body = ["/-- The tables of `hold%s` (generated). -/" % sfx, "def I%s : H2Inst where" % sfx,
            "  kn := %d" % KN, "  kd := %d" % KD, "  n := %d" % NS,
            "  rowsA := [" + ",\n    ".join(rowsA) + "]",
            "  rootsA := [{ node := %d, ao := 0, bo := %d }]" % (C, KA),
            "  onesA := %s" % onesA, "  nC := %d" % C, "  KA := %d" % KA,
            "  senders := [" + ",\n    ".join(sendl) + "]",
            "  aoS := %s" % [sl[k][1] for k in range(NS)], "  boS := %s" % [sl[k][2] for k in range(NS)],
            "  rowsS := [" + ",\n    ".join(rowsS) + "]",
            "  rootsS := [" + ", ".join(rootsS) + "]", "  Ec := %s" % Ec,
            "  lg := %s" % gref(lgi), "  lpcs := %s" % pcs_ref(lpcs), "  le := %d" % ep, "  ld := %d" % ld, "  lj := %d" % lj,
            "  pe := false", "  pd := %s" % bl(pd),
            "  held := [%s]" % ", ".join("(%d, %s)" % (j, bl(v)) for j, v in held),
            "  lconst := [%s]" % ", ".join(gref(cg) for cg in sorted(lconst)),
            "  nD := %d" % D, "  Smax := %d" % Smax,
            "  aL := %s" % aL, "  We := %s" % We, "  Wd := %s" % Wd, "  Hh := %s" % Hh, "  aLG := %d" % aLG]
    doc = ("/-- **Latch `%s` of stage `%s`**, data from a %d-gate compute over %d sender latches: if `C` (node %d) is 1 on "
           "`[t0, t0 + %d]` and 0 on `[t0 + %d, E]`, the senders' controllers are 0 and their latches constant on "
           "`[t0, t0 + %d]`, and `%d <= t0`, the latch holds a constant on `[t0 + %d, E]`. Margins per slice (ps): %s. -/") % (
        lname(lg["out"]), lname(C), len(crow), len(senders), C, KA, KA + 1, KA, Smax, aLG, " / ".join(str(m) for m in margin))
    thm = """
theorem hI%s : instOK I%s = true := by decide +kernel

%s
theorem hold%s (N : Net) (x : Beh) (hN : N.WF) (hb : Behaves (pk %d %d) N x) (hmem : ∀ g ∈ coneOf I%s, g ∈ N.gates)
    (t0 E : Nat) (hS : %d ≤ t0)
    (hC1 : ∀ t, t0 ≤ t → t ≤ t0 + %d → x %d t = true)
    (hC0 : ∀ t, t0 + %d + 1 ≤ t → t ≤ E → x %d t = false)
    (hstore : ∀ k, k < %d → ∀ r ∈ I%s.storeA k, ∀ t, t0 ≤ t → t ≤ t0 + %d → x r.gate.out t = I%s.valA r.gate.out)
    (hsender : ∀ s ∈ I%s.senders, ∃ w, ∀ t, t0 ≤ t → t ≤ t0 + %d → x s.sg.out t = w) :
    ∃ w : Bool, ∀ s, t0 + %d ≤ s → s ≤ E → x %d s = w :=
  hold2_safe I%s hI%s N x hN hb hmem t0 E hS hC1 hC0 hstore hsender
""" % (sfx, sfx, doc, sfx, KN, KD, sfx, Smax, KA, C, KA, C, NS, sfx, KA, sfx, sfx, KA, aLG, lg["out"], sfx, sfx)
    print("  hold%s: latch %s <- compute %s (%d gates, %d senders); KA %d; margins %s" % (sfx, lname(lg["out"]), lname(D), len(crow), len(senders), KA, margin))
    if min(margin) < 0: return None
    return "\n".join(body) + "\n" + thm, min(margin), lname(lg["out"])

res = []
for cand in cands:
    if len(res) >= A.top: break
    try:
        r = build(len(res), cand)
    except KeyError as e:
        print("  skipped (window source missing): %s" % e); r = None
    if r is not None: res.append(r)
if not res: sys.exit("nothing emitted")
gates = [gate_lean(gi) for gi in sorted(used)]
pcsl = ["def %s : List PinChain := %s" % (nm, t) for t, nm in sorted(pcs_defs.items(), key=lambda kv: int(kv[1][2:]))]
summary = "\n".join("- `hold_%d`: latch `%s`, margin %d ps." % (i, r[2], r[1]) for i, r in enumerate(res))
hdr = """import Formal.Band.HoldRace2

/-!
# %s -- GENERATED by formal/tools-A/race/lean_holdrace2.py (shard A)

%s

**Problem, plainly.** Research's rule H on this route's tightest link latches whose data comes through a compute:
when the stage's controller falls, the latch closes; each sender releases its next value only after the ack walk lets
its controller rise. Delays: the band-rewritten net, every corner (%d slices), scatter %d/%d.

**Proved** (each `hold_*` from `HoldRace2.hold2_safe` and its `hI_*` by `decide +kernel`; statements in the
docstrings):
%s

**Not covered:** the other latches; the premises (the stage's controller waveform, the senders' controllers at 0 and
their latches constant before the fall); that `coneOf` is the route's net (net.json; untrusted).
-/

namespace %s
open Formal.Target Formal.Timing.SpecChain Formal.Band.TabTree Formal.Band.TabMem Formal.Band.TabStable Formal.Band.HoldRace2
""" % (A.ns, A.desc, NS, KN, KD, summary, A.ns)
open(A.out, "w").write(hdr + "\n" + "\n".join(gates) + "\n\n" + "\n".join(pcsl) + "\n\n" +
                       "\n\n".join(r[0] for r in res) + "\nend %s\n" % A.ns)
print("wrote %s: %d latches, %d gates" % (A.out, len(res), len(used)))
