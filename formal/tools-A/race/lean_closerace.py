#!/usr/bin/env python3
"""tools-A/race/lean_closerace.py MDIR CTL U --out FILE --ns NAME [--kappa KN/KD] [--slices N] [--desc TEXT] [--top N]
(shard A, 2026-11-29; UNTRUSTED extraction: Lean checks everything it emits)

Emits Lean instances of Formal.Band.CloseRace.close_safe: link stage C (controller CTL) captures, before it closes,
the data its upstream U launched (research's rule I; capclose.py's bound). Three forcing tables (TabMem):
  walk 1 (values 0): after U rises, C stays 0 -- through the joins and the delay line;
  walk 2: after C rises, U stays 1 -- C's acknowledge reaching U (a branch's other side: premise root at 0);
  walk 3 (values 1): after U falls, C stays 1 -- a delay line's fast fall (conjunctions), a branch's condition: premise
  root at 1.
Joins are crossed (storage rows: premise at their walk value before that walk's event); other link controllers never.
Data: the cone of one latch's data pin back to storage (U's latches from U's rise plus their enable delay, the other
latches from U's rise: premise, constant until E). Every latch of C is tried; the --top N tightest are emitted."""
import argparse, json, re, sys, itertools
ap = argparse.ArgumentParser()
ap.add_argument("mdir"); ap.add_argument("ctl"); ap.add_argument("ups")
ap.add_argument("--out", required=True); ap.add_argument("--ns", required=True)
ap.add_argument("--desc", default=""); ap.add_argument("--kappa", default="1/20"); ap.add_argument("--slices", type=int, default=4)
ap.add_argument("--top", type=int, default=1)
ap.add_argument("--force", action="store_true", help="CONTROL: emit a negative-margin table with `instOK = false` proved")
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
ctls = [g["out"] for g in G if g["kind"] in ("lut5", "lut6") and ".ctl." in cellof(g) and g["out"] in storage]
Cs = [u for u in ctls if lname(u).startswith(A.ctl)]; Us = [u for u in ctls if lname(u).startswith(A.ups)]
if len(Cs) != 1 or len(Us) != 1: sys.exit("CTL matches %d, U matches %d" % (len(Cs), len(Us)))
CN, UN = Cs[0], Us[0]
BR = re.compile(r"ucond_br\d+\.(u\$LUT[56]|uack)$")
BR3 = re.compile(r"(ucond_br\d+\.(u\$LUT[56]|uack)|umux\d+\.uj\d+)$")   # walk 3: also a mux arm's select value held
MUXRE = re.compile(r"(umux\d+\.uor|ucontrol_merge\d+\.u[\w.$\[\]]*|umerge\d+\.u[\w.$\[\]]*)$")   # walk 1: the other arm / input idle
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

W1 = build_walk(CN, 0, UN, 0, 0, False, MUXRE)
W2 = build_walk(UN, 1, CN, 0, 0, True)
W3 = build_walk(CN, 1, UN, 1, (0, 1), True, BR3)
for nm, w in (("walk 1", W1), ("walk 2", W2), ("walk 3", W3)):
    if w is None: sys.exit("NOT TIED: %s" % nm)
    print("%s: %.0f ps at corner 0 (min), %d rows, premise roots %s" % (nm, w[0], len(w[1]), {lname(u): b for u, b in w[2].items()}))

# ---- windows per slice ------------------------------------------------------------------------------------------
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
def premise_x(w):
    """the largest pin delay from a premise root or a constant: the launch root's window starts after it"""
    t, rows, prem, consts = w
    return max([Up(k, gi, pcs, j) for k in range(NS) for (gi, pcs, ps, f, v) in rows.values() for j in ps
                if pcs[j][0] in prem or pcs[j][0] in consts] + [0])
X3 = premise_x(W3)
KA1, PB1 = fit(W1, UN, CN); KA2, PB2 = fit(W2, CN, UN); KA3, PB3 = fit(W3, UN, CN, X3)
if X3 > KA1 + 1: X3 = KA1 + 1; KA3, PB3 = fit(W3, UN, CN, X3)
sl1 = [walk_windows(W1, UN, k, KA1, PB1) for k in range(NS)]
sl2 = [walk_windows(W2, CN, k, KA2, PB2) for k in range(NS)]
sl3 = [walk_windows(W3, UN, k, KA3, PB3, X3) for k in range(NS)]
b1 = [sl1[k][CN][1] for k in range(NS)]
deficit = max(KA2 - b1[k] for k in range(NS))
if deficit > 0:   # walk 2's quiet window must start after t0: lengthen walk 1's (U low for longer before it rises)
    KA1 += deficit; sl1 = [walk_windows(W1, UN, k, KA1, PB1) for k in range(NS)]; b1 = [sl1[k][CN][1] for k in range(NS)]
    if X3 > KA1 + 1: X3 = KA1 + 1
b2 = [sl2[k][UN][1] for k in range(NS)]; b3 = [sl3[k][CN][1] for k in range(NS)]
print("KA %d / %d / %d (U root of walk 3 from %d: U high >= %d ps); b1 %s, b2 %s, b3 %s" % (KA1, KA2, KA3, X3, KA3 - X3 + 1, b1, b2, b3))

# ---- the latches of C and their data cones ---------------------------------------------------------------------------
def latch_shape(gi):
    g = G[gi]; pcs = pcs_of(gi); cp = cpins(gi); fb = fbpins(gi)
    ep = [p for p in range(len(g["ins"])) if pcs[p][0] == CN]
    if len(ep) != 1 or len(fb) != 1: return None
    ep = ep[0]; k = len(g["ins"]); init = int(g["init"])
    def reads(q):
        for a in range(1 << k):
            if not ((a >> ep) & 1) or any(((a >> i) & 1) != v for i, v in cp.items()): continue
            if ((init >> a) & 1) != ((init >> (a ^ (1 << q))) & 1): return True
        return False
    data = [q for q in range(k) if q != ep and q not in fb and q not in cp and reads(q)]
    if len(data) != 1: return None
    d = data[0]
    for pdv in (0, 1):
        good = True
        for a in range(1 << k):
            if any(((a >> i) & 1) != v for i, v in cp.items()): continue
            if (a >> ep) & 1:
                if ((init >> a) & 1) != (((a >> d) & 1) ^ pdv): good = False; break
            elif ((init >> a) & 1) != ((a >> fb[0]) & 1): good = False; break
        if good: return ep, d, fb[0], pdv, cp
    return None
latU = {}
for gi, g in enumerate(G):
    if g["kind"] in ("lut5", "lut6") and ".lat." in cellof(g) and g["out"] in storage:
        pcs = pcs_of(gi); ep = [p for p in range(len(g["ins"])) if pcs[p][0] == UN]
        if len(ep) == 1: latU[g["out"]] = (gi, pcs, ep[0])
def cone(u0):
    isl, roots, consts, stk = set(), set(), set(), [u0]
    while stk:
        u = stk.pop()
        if u in isl or u in roots or u in consts: continue
        gi = drv.get(u)
        if gi is None or u in env: roots.add(u); continue
        g = G[gi]
        if g["kind"] in ("pip", "hop"): stk.append(g["ins"][0]); continue
        if g["kind"] == "const": consts.add(u); continue
        if u in storage: roots.add(u); continue
        if g["kind"] not in ("lut5", "lut6", "carry", "muxf"): return None
        isl.add(u); stk.extend(g["ins"])
        if len(isl) > 600: return None
    return isl, roots, consts
dL = max(Up(k, gi, pcs, ep) for (gi, pcs, ep) in latU.values() for k in range(NS)) if latU else 0
def data_side(gi):
    sh = latch_shape(gi)
    if sh is None: return None
    ep, d, lj, pd, cp = sh
    pcs = pcs_of(gi); D = pcs[d][0]
    co = cone(D)
    if co is None: return None
    isl, roots, consts = co
    def dLr(r):   # this upstream latch's own enable-to-output delay (the slowest slice)
        gi2, pcs2, ep2 = latU[r]; return max(Up(k, gi2, pcs2, ep2) for k in range(NS))
    rao = {r: (KA1 + 1 + dLr(r) if r in latU else KA1 + 1) for r in roots}
    crow = {}
    for u in isl:
        gu = drv[u]; g = G[gu]; pc = pcs_of(gu); ss, ks = [], []
        for j in range(len(g["ins"])):
            s = pc[j][0]
            if s in consts: ks.append((j, bool(int(G[drv[s]]["init"]) & 1))); continue
            ss.append(j)
        crow[u] = (gu, pc, ss, ks)
    rk = {}
    def rank(u):
        if u in rk: return rk[u]
        if u not in crow: return 0
        rk[u] = -1; gu, pc, ss, ks = crow[u]
        r = 1 + max([rank(pc[j][0]) for j in ss] + [0]); rk[u] = r; return r
    for u in crow: rank(u)
    if any(v < 0 for v in rk.values()): return None
    sl = []
    for k in range(NS):
        ao = dict(rao); ao.update({c2: 0 for c2 in consts})
        for u in sorted(crow, key=lambda u: rk[u]):
            gu, pc, ss, ks = crow[u]
            ao[u] = max([ao[pc[j][0]] + Up(k, gu, pc, j) for j in ss] + [ao[pc[j][0]] + Up(k, gu, pc, j) for j, _ in ks] + [0])
        sl.append(ao)
    return (ep, d, lj, pd, cp, D, crow, rk, roots, rao, consts, sl)
def latch_nums(gi, ds):
    ep, d, lj, pd, cp, D, crow, rk, roots, rao, consts, sl = ds
    pcs = pcs_of(gi); out = []
    for k in range(NS):
        hi = lambda i: Up(k, gi, pcs, i); lo = lambda i: Lp(k, gi, pcs, i)
        aA = max(0, lo(ep) - hi(lj)); aM = max(0, hi(lj) - lo(ep)); We = hi(ep) - lo(ep) + hi(lj); Wd = max(0, hi(d) - lo(ep) + hi(lj))
        Hh = max(hi(i) for i in range(len(G[gi]["ins"])))
        aoD = sl[k][D] if D in crow else rao.get(D, 0)
        R = b1[k] + 1 + (b2[k] - KA2) + (b3[k] - KA3)
        out.append(dict(aA=aA, aM=aM, We=We, Wd=Wd, Hh=Hh, aoD=aoD, margin=min(R - (aoD + Wd), (b2[k] - KA2) + (b3[k] - KA3) - We)))
    return out
cands = []
for gi, g in enumerate(G):
    if g["kind"] not in ("lut5", "lut6") or ".lat." not in cellof(g) or g["out"] not in storage: continue
    if not any(through(u) == CN for u in g["ins"]): continue
    ds = data_side(gi)
    if ds is None: print("  latch %s: shape / cone not handled" % lname(g["out"])); continue
    nums = latch_nums(gi, ds)
    cands.append((min(n["margin"] for n in nums), gi, ds, nums))
cands.sort(key=lambda c: c[0])
print("latches tried %d; margins min %s max %s" % (len(cands), cands[0][0] if cands else "-", cands[-1][0] if cands else "-"))
if not cands: sys.exit("NOT EMITTED: no candidate latch")
if cands[0][0] < 0 and not A.force: sys.exit("NOT EMITTED: negative margin")

# ---- emit ---------------------------------------------------------------------------------------------------------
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
                  {p_ for p_, b in prem.items() if b == 1} | ({src} if (src == UN and w is not W1 and w is not W2) else set()))
    return out, roots, ones
res = []
for i, (m, gi, ds, nums) in enumerate(cands[:A.top]):
    ep, d, lj, pd, cp, D, crow, rk, roots, rao, consts, sl = ds
    pcs = pcs_of(gi)
    r1, ro1, on1 = walk_lean(W1, sl1, KA1, PB1, UN)
    r2, ro2, on2 = walk_lean(W2, sl2, KA2, PB2, CN)
    r3, ro3, on3 = walk_lean(W3, sl3, KA3, PB3, UN, X3)
    if UN not in on3: on3 = sorted(set(on3) | {UN})
    zeros1 = sorted(p_ for p_, b in W1[2].items() if b == 0)
    if any(b != 0 for b in W1[2].values()): sys.exit("REFUSED: walk 1 premise at 1")
    zeros2 = sorted(p_ for p_, b in W2[2].items() if b == 0)
    highs3 = sorted(p_ for p_, b in W3[2].items() if b == 1); zeros3 = sorted(p_ for p_, b in W3[2].items() if b == 0)
    rowsS = []
    for k in range(NS):
        rs = ["{ gate := %s, pcs := [], ss := [], ks := [], ao := 0, rk := 0 }" % gref(drv[c2]) for c2 in sorted(consts)]
        for u in sorted(crow, key=lambda u: rk[u]):
            gu, pc, ss, ks = crow[u]
            rs.append("{ gate := %s, pcs := %s, ss := %s, ks := [%s], ao := %d, rk := %d }" % (
                gref(gu), pcs_ref(pc), ss, ", ".join("(%d, %s)" % (j, bl(b)) for j, b in ks), sl[k][u], rk[u]))
        rowsS.append("[" + ",\n      ".join(rs) + "]")
    rootsS = ["{ node := %d, val := none, ao := %d }" % (r, rao[r]) for r in sorted(roots)]
    held = sorted(cp.items()); lconst = sorted({drv[pcs[j][0]] for j in cp})
    allg = [r_[0] for w in (W1, W2, W3) for r_ in w[1].values()] + [crow[u][0] for u in crow]
    Smax = max([2 * cStartN(g2, pcs_of(g2)) for g2 in allg] + [2 * cStartN(gi, pcs), 0])
    HhG = max([n["Hh"] for n in nums] + [PB2 - KA2, PB3 - KA3, (PB1 - KA1) if W1[2] else 0, 0])
    aAG = max(n["aA"] for n in nums)
    body = ["def I_%d : CRInst where" % i, "  kn := %d" % KN, "  kd := %d" % KD, "  n := %d" % NS, "  nU := %d" % UN, "  nC := %d" % CN,
            "  rows1 := [" + ",\n    ".join(r1) + "]", "  roots1 := [" + ", ".join(ro1) + "]", "  ones1 := %s" % on1] + (["  zeros1 := %s" % zeros1] if zeros1 else []) + ["  KA1 := %d" % KA1,
            "  rows2 := [" + ",\n    ".join(r2) + "]", "  roots2 := [" + ", ".join(ro2) + "]", "  ones2 := %s" % on2,
            "  zeros2 := %s" % zeros2, "  KA2 := %d" % KA2,
            "  rows3 := [" + ",\n    ".join(r3) + "]", "  roots3 := [" + ", ".join(ro3) + "]", "  ones3 := %s" % on3,
            "  highs3 := %s" % highs3, "  zeros3 := %s" % zeros3, "  KA3 := %d" % KA3, "  UX3 := %d" % X3,
            "  rowsS := [" + ",\n    ".join(rowsS) + "]", "  rootsS := [" + ",\n    ".join(rootsS) + "]", "  nD := %d" % D,
            "  lg := %s" % gref(gi), "  lpcs := %s" % pcs_ref(pcs), "  le := %d" % ep, "  ld := %d" % d, "  lj := %d" % lj,
            "  pe := false", "  pd := %s" % bl(pd), "  held := [%s]" % ", ".join("(%d, %s)" % (j, bl(v)) for j, v in held),
            "  lconst := [%s]" % ", ".join(gref(c2) for c2 in lconst), "  Smax := %d" % Smax,
            "  We := %s" % [n["We"] for n in nums], "  Wd := %s" % [n["Wd"] for n in nums], "  Hh := %s" % [n["Hh"] for n in nums],
            "  aA := %s" % [n["aA"] for n in nums], "  aM := %s" % [n["aM"] for n in nums], "  aAG := %d" % aAG, "  HhG := %d" % HhG]
    doc = ("/-- **Capture before close**, latch `%s` of stage `%s` (node %d) from `%s` (node %d), %d slices, kappa %d/%d: "
           "if the four-phase waveform holds (U rises at `t0 + %d + 1`, then C rises at `τC`, U falls at `τU` at least %d ps after its rise, C falls at `τF`), "
           "the walks' storage gates hold their walk values before each event, the premise roots hold on their own windows (%s at 0 in walk 1; %s at 0 in walk 2; %s at 1 and "
           "%s at 0 in walk 3), the data sources are constant from their settle times, `%d <= t0` and `τF + %d <= E`, "
           "then the latch shows one value on `[τF + %d, E]`. Margins per slice (ps): %s. -/") % (
           lname(G[gi]["out"]), lname(CN), CN, lname(UN), UN, NS, KN, KD, KA1, KA3 - X3 + 1, [lname(z) for z in zeros1] or "none", [lname(z) for z in zeros2] or "none",
           [lname(h) for h in highs3] or "none", [lname(z) for z in zeros3] or "none", Smax, HhG, aAG, " / ".join(str(n["margin"]) for n in nums))
    thm = """
theorem hI_@i@ : instOK @I@ = true := by decide +kernel

@doc@
theorem capture_@i@ (N : Net) (x : Beh) (hN : N.WF) (hb : Behaves (pk @KN@ @KD@) N x) (hmem : ∀ g ∈ coneOf @I@, g ∈ N.gates)
    (t0 τC τU τF E : Nat) (hS : @I@.Smax ≤ t0)
    (hU0 : ∀ t, t0 ≤ t → t ≤ t0 + @I@.KA1 → x @I@.nU t = false)
    (hU1 : ∀ t, t0 + @I@.KA1 + 1 ≤ t → t < τU → x @I@.nU t = true) (hUf : x @I@.nU τU = false)
    (hC0 : ∀ t, t0 ≤ t → t < τC → x @I@.nC t = false) (hCr : x @I@.nC τC = true)
    (hC1 : ∀ t, τC ≤ t → t < τF → x @I@.nC t = true) (hCf : ∀ t, τF ≤ t → t ≤ E → x @I@.nC t = false)
    (hord : t0 + @I@.KA1 + 1 ≤ τC ∧ τC < τU ∧ τU < τF)
    (hst1 : ∀ k, k < @I@.n → ∀ r ∈ @I@.store1 k, ∀ t, t0 ≤ t → t ≤ t0 + @I@.KA1 → x r.gate.out t = @I@.val1 r.gate.out)
    (hst2 : ∀ k, k < @I@.n → ∀ r ∈ @I@.store2 k, ∀ f, r.fb = some f → ∀ t, τC + r.ao ≤ t + r.U (@I@.bd k) f + @I@.KA2 + 1 →
      t + @I@.KA2 + 1 < τC + r.ao → x r.gate.out t = @I@.val2 r.gate.out)
    (hst3 : ∀ k, k < @I@.n → ∀ r ∈ @I@.store3 k, ∀ f, r.fb = some f → ∀ t, τU + r.ao ≤ t + r.U (@I@.bd k) f + @I@.KA3 + 1 →
      t + @I@.KA3 + 1 < τU + r.ao → x r.gate.out t = @I@.val3 r.gate.out)
    (hUlong : t0 + @I@.KA1 + @I@.KA3 + 2 ≤ τU + @I@.UX3)
    (hz1 : ∀ q ∈ @I@.roots1, @I@.zeros1.contains q.node = true → ∀ t, t0 + q.ao ≤ t → t ≤ t0 + q.bo → x q.node t = false)
    (hz2 : ∀ q ∈ @I@.roots2, @I@.zeros2.contains q.node = true → ∀ t, τC + q.ao ≤ t + @I@.KA2 + 1 →
      t + @I@.KA2 + 1 ≤ τC + q.bo → x q.node t = false)
    (hh3 : ∀ q ∈ @I@.roots3, @I@.highs3.contains q.node = true → ∀ t, τU + q.ao ≤ t + @I@.KA3 + 1 →
      t + @I@.KA3 + 1 ≤ τU + q.bo → x q.node t = true)
    (hz3 : ∀ q ∈ @I@.roots3, @I@.zeros3.contains q.node = true → ∀ t, τU + q.ao ≤ t + @I@.KA3 + 1 →
      t + @I@.KA3 + 1 ≤ τU + q.bo → x q.node t = false)
    (hstab : ∀ q ∈ @I@.rootsS, ∃ v, ∀ t, t0 + q.ao ≤ t → t ≤ E → x q.node t = v)
    (hE : τF + @I@.HhG ≤ E) :
    ∃ v : Bool, ∀ s, τF + @I@.aAG ≤ s → s ≤ E → x @I@.lg.out s = v :=
  close_safe @I@ hI_@i@ N x hN hb hmem t0 τC τU τF E hS hU0 hU1 hUf hC0 hCr hC1 hCf hord hst1 hst2 hst3 hUlong hz1 hz2 hh3 hz3 hstab hE
""".replace("@I@", "I_%d" % i).replace("@i@", str(i)).replace("@KN@", str(KN)).replace("@KD@", str(KD)).replace("@doc@", doc)
    autoU = all(KA1 + KA3 + 1 <= b1[k] + (b2[k] - KA2) + X3 for k in range(NS))
    if autoU:   # walks 1 and 2 keep U high long enough: the U-high premise is derived (close_safe_a / _ma)
        thm = thm.replace("    (hUlong : t0 + I_%d.KA1 + I_%d.KA3 + 2 ≤ τU + I_%d.UX3)\n" % (i, i, i), "")
        thm = thm.replace(" hUlong ", " hA_%d " % i).replace("close_safe I_%d" % i, "close_safe_a I_%d" % i)
        thm = thm.replace("theorem hI_%d : instOK I_%d = true := by decide +kernel\n" % (i, i),
                          "theorem hI_%d : instOK I_%d = true := by decide +kernel\n\ntheorem hA_%d : autoU I_%d = true := by decide +kernel\n" % (i, i, i, i))
        thm = thm.replace("U falls at `τU` at least %d ps after its rise" % (KA3 - X3 + 1), "U falls at `τU`; U's high time is derived, not assumed")
    if zeros1:
        thm = thm.replace("instOK I_%d = true" % i, "instOKm I_%d = true" % i).replace("close_safe I_%d" % i, "close_safe_m I_%d" % i).replace("close_safe_a I_%d" % i, "close_safe_ma I_%d" % i)
    else:
        thm = thm.replace("    (hz1 : ∀ q ∈ I_%d.roots1, I_%d.zeros1.contains q.node = true → ∀ t, t0 + q.ao ≤ t → t ≤ t0 + q.bo → x q.node t = false)\n" % (i, i), "").replace(" hz1 hz2 ", " hz2 ")
    if m < 0:
        thm = "\n/-- CONTROL (negative margin %d ps): these tables do NOT check. -/\ntheorem hI_%d_fails : instOK I_%d = false := by decide +kernel\n" % (m, i, i)
    res.append(("\n".join(body), thm, m, lname(G[gi]["out"])))
    print("== instance %d: latch %s, margin %d ps" % (i, lname(G[gi]["out"]), m))
gates = [gate_lean(g2) for g2 in sorted(used)]
pcsl = ["def %s : List PinChain := %s" % (nm, t) for t, nm in sorted(pcs_defs.items(), key=lambda kv: int(kv[1][2:]))]
summary = "\n".join("- `capture_%d`: latch `%s`, margin %d ps." % (i, r[3], r[2]) for i, r in enumerate(res))
hdr = """import Formal.Band.CloseRace

/-!
# %s -- GENERATED by formal/tools-A/race/lean_closerace.py (shard A)

%s

**Problem, plainly.** Link stage `%s` (node %d) latches data its upstream `%s` (node %d) launched; its latches are
transparent from its rise to its fall. Research's rule I: the latch must close only after its data has settled. Three
forcing tables chain the four-phase events (U rises, C rises, U falls, C falls); the data cone settles; B's
latch_close_pin gives the latch's value after the close. Delays: the band-rewritten net, every corner (%d slices),
within-die scatter %d/%d.

**Proved** (each `capture_*` from `CloseRace.close_safe` and its `hI_*` by `decide +kernel`):
%s

**Not covered:** the other latch bits; the premises (the waveform's order, the joins and stages at their values before
each event, the premise roots, the data sources settled and held); which value; that `coneOf` is the route's net.
-/

namespace %s
open Formal.Target Formal.Timing.SpecChain Formal.Band.TabTree Formal.Band.TabMem Formal.Band.TabStable Formal.Band.CloseRace
""" % (A.ns, A.desc, lname(CN), CN, lname(UN), UN, NS, KN, KD, summary, A.ns)
open(A.out, "w").write(hdr + "\n" + "\n".join(gates) + "\n\n" + "\n".join(pcsl) + "\n\n" +
                       "\n\n".join(r[0] + "\n" + r[1] for r in res) + "\nend %s\n" % A.ns)
print("wrote %s: %d instances, %d gates, margins %s ps" % (A.out, len(res), len(used), " / ".join(str(r[2]) for r in res)))
