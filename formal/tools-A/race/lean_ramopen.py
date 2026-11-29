#!/usr/bin/env python3
"""tools-A/race/lean_ramopen.py MDIR --out FILE --ns NAME [--ram-y Y] [--kappa KN/KD] [--slices N] [--desc TEXT]
(shard A, 2026-11-29, FOR-RESEARCH A81; UNTRUSTED extraction: Lean checks everything it emits)

Emits Lean instances of Formal.Band.RamOpen.open_safe -- a link stage that reads the RAM's DO directly (no capture
latch) opens only after the word has settled (the OPEN criterion of A74's update) -- for every RAMB18 of a decoded
route, its tightest link-latch bit reading DO:
  * the walk: lean_closerace.py's build_walk from the link latch's enable source (its controller, at 0: opaque) back to
    ram_clk (0): the link controller, the load's done, the arbiter, the gang's C-tree, the DCO line;
  * the data: the RAM's DO bit, a premise root holding the word from t0 + aoD (as lean_ramco.py);
  * the check (open_safe's): aoD + the data pin's max arc <= the walk's bound + the enable pin's min arc, per slice.
The margin printed per slice is that difference."""
import argparse, itertools, json, re, sys
sys.setrecursionlimit(100000)
ap = argparse.ArgumentParser()
ap.add_argument("mdir")
ap.add_argument("--out", required=True); ap.add_argument("--ns", required=True)
ap.add_argument("--desc", default=""); ap.add_argument("--kappa", default="1/20"); ap.add_argument("--slices", type=int, default=4)
ap.add_argument("--ram-y", type=float, default=None)
A = ap.parse_args()

sys.setrecursionlimit(100000)
N = json.load(open(A.mdir + "/net.json")); G = N["gates"]; names = N["nodes"]
BB = json.load(open(A.mdir + "/bnd.json")); idx = {n: i for i, n in enumerate(names)}
env = {idx[v] if isinstance(v, str) else v for v in BB["env"]}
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
def cpins(gi): g = G[gi]; return {i: constval(u) for i, u in enumerate(g["ins"]) if constval(u) is not None}
def forcesA(gi, asg, w):
    g = G[gi]; k = len(g["ins"]); init = int(g["init"])
    for a in range(1 << k):
        if all(((a >> p) & 1) == b for p, b in asg.items()) and ((init >> a) & 1) != w: return False
    return True
lerp = lambda a, b, c: a + (b - a) * c
def dmin(gi, pcs, q): return sum(lerp(e["fmin"], e["smin"], 0) for e in [G[gi]["arcs"][q]] + [G[c2]["arcs"][0] for c2 in pcs[q][1]])

# ---- a walk: the forcing DAG with the largest least-time ------------------------------------------------------------
RSTN = (idx[BB["boundary"]["rst"]] if isinstance(BB["boundary"]["rst"], str) else BB["boundary"]["rst"]) if "rst" in BB.get("boundary", {}) else None
def build_walk(target, tv, src, sv, prem_val, allow_rst, prem_re=None):
    """target holds tv after src stops holding sv. Returns (rows {node: (gi, pcs, ps, fb, val)}, premise roots
    {node: val}, consts {node: gi}) or None. Storage: joins and target only. Branch gates: one premise pin."""
    memo = {}; choice = {}
    def T(u, v, depth=0):
        key = (u, v)
        if key in memo: return memo[key]
        memo[key] = None
        if depth > 200: return None
        if u == src: memo[key] = 0.0 if v == sv else None; return memo[key]
        gi = drv.get(u)
        if gi is None or u in env: return None
        g = G[gi]
        if g["kind"] not in ("lut5", "lut6"): return None
        if u in storage and u != target and (".ctl." in cellof(g)): return None
        pcs = pcs_of(gi); cp = cpins(gi)
        fb = [i for i in range(len(g["ins"])) if pcs[i][0] == u]
        if len(fb) > 1: return None
        rst = [q for q in range(len(g["ins"])) if allow_rst and pcs[q][0] == RSTN and q not in cp and q not in fb]
        free = [q for q in range(len(g["ins"])) if q not in cp and q not in fb and q not in rst]
        base = dict(cp); base.update({f: v for f in fb}); base.update({q: 0 for q in rst})
        isbr = bool((prem_re or BR).search(cellof(g)))
        best = None
        sets = [((q, b),) for q in free for b in (0, 1)] + [((q, b), (p, d)) for q, p in itertools.combinations(free, 2) for b in (0, 1) for d in (0, 1)]
        for S in sets:
            asg = dict(base); asg.update({q: b for q, b in S})
            if not forcesA(gi, asg, v): continue
            if len(S) == 2 and any(forcesA(gi, {**base, q: b}, v) for q, b in S): continue
            ts = []; prem = None; ok = True
            for q, b in S:
                r = T(pcs[q][0], b, depth + 1)
                if r is None:
                    if isbr and len(S) == 2 and prem is None and prem_val is not None and (b == prem_val or (isinstance(prem_val, tuple) and b in prem_val)):
                        prem = (q, b); continue
                    ok = False; break
                ts.append(r + dmin(gi, pcs, q))
            if not ok or not ts: continue
            t = min(ts)
            if best is None or t > best[0]: best = (t, S, prem)
        if best is None: return None
        choice[key] = (gi, pcs, best[1], fb[0] if fb else None, best[2], rst)
        memo[key] = best[0]; return best[0]
    t = T(target, tv)
    if t is None: return None
    rows, prem, consts = {}, {}, {}
    st = [(target, tv)]
    while st:
        u, v = st.pop()
        if u == src: continue
        if u in rows:
            if rows[u][4] != v: sys.exit("REFUSED: node %s needed at both values in one walk" % lname(u))
            continue
        gi, pcs, S, f, pr, rst = choice[(u, v)]
        cpq = [q for q in cpins(gi) if q != f]
        rows[u] = (gi, pcs, sorted(set([q for q, b in S] + rst + cpq)), f, v)
        for q in rst: prem[RSTN] = 0
        for q, b in S:
            s = pcs[q][0]
            if pr is not None and q == pr[0]:
                if prem.get(s, b) != b: sys.exit("REFUSED: premise root %s at both values" % lname(s))
                prem[s] = b; continue
            if s == src: continue
            if (s, b) not in choice: return None
            st.append((s, b))
    for u, (gi, pcs, ps, f, v) in rows.items():
        for j in ps:
            s = pcs[j][0]
            if s in drv and G[drv[s]]["kind"] == "const": consts[s] = drv[s]
    return t, rows, prem, consts

def lo_k(k, e): return ((KD - KN) * (NS * e["fmin"] + k * (e["smin"] - e["fmin"]))) // (KD * NS)
def hi_k(k, e): return ((KD + KN) * (NS * e["fmax"] + (k + 1) * (e["smax"] - e["fmax"])) + KD * NS - 1) // (KD * NS)
def pin_arcs(gi, pcs, j): return [G[gi]["arcs"][j]] + [G[c2]["arcs"][0] for c2 in pcs[j][1]]
def Lp(k, gi, pcs, j): return sum(lo_k(k, e) for e in pin_arcs(gi, pcs, j))
def Up(k, gi, pcs, j): return sum(hi_k(k, e) for e in pin_arcs(gi, pcs, j))
def stN(gi): return max([e["smax"] for e in G[gi]["arcs"]] + [0])
def chainN(cs_): return sum(stN(c2) + G[c2]["arcs"][0]["smax"] for c2 in cs_)
def cStartN(gi, pcs): return stN(gi) + sum(chainN(pcs[i][1]) + G[gi]["arcs"][i]["smax"] for i in range(len(G[gi]["ins"])))
def walk_windows(w, src, k, KA, PB, X=0):
    t, rows, prem, consts = w
    ao = {src: X}; bo = {src: KA}
    for p_ in prem: ao[p_] = 0; bo[p_] = PB
    for c2 in consts: ao[c2] = 0; bo[c2] = BIG
    order = []; seen = set()
    def visit(u):
        if u in seen or u not in rows: return
        seen.add(u)
        gi, pcs, ps, f, v = rows[u]
        for j in ps: visit(pcs[j][0])
        order.append(u)
    for u in rows: visit(u)
    res = {}
    for i, u in enumerate(order):
        gi, pcs, ps, f, v = rows[u]
        a = max(ao[pcs[j][0]] + Up(k, gi, pcs, j) for j in ps)
        if f is not None: a = max(a, Up(k, gi, pcs, f))
        b = min(bo[pcs[j][0]] + Lp(k, gi, pcs, j) for j in ps)
        ao[u] = a; bo[u] = b; res[u] = (a, b, i + 1)
    return res
def fit(w, src, target, X=0):
    """KA (storage ao and the target's ao fit) and PB (premise roots' window end) for one walk"""
    KA = X
    for _ in range(4):
        need = 0
        for k in range(NS):
            res = walk_windows(w, src, k, KA, BIG, X)
            need = max([need, res[target][0]] + [res[u][0] for u in res if w[1][u][3] is not None])
        if need <= KA: break
        KA = need
    PB = max(max(r[1] for r in walk_windows(w, src, k, KA, BIG, X).values()) for k in range(NS))
    return KA, PB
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
bl = lambda b: "true" if b else "false"
def walk_lean(w, sl, KA, PB, src, X=0):
    t, rows, prem, consts = w
    out = []
    for k in range(NS):
        rs = ["{ gate := %s, pcs := [], ps := [], fb := none, ao := 0, bo := %d, rk := 0 }" % (gref(cg), BIG) for c2, cg in sorted(consts.items())]
        for u in sorted(sl[k], key=lambda u: sl[k][u][2]):
            gi, pcs, ps, f, v = rows[u]; a, b, r = sl[k][u]
            rs.append("{ gate := %s, pcs := %s, ps := %s, fb := %s, ao := %d, bo := %d, rk := %d }" % (
                gref(gi), pcs_ref(pcs), ps, "none" if f is None else "some %d" % f, a, b, r))
        out.append("[" + ",\n      ".join(rs) + "]")
    def tight(p_):
        """a premise root's window: from the latest start to the earliest end its reading rows allow (every slice)"""
        aos, bos = [], []
        for k in range(NS):
            for u, (gi, pcs, ps, f, v) in rows.items():
                for j in ps:
                    if pcs[j][0] == p_:
                        a, b, r_ = sl[k][u]; aos.append(a - Up(k, gi, pcs, j)); bos.append(b - Lp(k, gi, pcs, j))
        ao = max(0, min(aos)) if aos else 0; bo = max([ao] + bos)
        return ao, bo
    roots = ["{ node := %d, ao := %d, bo := %d }" % (src, X, KA)] + ["{ node := %d, ao := %d, bo := %d }" % ((p_,) + tight(p_)) for p_ in sorted(prem)]
    ones = sorted({u for u, r in rows.items() if r[4] == 1} | {c2 for c2, cg in consts.items() if int(G[cg]["init"]) & 1} |
                  {p_ for p_, b in prem.items() if b == 1})
    return out, roots, ones
res = []


BR = re.compile(r"(?!x)x")   # no branch premise on these walks (they run from a link controller back to ram_clk)
# ---- the RAMs, ram_clk, the link latches reading DO ------------------------------------------------------------------
rams = {}
for gi, g in enumerate(G):
    if g["kind"] == "ram":
        rams.setdefault(g["ram"]["site"], []).append(gi)
if not rams: sys.exit("NOT EMITTED: no RAMB18")
cons = {}
for gi, g in enumerate(G):
    for p_, u in enumerate(g["ins"]): cons.setdefault(u, []).append((gi, p_))
def lut_readers(u):
    out, st = [], [u]
    while st:
        v = st.pop()
        for gi, p_ in cons.get(v, []):
            if G[gi]["kind"] in ("pip", "hop"): st.append(G[gi]["out"])
            elif G[gi]["kind"] in ("lut5", "lut6"): out.append((gi, p_))
    return out
def latch_shape(gi, dsrc):
    g = G[gi]; pcs = pcs_of(gi); cp = cpins(gi); fb = fbpins(gi)
    if len(fb) != 1: return None
    ds = [q for q in range(len(g["ins"])) if pcs[q][0] == dsrc]
    if len(ds) != 1: return None
    d = ds[0]; k = len(g["ins"]); init = int(g["init"])
    for ep in range(k):
        if ep == d or ep in fb or ep in cp: continue
        for pe in (0, 1):
            for pdv in (0, 1):
                good = True
                for a in range(1 << k):
                    if any(((a >> i) & 1) != v for i, v in cp.items()): continue
                    if ((a >> ep) & 1) ^ pe:
                        if ((init >> a) & 1) != (((a >> d) & 1) ^ pdv): good = False; break
                    elif ((init >> a) & 1) != ((a >> fb[0]) & 1): good = False; break
                if good: return ep, d, fb[0], pe, pdv, cp
    return None
def route_hi(k, u, target):
    t, acc = target, 0
    for _ in range(400):
        if t == u: return acc
        gi = drv.get(t)
        if gi is None or G[gi]["kind"] not in ("pip", "hop"): return None
        acc += hi_k(k, G[gi]["arcs"][0]); t = G[gi]["ins"][0]
    return None
res = []; used = set(); pcs_defs = {}; summary_rows = []
for site, gis in sorted(rams.items()):
    clkpin = G[gis[0]]["ins"][0]; C = through(clkpin)
    cands = []
    for rgi in gis:
        DO = G[rgi]["out"]
        for (lg, p_) in lut_readers(DO):
            if G[lg]["out"] not in storage or ".lat." not in cellof(G[lg]) or ".ucap." in cellof(G[lg]): continue
            sh = latch_shape(lg, DO)
            if sh is None or sh[3] != 0: continue     # open_safe: the enable reads 1 when open
            ep, d, lj, pe, pd, cp = sh
            cands.append((rgi, lg, ep, d, pcs_of(lg)[ep][0]))
    if not cands:
        summary_rows.append("- %s: no link latch reads its DO bits directly: nothing to prove here" % site); continue
    walks = {}; best = None
    for (rgi, lg, ep, d, nE) in cands:
        if nE not in walks:
            W = build_walk(nE, 0, C, 0, 0, False, None)
            if W is None: walks[nE] = None; continue
            KA, PB = fit(W, C, nE)
            sl = [walk_windows(W, C, k, KA, PB) for k in range(NS)]
            walks[nE] = (W, KA, PB, sl)
        wk = walks[nE]
        if wk is None: continue
        W, KA, PB, sl = wk
        if any(W[1][u][4] == 1 for u in W[1] if W[1][u][3] is not None): continue   # storage rows must be 0
        rarc = G[rgi]["arcs"][0] if A.ram_y is None else {k_: round(585 + A.ram_y * 1869) for k_ in ("fmin", "fmax", "smin", "smax")}
        aoD = KA + 1 + max((route_hi(k, C, clkpin) or 0) + hi_k(k, rarc) for k in range(NS))
        pcs = pcs_of(lg)
        margins = [sl[k][nE][1] + Lp(k, lg, pcs, ep) - (aoD + Up(k, lg, pcs, d)) for k in range(NS)]
        m = min(margins)
        if best is None or m < best[0]: best = (m, rgi, lg, ep, d, nE, W, KA, PB, sl, aoD, margins)
    if best is None:
        summary_rows.append("- %s: the walk from the link latch's enable to ram_clk does not tie: not emitted" % site); continue
    m, rgi, lg, ep, d, nE, W, KA, PB, sl, aoD, margins = best
    if m < 0:
        summary_rows.append("- %s: latch `%s` (%s): negative margin %d ps: not emitted" % (site, lname(G[lg]["out"]), G[rgi]["name"], m)); continue
    i = len(res); pcs = pcs_of(lg)
    rr, ro, on = walk_lean(W, sl, KA, PB, C)
    zeros = sorted(p_ for p_, bb in W[2].items() if bb == 0)
    if any(bb != 0 for bb in W[2].values()): summary_rows.append("- %s: a premise root at 1: not emitted" % site); continue
    zw = [tuple(map(int, re.search(r"ao := (\d+), bo := (\d+)", r_).groups())) for r_ in ro[1:]]
    aoZ = min([a for a, b in zw] + [0]) if zw else 0; Ez = max([b for a, b in zw] + [0]) if zw else 0
    allg = [r_[0] for r_ in W[1].values()]
    Smax = max([2 * cStartN(g2, pcs_of(g2)) for g2 in allg] + [2 * cStartN(lg, pcs), 0])
    Tlo = max(sl[k][nE][0] + Up(k, lg, pcs, ep) for k in range(NS))
    body = ["def I_%d : ROInst where" % i, "  kn := %d" % KN, "  kd := %d" % KD, "  n := %d" % NS,
            "  sg := %s" % gref(lg), "  spcs := %s" % pcs_ref(pcs), "  pr := %d" % ep, "  pc := %d" % d,
            "  rowsR := [" + ",\n    ".join(rr) + "]", "  rootsR := [" + ", ".join(ro) + "]", "  onesR := %s" % on,
            "  nLaunch := %d" % C, "  KA := %d" % KA, "  zerosR := %s" % zeros, "  aoZ := %d" % aoZ, "  Ez := %d" % Ez,
            "  aoD := %d" % aoD, "  Smax := %d" % Smax, "  Tlo := %d" % Tlo]
    co = ("SLOW_MAX" if A.ram_y is None else "band position %g" % A.ram_y)
    doc = ("/-- **The link latch opens only after the RAM's word has settled**: %s bit %s, latch `%s`, enable `%s` (node %d), "
           "%d slices, kappa %d/%d. If ram_clk (node %d) is 0 on `[t0, t0 + %d]`, the walk's storage gates are 0 there, the "
           "premise roots (%s) are 0 on their window, DO (node %d) shows `v` on `[t0 + %d, E]` (CLK -> DO at %s) and `%d <= t0`, "
           "then whenever the latch reads its enable as 1 in `[t0 + %d, E]` it reads its data pin as `v`. Margins per slice "
           "(ps): %s. -/") % (site, G[rgi]["name"].split(".")[-1], lname(G[lg]["out"]), lname(nE), nE, NS, KN, KD, C, KA,
           [lname(z) for z in zeros] or "none", G[rgi]["out"], aoD, co, Smax, Tlo, " / ".join(str(x) for x in margins))
    thm = """
theorem hI_@i@ : instOK @I@ = true := by decide +kernel

@doc@
theorem open_@i@ (N : Net) (x : Beh) (hN : N.WF) (hb : Behaves (pk @KN@ @KD@) N x) (hmem : ∀ g ∈ coneOf @I@, g ∈ N.gates)
    (t0 E : Nat) (v : Bool) (hS : @I@.Smax ≤ t0)
    (hl0 : ∀ t, t0 ≤ t → t ≤ t0 + @I@.KA → x @I@.nLaunch t = false)
    (hstore : ∀ k, k < @I@.n → ∀ r ∈ @I@.storeR k, ∀ t, t0 ≤ t → t ≤ t0 + @I@.KA → x r.gate.out t = false)
    (hzero : ∀ u ∈ @I@.zerosR, ∀ t, t0 + @I@.aoZ ≤ t → t ≤ t0 + @I@.Ez → x u t = false)
    (hDO : ∀ t, t0 + @I@.aoD ≤ t → t ≤ E → x @I@.nCond t = v) :
    ∃ c : ℚ, 0 ≤ c ∧ c ≤ 1 ∧ ∃ F : Nat → Nat → Nat,
      (∀ t, cStart (pk @KN@ @KD@) @I@.sg @I@.spcs ≤ t →
        (∀ i, i < @I@.sg.k → F i t ≤ t ∧ SumAdm (pk @KN@ @KD@) c (pinArcs @I@.sg @I@.spcs i) (t - F i t)) ∧
        x @I@.sg.out t = @I@.sg.init.testBit (addr @I@.sg.k fun i => x (@I@.srcOf i) (F i t))) ∧
      ∀ t, t0 + @I@.Tlo ≤ t → t ≤ E → x @I@.nReq (F @I@.pr t) = true → x @I@.nCond (F @I@.pc t) = v :=
  open_safe @I@ hI_@i@ N x hN hb hmem t0 E v hS hl0 hstore hzero hDO
""".replace("@I@", "I_%d" % i).replace("@i@", str(i)).replace("@KN@", str(KN)).replace("@KD@", str(KD)).replace("@doc@", doc)
    res.append(("\n".join(body), thm, m))
    summary_rows.append("- `open_%d`: %s, %s, latch `%s`, margin %d ps (CLK -> DO at %s)." % (i, site, G[rgi]["name"].split(".")[-1], lname(G[lg]["out"]), m, co))
    print("== instance %d: %s latch %s, margin %d ps, KA %d, aoD %d" % (i, site, lname(G[lg]["out"]), m, KA, aoD))
for r in summary_rows: print(r)
if not res: sys.exit("NOT EMITTED: no instance")
gates = [gate_lean(g2) for g2 in sorted(used)]
pcsl = ["def %s : List PinChain := %s" % (nm, t) for t, nm in sorted(pcs_defs.items(), key=lambda kv: int(kv[1][2:]))]
hdr = """import Formal.Band.RamOpen

/-!
# %s -- GENERATED by formal/tools-A/race/lean_ramopen.py (shard A)

%s

**Problem, plainly.** On this route a load's word goes from the RAM straight to the consumer link's first latch,
which is opaque until its controller rises after the load's `done`. The OPEN criterion (sufficient): the word has
settled at the latch before it opens. One forcing table bounds the opening from below; the word is a premise root
(the routing to the RAM's clock pin and CLK -> DO); `SteerSettle` gives the read. Delays: the band-rewritten net,
every corner (%d slices), scatter %d/%d.

**Proved** (each `open_*` from `RamOpen.open_safe` and its `hI_*` by `decide +kernel`):
%s

**Not covered:** the other latch bits; the premises (the port and the link returned to zero before the access, the
RAM's word on DO from `t0 + aoD`: the RAM's timing, trusted); the close side; that `coneOf` is the route's net.
-/

namespace %s
open Formal.Target Formal.Timing.SpecChain Formal.Band.TabTree Formal.Band.TabMem Formal.Band.RamOpen
""" % (A.ns, A.desc, NS, KN, KD, "\n".join(summary_rows), A.ns)
open(A.out, "w").write(hdr + "\n" + "\n".join(gates) + "\n\n" + "\n".join(pcsl) + "\n\n" +
                       "\n\n".join(r[0] + "\n" + r[1] for r in res) + "\nend %s\n" % A.ns)
print("wrote %s: %d instances, %d gates, margins %s ps" % (A.out, len(res), len(used), " / ".join(str(r[2]) for r in res)))
