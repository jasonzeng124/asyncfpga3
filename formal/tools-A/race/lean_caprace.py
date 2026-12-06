#!/usr/bin/env python3
"""tools-A/race/lean_caprace.py MDIR CTL U --out FILE --ns NAME [--kappa KN/KD] [--slices N] [--desc TEXT] [--top N]
(shard A, 2026-11-29; UNTRUSTED extraction: Lean checks everything it emits)

Emits Lean instances of Formal.Band.SteerRace.steer_safe for the MATCHED-DELAY race of a link stage C (controller CTL)
fed by an operator's input link U: the stage opens only after its data has settled (research's rule A, judged at the
latch; capsafe.py --joins's OPEN bound). The "steer" of steer_safe is one latch LUT of C:
  - request pin = the latch's enable (read from C), condition pin = one data pin the latch's output depends on;
  - request side: the forcing walk from C back to U with the largest sum of minimum delays (lean_steerrace's R), through
    C itself and the joins between (storage gates: premise 0 before U rises); never through another link controller;
  - data side: the cone of the data pin back to U's latches (opened: enable known at 1, feedback left out) and the
    other sources (stable roots from U's rise on: the other operands' latches, U's own inputs). Cones with DSP48s are
    refused.
Every (latch, data pin) of C is tried; the --top N with the smallest margins are emitted (default 1). The conclusion
for each: whenever that latch LUT reads its enable as 1 (from t0 + Tlo to E), it reads that data pin as one value.
"""
import argparse, json, re, sys
ap = argparse.ArgumentParser()
ap.add_argument("mdir"); ap.add_argument("ctl"); ap.add_argument("ups")
ap.add_argument("--out", required=True); ap.add_argument("--ns", required=True)
ap.add_argument("--desc", default="")
ap.add_argument("--kappa", default="1/20"); ap.add_argument("--slices", type=int, default=4)
ap.add_argument("--top", type=int, default=1)
ap.add_argument("--force", action="store_true", help="CONTROL: emit a negative-margin table with `instOK = false` proved instead")
A = ap.parse_args()
sys.setrecursionlimit(1000000)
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
def ncell(u): gi = drv.get(u); return cellof(G[gi]) if gi is not None else names[u]
def lname(u): return ncell(u).replace("bridge_i.udut.", "")
def chain(u):
    cs = []
    for _ in range(400):
        gi = drv.get(u)
        if gi is None or G[gi]["kind"] not in ("pip", "hop"): return u, cs
        cs.append(gi); u = G[gi]["ins"][0]
    sys.exit("chain too long")
def through(u): return chain(u)[0]
def constval(u):
    s = through(u); gi = drv.get(s)
    if gi is None or G[gi]["kind"] != "const": return None
    return int(G[gi]["init"]) & 1
storage = {g["out"] for g in G if g["kind"] in ("lut5", "lut6") and any(through(u) == g["out"] for u in g["ins"])}
def forces(g, asg, q):
    k = len(g["ins"]); init = int(g["init"])
    for a in range(1 << k):
        if all(((a >> p) & 1) == b for p, b in asg.items()) and ((init >> a) & 1) != q: return False
    return True
def pcs_of(gi): return [chain(u) for u in G[gi]["ins"]]

# ---- the stage C, the launch U, C's latches (the candidates) ----------------------------------------------------
ctlnodes = [g["out"] for g in G if g["kind"] in ("lut5", "lut6") and g["out"] in storage and ".ctl." in cellof(g)]
Cs = [u for u in ctlnodes if lname(u).startswith(A.ctl)]; Us = [u for u in ctlnodes if lname(u).startswith(A.ups)]
if len(Cs) != 1 or len(Us) != 1: sys.exit("CTL matches %d, U matches %d controllers" % (len(Cs), len(Us)))
CN, UN = Cs[0], Us[0]
sgi = sg = spcs = src = pr = pc = None
kind = "matched delay"; inst = None
FBM = {}
def fbpins(u):
    if u in FBM: return FBM[u]
    g = G[drv[u]]
    fb = {i for i, w in enumerate(g["ins"]) if g["kind"] in ("lut5", "lut6") and through(w) == u}
    en = [i for i, w in enumerate(g["ins"]) if re.search(r"\.ctl\.", ncell(through(w)))]
    if g["kind"] in ("lut5", "lut6") and len(en) == 1:
        k = len(g["ins"]); init = int(g["init"]); fix = {i: constval(w) for i, w in enumerate(g["ins"])}
        ok = lambda ad: ((ad >> en[0]) & 1) == 1 and all(v is None or ((ad >> i) & 1) == v for i, v in fix.items())
        for i in range(k):
            if i == en[0] or fix[i] is not None: continue
            if all(((init >> ad) & 1) == ((init >> (ad ^ (1 << i))) & 1) for ad in range(1 << k) if ok(ad)): fb.add(i)
    FBM[u] = fb; return fb
CUT = set()
CUTONLY = [None]   # a set: the CUT rule applies to these opened latches only (steersafe's CUTONLY)
def cone(u0, opened=frozenset()):
    isl, roots, stk = set(), set(), [u0]
    while stk:
        u = stk.pop()
        if u in isl or u in roots: continue
        gi = drv.get(u)
        if gi is None or (u in storage and u not in opened) or u in env: roots.add(u); continue
        isl.add(u); fb = fbpins(u) if u in opened else set()
        for i, w in enumerate(G[gi]["ins"]):
            if i in fb: continue
            if u in opened and CUT and (CUTONLY[0] is None or u in CUTONLY[0]) and through(w) not in CUT: roots.add(w); continue
            stk.append(w)
    return isl, roots
def build_term(tname, launch, opened, cutset, cutonly, isl, roots, rset, highS, sfx):
  CUT.clear(); CUT.update(cutset); CUTONLY[0] = cutonly
  rset_t = {through(r) for r in rset}
  if len(launch) != 1: sys.exit("launch set %s: one node needed" % [lname(u) for u in launch])
  nL = next(iter(launch))
  if any(G[drv[u]]["kind"] in ("dsp", "dspcasc", "ram") for u in isl if u in drv): sys.exit("REFUSED: the condition cone holds a DSP48 / RAM (no INIT-gate model)")
  # ---- request side: the forcing walk with the largest sum of minimum delays (corner 0) -----------------------------
  lerp = lambda a, b, c: a + (b - a) * c
  memo = {}
  def R(u, seen):
      if u in launch: return (0.0, [])
      if u in memo: return memo[u]
      gi = drv.get(u)
      if gi is None or u in env or u in seen: return None
      g = G[gi]; best = None; seen = seen | {u}
      if g["kind"] not in ("lut5", "lut6"): return None
      if u != CN and u in storage and ".ctl." in ncell(u): return None   # another link's token: not this pair's
      pcs = pcs_of(gi)
      fb = [i for i in range(len(g["ins"])) if pcs[i][0] == u]
      if len(fb) > 1: return None
      cpv = {i: constval(g["ins"][i]) for i in range(len(g["ins"])) if constval(g["ins"][i]) is not None}
      for q in range(len(g["ins"])):
          if q in fb or q in cpv: continue
          asg = dict(cpv); asg[q] = 0
          for f in fb: asg[f] = 0
          if not forces(g, asg, 0): continue
          r = R(pcs[q][0], seen)
          if r is None: continue
          d = sum(lerp(e["fmin"], e["smin"], 0) for e in [g["arcs"][q]] + [G[c2]["arcs"][0] for c2 in pcs[q][1]])
          if best is None or r[0] + d > best[0]: best = (r[0] + d, r[1] + [(gi, pcs, sorted([q] + list(cpv)), fb[0] if fb else None)])
      memo[u] = best; return best
  nReq = src[pr]
  rw = R(nReq, frozenset())
  if rw is None: sys.exit("no forcing walk from the request pin back to the launch")
  walk = rw[1]   # launch side first
  consts = {}
  for gi, pcs, ps, f in walk:
      for j in ps:
          if G[drv.get(pcs[j][0], 0)]["kind"] == "const" if pcs[j][0] in drv else False: consts[pcs[j][0]] = drv[pcs[j][0]]

  # ---- condition side rows ----------------------------------------------------------------------------------------
  nCond = src[pc]
  crow = {}   # node -> (gi, pcs, ss, ks)
  cconst = {}
  for u in isl:
      gi = drv.get(u)
      if gi is None or G[gi]["kind"] in ("pip", "hop"): continue
      if G[gi]["kind"] == "const": cconst[u] = gi; continue
      g = G[gi]; pcs = pcs_of(gi); ss, ks = [], []
      fb = fbpins(u) if u in opened else set()
      for j in range(len(g["ins"])):
          if j in fb: continue
          s = pcs[j][0]
          if s in drv and G[drv[s]]["kind"] == "const": cconst[s] = drv[s]; ks.append((j, bool(int(G[drv[s]]["init"]) & 1))); continue
          if u in opened and (s in launch or s in highS): ks.append((j, True)); continue
          ss.append(j)
      crow[u] = (gi, pcs, sorted(ss), ks)
  if nCond not in crow: sys.exit("the condition source is not a gate of the cone")
  sroots = set()
  for u, (gi, pcs, ss, ks) in crow.items():
      for j in ss:
          s = pcs[j][0]
          if s not in crow and s not in cconst: sroots.add(s)
  sroots -= set(highS)
  if nL in sroots: sys.exit("the launch is read as a stable root (not an opened latch's enable): kind not handled")
  # ranks
  rk = {}
  def rank(u):
      if u in rk: return rk[u]
      if u not in crow: return 0
      rk[u] = -1
      gi, pcs, ss, ks = crow[u]
      r = 1 + max([rank(pcs[j][0]) for j in ss] + [0])
      rk[u] = r; return r
  for u in crow: rank(u)
  if any(v < 0 for v in rk.values()): sys.exit("condition cone cyclic")

  # ---- windows per slice ----------------------------------------------------------------------------------------
  def lo_k(k, e): return ((KD - KN) * (NS * e["fmin"] + k * (e["smin"] - e["fmin"]))) // (KD * NS)
  def hi_k(k, e): return ((KD + KN) * (NS * e["fmax"] + (k + 1) * (e["smax"] - e["fmax"])) + KD * NS - 1) // (KD * NS)
  def pin_arcs(gi, pcs, j): return [G[gi]["arcs"][j]] + [G[c2]["arcs"][0] for c2 in pcs[j][1]]
  def Lp(k, gi, pcs, j): return sum(lo_k(k, e) for e in pin_arcs(gi, pcs, j))
  def Up(k, gi, pcs, j): return sum(hi_k(k, e) for e in pin_arcs(gi, pcs, j))
  def stN(gi): return max([e["smax"] for e in G[gi]["arcs"]] + [0])
  def chainN(cs_): return sum(stN(c2) + G[c2]["arcs"][0]["smax"] for c2 in cs_)
  def cStartN(gi, pcs): return stN(gi) + sum(chainN(pcs[i][1]) + G[gi]["arcs"][i]["smax"] for i in range(len(G[gi]["ins"])))

  def req_windows(k, KA):
      ao = {nL: 0}; bo = {nL: KA}
      for c2 in consts: ao[c2] = 0; bo[c2] = BIG
      rows = []
      for gi, pcs, ps, f in walk:
          a = max(ao[pcs[j][0]] + Up(k, gi, pcs, j) for j in ps)
          if f is not None: a = max(a, Up(k, gi, pcs, f))
          b = min(bo[pcs[j][0]] + Lp(k, gi, pcs, j) for j in ps)
          u = G[gi]["out"]; ao[u] = a; bo[u] = b
          rows.append((gi, pcs, ps, f, a, b))
      return rows
  KA = 0
  for k in range(NS):
      rows = req_windows(k, 0)
      st_ao = max([a for gi, pcs, ps, f, a, b in rows if f is not None] + [0])
      KA = max(KA, st_ao, rows[-1][4] - rows[-1][5])
  def cond_windows(k, KA):
      ao = {}
      for s in sroots: ao[s] = KA + 1 if s in rset_t else 0
      ao[nL] = KA + 1
      for h in highS: ao[h] = KA + 1
      for c2 in cconst: ao[c2] = 0
      res = {}
      for u in sorted(crow, key=lambda u: rk[u]):
          gi, pcs, ss, ks = crow[u]
          a = max([ao[pcs[j][0]] + Up(k, gi, pcs, j) for j in ss] + [ao[pcs[j][0]] + Up(k, gi, pcs, j) for j, _ in ks] + [0])
          rk_ok = True
          ao[u] = a; res[u] = a
      return res
  slR = [req_windows(k, KA) for k in range(NS)]
  slS = [cond_windows(k, KA) for k in range(NS)]
  Uq = [Up(k, sgi, spcs, pc) for k in range(NS)]; Lpk = [Lp(k, sgi, spcs, pr) for k in range(NS)]; Upk = [Up(k, sgi, spcs, pr) for k in range(NS)]
  margin = [slR[k][-1][5] + Lpk[k] - slS[k][nCond] - Uq[k] for k in range(NS)]
  Tlo = max(slR[k][-1][4] + Upk[k] for k in range(NS))
  Smax = max([2 * cStartN(gi, pcs) for gi, pcs, ps, f in walk] + [2 * cStartN(crow[u][0], crow[u][1]) for u in crow] +
             [2 * cStartN(sgi, spcs), 0])
  print("steer %s (%s), kind %s, launch %s; request pin %d <- %s, condition pin %d <- %s" % (sg["name"], lname(sg["out"]), kind, lname(nL), pr, lname(nReq), pc, lname(nCond)))
  print("  request walk: %s" % " -> ".join(lname(G[gi]["out"]) + ("(storage)" if f is not None else "") for gi, pcs, ps, f in walk))
  print("  condition cone: %d gates (%d opened latches), %d stable roots, %d constants" % (len(crow), len(opened), len(sroots), len(cconst)))
  print("  kappa %d/%d, %d slices, KA %d, Tlo %d, Smax %d" % (KN, KD, NS, KA, Tlo, Smax))
  for k in range(NS):
      print("  slice %d: request 0 until claim... launch + %d (+ pin %d), condition settled launch + %d (+ pin %d): margin %+d ps" % (
          k, slR[k][-1][5] - KA - 1, Lpk[k], slS[k][nCond] - KA - 1, Uq[k], margin[k]))
  print("min margin %+d ps" % min(margin))
  if min(margin) < 0 and not A.force: print("NOT EMITTED: negative margin"); return None

  # ---- the term's Lean text ------------------------------------------------------------------------------------
  onesR = sorted(c2 for c2 in consts if int(G[consts[c2]]["init"]) & 1)
  rowsR = []
  for k in range(NS):
      rs = ["{ gate := %s, pcs := [], ps := [], fb := none, ao := 0, bo := %d, rk := 0 }" % (gref(cg), BIG) for c2, cg in sorted(consts.items())]
      for i, (gi, pcs, ps, f, a, b) in enumerate(slR[k]):
          rs.append("{ gate := %s, pcs := %s, ps := %s, fb := %s, ao := %d, bo := %d, rk := %d }" % (
              gref(gi), pcs_ref(pcs), ps, "none" if f is None else "some %d" % f, a, b, i + 1))
      rowsR.append("[" + ",\n      ".join(rs) + "]")
  rowsS = []
  for k in range(NS):
      rs = ["{ gate := %s, pcs := [], ss := [], ks := [], ao := 0, rk := 0 }" % gref(cg) for c2, cg in sorted(cconst.items())]
      for u in sorted(crow, key=lambda u: rk[u]):
          gi, pcs, ss, ks = crow[u]
          rs.append("{ gate := %s, pcs := %s, ss := %s, ks := %s, ao := %d, rk := %d }" % (
              gref(gi), pcs_ref(pcs), ss, "[" + ", ".join("(%d, %s)" % (j, "true" if b else "false") for j, b in ks) + "]", slS[k][u], rk[u]))
      rowsS.append("[" + ",\n      ".join(rs) + "]")
  rootsR = ["{ node := %d, ao := 0, bo := %d }" % (nL, KA)]
  rootsS = ["{ node := %d, val := some true, ao := %d }" % (nL, KA + 1)] if any(ks2 and any(pcs2[j][0] == nL for j, _ in ks2) for (gi2, pcs2, ss2, ks2) in crow.values()) else []
  rootsS += ["{ node := %d, val := some true, ao := %d }" % (h, KA + 1) for h in sorted(highS)]
  rootsS += ["{ node := %d, val := none, ao := %d }" % (s2, KA + 1 if s2 in rset_t else 0) for s2 in sorted(sroots)]
  body = ["/-- The tables of `setup%s` (generated). -/" % sfx, "def I%s : SInst where" % sfx,
          "  kn := %d" % KN, "  kd := %d" % KD, "  n := %d" % NS,
          "  sg := %s" % gref(sgi), "  spcs := %s" % pcs_ref(spcs), "  pr := %d" % pr, "  pc := %d" % pc,
          "  rowsR := [" + ",\n    ".join(rowsR) + "]",
          "  rootsR := [" + ", ".join(rootsR) + "]",
          "  onesR := %s" % onesR, "  nLaunch := %d" % nL, "  KA := %d" % KA, "  zerosR := []", "  aoZ := 0", "  Ez := 0",
          "  rowsS := [" + ",\n    ".join(rowsS) + "]",
          "  rootsS := [" + ",\n    ".join(rootsS) + "]",
          "  Smax := %d" % Smax, "  Tlo := %d" % Tlo, "  highS := %s" % sorted(highS), "  aoH := %d" % (KA + 1)]
  stores = [lname(G[gi]["out"]) for gi, pcs, ps, f in walk if f is not None]
  nset = sum(1 for s2 in sroots if s2 in rset_t)
  doc = ("/-- **Term `%s`**: launch `%s` (node %d), %d slices, kappa %d/%d. If the launch is 0 on `[t0, t0 + %d]` and 1 on "
         "`[t0 + %d, E]`, the request walk's storage gates (%s) are 0 on `[t0, t0 + %d]`, the cone's %d stable roots that "
         "change at the launch hold some value from `t0 + %d` (the other %d from `t0`) to `E`, and `%d <= t0`, then the "
         "steer reads its condition pin as one fixed value at every `t` in `[t0 + %d, E]` at which it reads its request "
         "pin as 1. Margins per slice (ps): %s. -/") % (tname, lname(nL), nL, NS, KN, KD, KA, KA + 1, ", ".join(stores) or "none",
         KA, nset, KA + 1, len(sroots) - nset, Smax, Tlo, " / ".join(str(m) for m in margin))
  thm = """
theorem hI%s : instOK I%s = true := by decide +kernel

%s
theorem setup%s (N : Net) (x : Beh) (hN : N.WF) (hb : Behaves (pk %d %d) N x) (hmem : ∀ g ∈ coneOf I%s, g ∈ N.gates)
    (t0 E : Nat) (hS : %d ≤ t0) (hE : t0 ≤ E)
    (hl0 : ∀ t, t0 ≤ t → t ≤ t0 + %d → x %d t = false)
    (hl1 : ∀ t, t0 + %d + 1 ≤ t → t ≤ E → x %d t = true)
    (hstore : ∀ k, k < %d → ∀ r ∈ I%s.storeR k, ∀ t, t0 ≤ t → t ≤ t0 + %d → x r.gate.out t = false)
    (hstab : ∀ q ∈ I%s.rootsS, q.val = none → ∃ v, ∀ t, t0 + q.ao ≤ t → t ≤ E → x q.node t = v)
    (hhigh : ∀ u ∈ (%s : List Nat), ∀ t, t0 + %d ≤ t → t ≤ E → x u t = true) :
    ∃ c : ℚ, 0 ≤ c ∧ c ≤ 1 ∧ ∃ F : Nat → Nat → Nat,
      (∀ t, cStart (pk %d %d) I%s.sg I%s.spcs ≤ t →
        (∀ i, i < I%s.sg.k → F i t ≤ t ∧ SumAdm (pk %d %d) c (pinArcs I%s.sg I%s.spcs i) (t - F i t)) ∧
        x I%s.sg.out t = I%s.sg.init.testBit (addr I%s.sg.k fun i => x (I%s.srcOf i) (F i t))) ∧
      ∃ v : Bool, ∀ t, t0 + %d ≤ t → t ≤ E → x %d (F %d t) = true → x %d (F %d t) = v :=
  steer_safe I%s hI%s N x hN hb hmem t0 E hS (by simp only [I%s]; omega) hl0 hl1 hstore
    (fun u hu => by simp [I%s] at hu) hstab hhigh
""" % (sfx, sfx, doc, sfx, KN, KD, sfx, Smax, KA, nL, KA, nL, NS, sfx, KA, sfx, sorted(highS), KA + 1, KN, KD, sfx, sfx, sfx, KN, KD, sfx, sfx,
       sfx, sfx, sfx, sfx, Tlo, nReq, pr, nCond, pc, sfx, sfx, sfx, sfx)
  return {"body": "\n".join(body), "thm": thm, "margin": min(margin), "name": tname, "launch": lname(nL), "cone": len(crow)}

# ---- emit: every term of the steer ------------------------------------------------------------------------------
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

# ---- candidates: every (latch, data pin) of C; the tightest --top emitted ------------------------------------------
import io, contextlib
def latches_of_C():
    out = []
    for gi, g in enumerate(G):
        if g["kind"] not in ("lut5", "lut6") or g["out"] not in storage or ".lat." not in cellof(g): continue
        pcs = pcs_of(gi); s_ = [p[0] for p in pcs]
        ep = [p for p, s in enumerate(s_) if s == CN]
        if len(ep) != 1: continue
        k = len(g["ins"]); init = int(g["init"]); fix = {i: constval(w) for i, w in enumerate(g["ins"])}
        fb = {i for i, s in enumerate(s_) if s == g["out"]}
        ok = lambda ad: ((ad >> ep[0]) & 1) == 1 and all(v is None or ((ad >> i) & 1) == v for i, v in fix.items())
        for q in range(k):
            if q == ep[0] or q in fb or fix[q] is not None: continue
            if any(((init >> ad) & 1) != ((init >> (ad ^ (1 << q))) & 1) for ad in range(1 << k) if ok(ad)): out.append((gi, ep[0], q))
    return out
def term_for(gi_, pr_, pc_):
    global sgi, sg, spcs, src, pr, pc
    sgi = gi_; sg = G[gi_]; spcs = pcs_of(gi_); src = [p[0] for p in spcs]; pr = pr_; pc = pc_
    launch = {UN}; CUT.clear(); CUT.update(launch); CUTONLY[0] = None; opened = frozenset()
    isl, roots = cone(sg["ins"][pc], opened)
    for _ in range(4):
        opn = set(opened)
        for r in roots:
            if r in storage and re.search(r"\.lat\.", ncell(r)):
                fb = fbpins(r)
                if any(through(w) in launch for i, w in enumerate(G[drv[r]]["ins"]) if i not in fb): opn.add(r)
        if opn == set(opened): break
        opened = frozenset(opn); isl, roots = cone(sg["ins"][pc], opened)
    CUT.clear()
    return ("ctl " + lname(UN), launch, opened, set(launch), None, isl, roots, set(roots), set())
cands = latches_of_C()
print("C %s: %d (latch, data pin) candidates; U %s" % (lname(CN), len(cands), lname(UN)))
scored = []
for gi_, pr_, pc_ in cands:
    t = term_for(gi_, pr_, pc_)
    buf = io.StringIO()
    try:
        with contextlib.redirect_stdout(buf): r = build_term(*t, "")
    except SystemExit as e:
        print("  %s pin %d: skipped (%s)" % (lname(G[gi_]["out"]), pc_, e)); continue
    mm = re.search(r"min margin ([-+]?\d+) ps", buf.getvalue())
    if mm is None: print("  %s pin %d: no margin printed" % (lname(G[gi_]["out"]), pc_)); continue
    scored.append((int(mm.group(1)), gi_, pr_, pc_, r is not None))
scored.sort()
print("margins over %d candidates: min %s, max %s" % (len(scored), scored[0][0] if scored else "-", scored[-1][0] if scored else "-"))
if not scored or (scored[0][0] < 0 and not A.force):
    sys.exit("NOT EMITTED: negative margin (%s)" % (scored[0][0] if scored else "no candidate"))
used.clear(); pcs_defs.clear(); res = []
for i, (m, gi_, pr_, pc_, _ok) in enumerate(scored[:A.top]):
    t = term_for(gi_, pr_, pc_)
    print("== candidate %d: %s, data pin %d <- %s (margin %d)" % (i, lname(G[gi_]["out"]), pc_, lname(src[pc_]), m))
    r = build_term(*t, "_%d" % i)
    r["latch"] = lname(G[gi_]["out"]); r["pin"] = pc_; r["dsrc"] = lname(src[pc_])
    res.append(r)
gates = [gate_lean(gi) for gi in sorted(used)]
pcsl = ["def %s : List PinChain := %s" % (nm, t) for t, nm in sorted(pcs_defs.items(), key=lambda kv: int(kv[1][2:]))]
summary = "\n".join("- `opens_%d`: latch `%s`, data pin %d (from `%s`), cone %d gates, margin %d ps." % (
    i, r["latch"], r["pin"], r["dsrc"], r["cone"], r["margin"]) for i, r in enumerate(res))
hdr = """import Formal.Band.SteerRace

/-!
# %s -- GENERATED by formal/tools-A/race/lean_caprace.py (shard A)

%s

**Problem, plainly.** Link stage `%s` (node %d) takes its data from an operator fed by link `%s` (node %d). When `%s`
rises, the operator recomputes, and its matched-delay request walks through the joins and the delay line to `%s`, which
opens its latches. Research's rule A, judged at the latch: a latch must see its enable at 1 only after its data has
settled. Delays: the band-rewritten net, every corner `c` in `[0, 1]` (%d slices), within-die scatter %d/%d.

**Proved** (each `opens_*` from `SteerRace.steer_safe`, the latch LUT in the steer's place: its enable is the request
pin, a data pin the condition pin; each `hI_*` by `decide +kernel`; statements in the docstrings). The tightest
(latch, data pin) pairs of the stage's latches:
%s

**Not covered:** the other latch bits; the premises (the launch waveform, the stage and the joins at 0 before the
launch, the data cone's other sources constant from the launch on); which value; the close (rule I) and the hold
(rule H); that `coneOf` is the route's net (net.json; untrusted).
-/

namespace %s
open Formal.Target Formal.Timing.SpecChain Formal.Band.TabTree Formal.Band.TabMem Formal.Band.TabStable Formal.Band.SteerRace
""" % (A.ns, A.desc, lname(CN), CN, lname(UN), UN, lname(UN), lname(CN), NS, KN, KD, summary, A.ns)
def fix(t):
    return (t.replace("theorem setup", "theorem opens").replace("steer reads its condition pin", "latch reads its data pin")
             .replace("reads its request pin as 1", "reads its enable as 1").replace("/-- **Term `", "/-- **Matched delay, term `")
             .replace("the request walk's storage gates", "the request walk's storage gates (the stage and the joins)"))
def ctl_thm(r, i):
    return ("\n/-- CONTROL (negative margin %d ps): the tables at this kappa do NOT check. -/\n"
            "theorem hI_%d_fails : instOK I_%d = false := by decide +kernel\n") % (r["margin"], i, i)
body = "\n\n".join(fix(r["body"]) + "\n" + (fix(r["thm"]) if r["margin"] >= 0 else ctl_thm(r, i)) for i, r in enumerate(res))
open(A.out, "w").write(hdr + "\n" + "\n".join(gates) + "\n\n" + "\n".join(pcsl) + "\n\n" + body + "\nend %s\n" % A.ns)
print("wrote %s: %d instances, %d gates, margins %s ps" % (A.out, len(res), len(used), " / ".join(str(r["margin"]) for r in res)))
