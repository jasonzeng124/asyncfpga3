#!/usr/bin/env python3
"""tools-A/race/lean_holdrace.py MDIR --out FILE --ns NAME [--kappa KN/KD] [--slices N] [--top N] [--desc TEXT]
(shard A, 2026-11-29; UNTRUSTED extraction: Lean checks everything it emits)

Emits Lean instances of Formal.Band.HoldRace.hold_safe (research's rule H) for the link latches of a decoded route
whose data source is a sender latch S tied to the stage's controller C by holdsafe.py's walk: C is 1 until A, the
ack walk (combinational gates, each forced by one pin) holds the sender's controller C' at 0 (a C-element, its own
output at 0: premise), S is closed by C' and keeps its bit. One instance per latch, the --top N tightest by the
plain margin (the request side is the walk's minimum, the latch's enable read is its maximum). Latches with more
than one data pin, or whose data source is not such a latch, are skipped (reported).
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

# ---- candidate latches ------------------------------------------------------------------------------------------
cands = []; skipped = collections.Counter()
for gi, ep, C in latches:
    g = G[gi]; pcs = pcs_of(gi); cp = cpins(gi); fb = fbpins(gi)
    if len(fb) != 1: skipped["feedback pins != 1"] += 1; continue
    data = [q for q in range(len(g["ins"])) if q != ep and q not in fb and q not in cp]
    # keep only pins the transparent latch reads
    def reads(q):
        k = len(g["ins"]); init = int(g["init"])
        for a in range(1 << k):
            if not ((a >> ep) & 1): continue
            if any(((a >> i) & 1) != v for i, v in cp.items()): continue
            if ((init >> a) & 1) != ((init >> (a ^ (1 << q))) & 1): return True
        return False
    data = [q for q in data if reads(q)]
    if len(data) != 1: skipped["data pins != 1"] += 1; continue
    d = data[0]; S = pcs[d][0]
    if S not in storage or S not in enable_ctl: skipped["data source not a latch"] += 1; continue
    Cp, sep = enable_ctl[S]
    if Cp == C: skipped["sender is the same stage"] += 1; continue
    er = e_rise(Cp, C)
    if er is None: skipped["sender's controller not tied to C"] += 1; continue
    sgi = drv[S]; sfb = fbpins(sgi)
    if len(sfb) != 1: skipped["sender feedback != 1"] += 1; continue
    # sender closed: enable 0 + fb at v forces v (both v)
    scp = cpins(sgi)
    def sasg(v):
        a = dict(scp); a[sep] = 0; a[sfb[0]] = v; return a
    ok = all(forcesA(sgi, sasg(v), v) for v in (0, 1)) if sep not in scp and sfb[0] not in scp else False
    if not ok: skipped["sender not held by enable 0"] += 1; continue
    # the latch: open when enable 1 (pe = false), polarity pd
    pd = None
    for pdv in (0, 1):
        good = True
        k = len(g["ins"]); init = int(g["init"])
        for a in range(1 << k):
            if any(((a >> i) & 1) != v for i, v in cp.items()): continue
            if (a >> ep) & 1:
                if ((init >> a) & 1) != (((a >> d) & 1) ^ pdv): good = False; break
            else:
                if ((init >> a) & 1) != ((a >> fb[0]) & 1): good = False; break
        if good: pd = pdv; break
    if pd is None: skipped["latch INIT not of the form en ? d^pd : q"] += 1; continue
    # plain margin at corner 0, kappa 0: request min er[0] + sender enable min - latch enable max - data min ...
    lea = [g["arcs"][ep]] + [G[c2]["arcs"][0] for c2 in pcs[ep][1]]
    lda = [g["arcs"][d]] + [G[c2]["arcs"][0] for c2 in pcs[d][1]]
    sg = G[sgi]; spcs = pcs_of(sgi)
    sea = [sg["arcs"][sep]] + [G[c2]["arcs"][0] for c2 in spcs[sep][1]]
    m0 = er[0] + sum(e["fmin"] for e in sea) + sum(e["fmin"] for e in lda) - sum(e["smax"] for e in lea)
    cands.append((m0, gi, ep, C, fb[0], d, S, Cp, sep, sfb[0], pd, er, cp))
cands.sort(key=lambda t: t[0])
print("latches %d, candidates %d, skipped %s" % (len(latches), len(cands), dict(skipped)))
if not cands: sys.exit("no candidate")

# ---- per instance: tables and windows -----------------------------------------------------------------------------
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

def build(idx, cand):
    m0, lgi, ep, C, lj, ld, S, Cp, sep, sfb, pd, er, lcp = cand
    sfx = "_%d" % idx
    walkrows = er[1]   # [(gi, pin, pin value, out value)], C side first, C' last
    cpfb = er[2]
    sgi = drv[S]
    # rows: walk gates (LUT, ps = [pin] + consts), C' (storage), S (storage)
    rows = []   # (gi, pcs, ps, fb, val) ; val: 0 / 1 / 'v'
    consts = {}
    for (gi, q, vv, vo) in walkrows:
        pcs = pcs_of(gi); cp = cpins(gi)
        for j in cp: consts[pcs[j][0]] = drv[pcs[j][0]]
        fb = cpfb if drv[Cp] == gi else None
        rows.append((gi, pcs, sorted([q] + list(cp)), fb, vo))
    spcs = pcs_of(sgi); scp = cpins(sgi)
    for j in scp: consts[spcs[j][0]] = drv[spcs[j][0]]
    if spcs[sep][0] != Cp: return None
    rows.append((sgi, spcs, sorted([sep] + list(scp)), sfb, 'v'))
    lg = G[lgi]; lpcs = pcs_of(lgi)
    if lpcs[ep][0] != C or lpcs[ld][0] != S or lpcs[lj][0] != lg["out"]: return None
    held = sorted(lcp.items())
    lconst = sorted({drv[lpcs[j][0]] for j, _ in held})
    def windows(k, KA):
        ao = {C: 0}; bo = {C: KA}
        for c2 in consts: ao[c2] = 0; bo[c2] = BIG
        out = []
        for (gi, pcs, ps, fb, val) in rows:
            a = max(ao[pcs[j][0]] + Up(k, gi, pcs, j) for j in ps)
            if fb is not None: a = max(a, Up(k, gi, pcs, fb))
            b = min(bo[pcs[j][0]] + Lp(k, gi, pcs, j) for j in ps)
            u = G[gi]["out"]; ao[u] = a; bo[u] = b
            out.append((gi, pcs, ps, fb, val, a, b))
        return out
    KA = 0
    for k in range(NS):
        w = windows(k, 0)
        KA = max([KA] + [a for (gi, pcs, ps, fb, val, a, b) in w if fb is not None])
    # latch windows need We <= KA + 1 and aoS + Wd <= KA + 1
    for _ in range(3):
        sl = [windows(k, KA) for k in range(NS)]
        need = 0
        for k in range(NS):
            hi = lambda i: Up(k, lgi, lpcs, i); lo = lambda i: Lp(k, lgi, lpcs, i)
            We = hi(ep) - lo(ep) + hi(lj); Wd = max(0, hi(ld) - lo(ep) + hi(lj))
            aoS = sl[k][-1][5]
            need = max(need, We - 1, aoS + Wd - 1)
        if need <= KA: break
        KA = need
    sl = [windows(k, KA) for k in range(NS)]
    aL, We, Wd, Hh, margin = [], [], [], [], []
    for k in range(NS):
        hi = lambda i: Up(k, lgi, lpcs, i); lo = lambda i: Lp(k, lgi, lpcs, i)
        A_ = KA + 1 + lo(ep) - hi(lj)
        if A_ < 0: return None
        aL.append(A_); We.append(hi(ep) - lo(ep) + hi(lj)); Wd.append(max(0, hi(ld) - lo(ep) + hi(lj)))
        Hh.append(max(hi(i) for i in range(len(lg["ins"]))))
        boS = sl[k][-1][6]
        margin.append(boS + lo(ld) + 1 - (KA + 1 + hi(ep)))
    aLG = max(aL)
    Smax = max([2 * cStartN(gi, pcs) for (gi, pcs, ps, fb, val) in rows] + [2 * cStartN(lgi, lpcs), 0])
    onesA = sorted({C} | {c2 for c2 in consts if int(G[consts[c2]]["init"]) & 1} |
                   {G[gi]["out"] for (gi, pcs, ps, fb, val) in rows if val == 1})
    datA = [S]
    rowsA = []
    for k in range(NS):
        rs = ["{ gate := %s, pcs := [], ps := [], fb := none, ao := 0, bo := %d, rk := 0 }" % (gref(cg), BIG) for c2, cg in sorted(consts.items())]
        for i, (gi, pcs, ps, fb, val, a, b) in enumerate(sl[k]):
            rs.append("{ gate := %s, pcs := %s, ps := %s, fb := %s, ao := %d, bo := %d, rk := %d }" % (
                gref(gi), pcs_ref(pcs), ps, "none" if fb is None else "some %d" % fb, a, b, i + 1))
        rowsA.append("[" + ",\n      ".join(rs) + "]")
    body = ["/-- The tables of `hold%s` (generated). -/" % sfx, "def I%s : HInst where" % sfx,
            "  kn := %d" % KN, "  kd := %d" % KD, "  n := %d" % NS,
            "  rowsA := [" + ",\n    ".join(rowsA) + "]",
            "  rootsA := [{ node := %d, ao := 0, bo := %d }]" % (C, KA),
            "  onesA := %s" % onesA, "  datA := %s" % datA, "  nC := %d" % C, "  KA := %d" % KA,
            "  zerosA := []", "  aoZ := 0", "  Ez := 0",
            "  lg := %s" % gref(lgi), "  lpcs := %s" % pcs_ref(lpcs), "  le := %d" % ep, "  ld := %d" % ld, "  lj := %d" % lj,
            "  pe := false", "  pd := %s" % ("true" if pd else "false"),
            "  held := [%s]" % ", ".join("(%d, %s)" % (j, "true" if v else "false") for j, v in held),
            "  lconst := [%s]" % ", ".join(gref(cg) for cg in lconst),
            "  nS := %d" % S, "  Smax := %d" % Smax,
            "  aL := %s" % aL, "  We := %s" % We, "  Wd := %s" % Wd, "  Hh := %s" % Hh, "  aLG := %d" % aLG]
    doc = ("/-- **Latch `%s` of stage `%s`**, data from sender latch `%s` (its controller `%s`): if `C` (node %d) is 1 on "
           "`[t0, t0 + %d]` and 0 on `[t0 + %d, E]`, the sender's controller and latch hold 0 / `v` on `[t0, t0 + %d]` and "
           "`%d <= t0`, the latch shows `v ^^ %s` on `[t0 + %d, E]`. Margins per slice (ps): %s. -/") % (
        lname(lg["out"]), lname(C), lname(S), lname(Cp), C, KA, KA + 1, KA, Smax, "true" if pd else "false", aLG,
        " / ".join(str(m) for m in margin))
    thm = """
theorem hI%s : instOK I%s = true := by decide +kernel

%s
theorem hold%s (N : Net) (x : Beh) (hN : N.WF) (hb : Behaves (pk %d %d) N x) (hmem : ∀ g ∈ coneOf I%s, g ∈ N.gates)
    (t0 E : Nat) (hS : %d ≤ t0) (v : Bool)
    (hC1 : ∀ t, t0 ≤ t → t ≤ t0 + %d → x %d t = true)
    (hC0 : ∀ t, t0 + %d + 1 ≤ t → t ≤ E → x %d t = false)
    (hstore : ∀ k, k < %d → ∀ r ∈ I%s.storeA k, ∀ t, t0 ≤ t → t ≤ t0 + %d → x r.gate.out t = I%s.valH v r.gate.out) :
    ∀ s, t0 + %d ≤ s → s ≤ E → x %d s = (v ^^ %s) :=
  hold_safe I%s hI%s N x hN hb hmem t0 E hS v hC1 hC0 hstore (fun u hu => by simp [I%s] at hu)
""" % (sfx, sfx, doc, sfx, KN, KD, sfx, Smax, KA, C, KA, C, NS, sfx, KA, sfx, aLG, lg["out"], "true" if pd else "false",
       sfx, sfx, sfx)
    print("  hold%s: latch %s <- sender %s (C' %s); KA %d, walk %d gates; margins %s" % (sfx, lname(lg["out"]), lname(S), lname(Cp), KA, len(walkrows), margin))
    if min(margin) < 0: return None
    return "\n".join(body) + "\n" + thm, min(margin), lname(lg["out"])

res = []
for i, cand in enumerate(cands):
    if len(res) >= A.top: break
    r = build(len(res), cand)
    if r is not None: res.append(r)
if not res: sys.exit("nothing emitted")
gates = [gate_lean(gi) for gi in sorted(used)]
pcsl = ["def %s : List PinChain := %s" % (nm, t) for t, nm in sorted(pcs_defs.items(), key=lambda kv: int(kv[1][2:]))]
summary = "\n".join("- `hold_%d`: latch `%s`, margin %d ps." % (i, r[2], r[1]) for i, r in enumerate(res))
hdr = """import Formal.Band.HoldRace

/-!
# %s -- GENERATED by formal/tools-A/race/lean_holdrace.py (shard A)

%s

**Problem, plainly.** Research's rule H on this route's tightest link latches whose data comes from a sender latch:
when the stage's controller falls, the latch closes; the sender releases its next value only after the ack walk lets
its controller rise. Delays: the band-rewritten net, every corner (%d slices), scatter %d/%d.

**Proved** (each `hold_*` from `HoldRace.hold_safe` and its `hI_*` by `decide +kernel`; statements in the docstrings):
%s

**Not covered:** the other latches; the premises (the stage's controller waveform, the sender's controller at 0 and
its latch's stored bit before the fall); that `coneOf` is the route's net (net.json; untrusted).
-/

namespace %s
open Formal.Target Formal.Timing.SpecChain Formal.Band.TabTree Formal.Band.TabMem Formal.Band.HoldRace
""" % (A.ns, A.desc, NS, KN, KD, summary, A.ns)
open(A.out, "w").write(hdr + "\n" + "\n".join(gates) + "\n\n" + "\n".join(pcsl) + "\n\n" +
                       "\n\n".join(r[0] for r in res) + "\nend %s\n" % A.ns)
print("wrote %s: %d latches, %d gates" % (A.out, len(res), len(used)))
