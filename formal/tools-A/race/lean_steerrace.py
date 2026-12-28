#!/usr/bin/env python3
"""tools-A/race/lean_steerrace.py MDIR STEER --out FILE --ns NAME [--kappa KN/KD] [--slices N] [--desc TEXT]
(shard A, 2026-11-29; UNTRUSTED extraction: Lean checks everything it emits)

Emits a Lean instance of Formal.Band.SteerRace.steer_safe for ONE branch steer (research's rule E) on a decoded route
(for the board's measured band: the net rewritten by tools-A/band/pin_band.py). The walks are B's steersafe.py's:
  - the steer: the LUT whose cell matches STEER (e.g. 'ucond_br4\\.u\\$LUT5'); request pin = the one read from its
    join (`<steer>_j`), condition pin = the other non-constant pin;
  - condition kinds handled (steersafe's terms): a compare with a join (one term per input link: that link's ctl,
    its operand latches opened, the other links' latches settled), a joinless compare (the input link's ctl, its
    operand latches opened), and a latch-held condition (B29 / B30: the ctl term, the condition latch opening with
    its data settled; and one feeder term per input link of the feeding compute, the condition latch transparent:
    its ctl a known-high root, premise). Opened latches: feedback / ignored pins left out, enable known at 1.
    Cones with DSP48s are refused;
  - request side: the forcing walk from the steer's request pin back to the launch with the largest sum of minimum
    delays (steersafe's R), through the steer's join (a storage gate: premise 0 before the launch);
  - condition side: steersafe's cone (stopped at storage / boundary nodes = stable roots).
Each gate's pins read their sources through their copy chains; windows are offsets from t0; the corner range [0, 1]
is cut into N slices with one table each. It prints the margin per slice: (request's earliest arrival at the steer
pin) - (condition settled + its steer pin's maximum delay).
"""
import argparse, json, re, sys
ap = argparse.ArgumentParser()
ap.add_argument("mdir"); ap.add_argument("steer")
ap.add_argument("--out", required=True); ap.add_argument("--ns", required=True)
ap.add_argument("--desc", default="")
ap.add_argument("--kappa", default="1/20"); ap.add_argument("--slices", type=int, default=4)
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

# ---- the steer and its kind (steersafe.auto()'s compare / joinless compare) --------------------------------------
st = [gi for gi, g in enumerate(G) if g["kind"] in ("lut5", "lut6") and re.search(A.steer, cellof(g))]
if len(st) != 1: sys.exit("STEER matches %d LUTs" % len(st))
sgi = st[0]; sg = G[sgi]; spcs = pcs_of(sgi); src = [p[0] for p in spcs]
ISMUX = bool(re.search(r"\.uj\d+$", cellof(sg)))
if ISMUX:   # (2026-11-30, A95) a 2-way mux join (C-element) reading its select link's latch and that link's request line,
    # as steersafe.py --mux: condition = the select latch, request = the select link's .rdly / .ctl line; its own
    # feedback pin and the other request pin (the data token's) are not the race's
    fbm = {i for i, w in enumerate(sg["ins"]) if through(w) == sg["out"]}
    cp = [p for p, s in enumerate(src) if p not in fbm and re.search(r"\.lat\.", ncell(s)) and s in storage]
    if len(cp) != 1: sys.exit("mux join: select latch pins %s" % cp)
    lk = re.sub(r"\.lat\..*$", "", ncell(src[cp[0]]))
    rp = [p for p, s in enumerate(src) if ncell(s).startswith(lk + ".rdly.") or ncell(s).startswith(lk + ".ctl.")]
else:
    rp = [p for p, s in enumerate(src) if re.search(r"_j\.", ncell(s))]
    cp = [p for p, s in enumerate(src) if p not in rp and constval(sg["ins"][p]) is None and drv.get(s) is not None]
if len(rp) != 1 or len(cp) != 1: sys.exit("request pins %s condition pins %s" % (rp, cp))
pr, pc = rp[0], cp[0]; cs = src[pc]; cc = ncell(cs)
m1 = re.match(r"^(.*)\.uz_n\d+$", cc) or (None if cs in storage else re.match(r"^(bridge_i\.udut\.(?!ulink)[A-Za-z0-9_]+)\.", cc))
m2 = re.match(r"^(.*)\.lat\.[a-z]+(\[\d+\])?\.u(\$LUT[56])?$", cc)
if not m1 and not (m2 and cs in storage): sys.exit("condition from %s: kind not handled" % cc)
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
TERMS = []   # (name, launch set, opened latches, CUT, CUTONLY, cone island, roots, rset, highS)
if not m1:   # a latch-held condition (B29 / B30): the ctl term and one feeder term per input link of the feeder
    kind = "latch"; CUT.clear(); CUTONLY[0] = None
    isl0, roots0 = cone(sg["ins"][pc], frozenset([cs]))
    ctlr = {r for r in roots0 if re.search(r"\.ctl\.", ncell(r))}
    if len(ctlr) != 1: sys.exit("latch-held condition: %d ctl roots" % len(ctlr))
    # the ctl term: the condition latch opens on its ctl; its data is settled (steersafe counts only paths from the ctl),
    # so the cone is cut at the latch's other pins (they become stable roots)
    CUT.clear(); CUT.update(ctlr); CUTONLY[0] = None
    iclt, rclt = cone(sg["ins"][pc], frozenset([cs]))
    TERMS.append(("ctl " + lname(next(iter(ctlr))), set(ctlr), frozenset([cs]), set(ctlr), None, iclt, rclt, set(ctlr), set()))
    CUT.clear()
    own = m2.group(1).replace("bridge_i.udut.", "")
    insts = sorted({mm.group(1) for u in isl0 for mm in [re.match(r"^bridge_i\.udut\.([A-Za-z0-9_]+)\.", ncell(u))] if mm
                    and not mm.group(1).startswith("ulink")} - {own})
    joins = {G[j]["out"] for j in range(len(G)) if G[j]["kind"] in ("lut5", "lut6") and G[j]["out"] in storage
             and any(re.search(r"bridge_i\.udut\.%s\.ujoin" % re.escape(i_), cellof(G[j])) for i_ in insts)}
    if joins: Ls = sorted({through(w) for j in joins for w in G[drv[j]]["ins"] if re.search(r"\.ctl\.", ncell(through(w)))})
    else:
        Ls = set()
        for i_ in insts:
            for gg in G:
                if gg["kind"] in ("lut5", "lut6") and cellof(gg) == "bridge_i.udut." + i_ + ".uor":
                    Ls |= {through(w) for w in gg["ins"] if constval(w) is None and through(w) in storage}
        Ls = sorted(Ls)
    for Lc in Ls:
        CUT.clear(); CUT.add(Lc); op2 = frozenset([cs]); CUTONLY[0] = set()
        for _ in range(4):
            i2, r2 = cone(sg["ins"][pc], op2)
            add = {r for r in r2 if r in storage and re.search(r"\.lat\.", ncell(r)) and r != cs and
                   any(through(w) == Lc for i, w in enumerate(G[drv[r]]["ins"]) if i not in fbpins(r))}
            if add <= set(op2): break
            op2 = frozenset(set(op2) | add); CUTONLY[0] = set(op2) - {cs}
        CUTONLY[0] = set(op2) - {cs}; i2, r2 = cone(sg["ins"][pc], op2)
        rs_ = ({r for r in r2 if not (r in storage and re.search(r"\.lat\.", ncell(r)))} - ctlr) | {Lc}
        TERMS.append(("feeder " + lname(Lc), {Lc}, op2, {Lc}, set(op2) - {cs}, i2, r2, rs_, set(ctlr)))
    CUT.clear(); CUTONLY[0] = None
    inst = None
else:
    inst = m1.group(1)
    joinL = {G[j]["out"] for j in range(len(G)) if G[j]["kind"] in ("lut5", "lut6") and G[j]["out"] in storage
             and re.search(re.escape(inst) + r"\.ujoin", cellof(G[j]))}
    if joinL:   # a compare with a join: one term per input link, launch = that link's ctl (steersafe's FIX 2026-11-20)
        kind = "compare"
        Ls = sorted({through(w) for j in joinL for w in G[drv[j]]["ins"] if re.search(r"\.ctl\.", ncell(through(w)))})
        if not Ls: sys.exit("compare's join reads no link ctl: not handled")
        for Lc in Ls:
            CUT.clear(); CUT.add(Lc); opn = frozenset()
            for _ in range(3):
                il, rl = cone(sg["ins"][pc], opn)
                new_opn = set(opn) | {r for r in rl if r in storage and re.search(r"\.lat\.", ncell(r)) and
                                      any(through(w) == Lc for i, w in enumerate(G[drv[r]]["ins"]) if i not in fbpins(r))}
                if new_opn == set(opn): break
                opn = frozenset(new_opn)
            rs_ = {r for r in rl if not (r in storage and re.search(r"\.lat\.", ncell(r)))}
            TERMS.append(("ctl " + lname(Lc), {Lc}, opn, {Lc}, None, il, rl, rs_, set()))
        CUT.clear()
    else:   # joinless compare: the input link's ctl, its operand latches opened, every root changes at the launch
        uor = [G[j] for j in range(len(G)) if G[j]["kind"] in ("lut5", "lut6") and cellof(G[j]) == inst + ".uor"]
        launch = {through(w) for gg in uor for w in gg["ins"] if constval(w) is None and through(w) in storage}
        if not launch: sys.exit("no launch found for %s" % inst)
        kind = "compare*"; CUT.clear(); CUT.update(launch); opened = frozenset()
        isl, roots = cone(sg["ins"][pc], opened)
        for _ in range(3):
            opn = set(opened)
            for r in roots:
                if r in storage and re.search(r"\.lat\.", ncell(r)):
                    L = G[drv[r]]; fb = fbpins(r)
                    if any(through(w) in launch for i, w in enumerate(L["ins"]) if i not in fb): opn.add(r)
            if opn == set(opened): break
            opened = frozenset(opn); isl, roots = cone(sg["ins"][pc], opened)
        TERMS.append(("ctl " + "|".join(lname(u) for u in launch), launch, opened, set(launch), None, isl, roots, set(roots), set()))
        CUT.clear()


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
  if min(margin) < 0: print("NOT EMITTED: negative margin"); return None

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
  steer_safe I%s hI%s N x hN hb hmem t0 E hS (by show t0 + 0 ≤ E; omega) hl0 hl1 hstore
    (fun u hu => by cases hu) hstab hhigh
""" % (sfx, sfx, doc, sfx, KN, KD, sfx, Smax, KA, nL, KA, nL, NS, sfx, KA, sfx, sorted(highS), KA + 1, KN, KD, sfx, sfx, sfx, KN, KD, sfx, sfx,
       sfx, sfx, sfx, sfx, Tlo, nReq, pr, nCond, pc, sfx, sfx)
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
nReq = src[pr]; nCond = src[pc]
res = []
for i, (tname, launch, opened, cutset, cutonly, isl, roots, rset, highS) in enumerate(TERMS):
    print("== term %s" % tname)
    r = build_term(tname, launch, opened, cutset, cutonly, isl, roots, rset, highS, "" if len(TERMS) == 1 else "_%d" % i)
    if r is None: sys.exit("NOT EMITTED: term %s has a negative margin" % tname)
    res.append(r)
gates = [gate_lean(gi) for gi in sorted(used)]
pcsl = ["def %s : List PinChain := %s" % (nm, t) for t, nm in sorted(pcs_defs.items(), key=lambda kv: int(kv[1][2:]))]
summary = "\n".join("- `setup%s`: term %s, cone %d gates, margin %d ps." % ("" if len(res) == 1 else "_%d" % i, r["name"], r["cone"], r["margin"]) for i, r in enumerate(res))
hdr = """import Formal.Band.SteerRace

/-!
# %s -- GENERATED by formal/tools-A/race/lean_steerrace.py (shard A)

%s

**Problem, plainly.** Branch steer `%s` (%s, condition `%s`, node %d; request from `%s`, node %d): when its launch
rises, the condition's cone recomputes and the request walks to the steer. Rule E: the condition must have settled at
the steer before the request arrives. Delays: the band-rewritten net, every corner `c` in `[0, 1]` (tonight to August,
%d slices), within-die scatter %d/%d. A compare with a join has one term per input link (the link's ctl as launch, its
operand latches opened, the other links' latches settled), as in B's steersafe.py.

**Proved** (each `setup*` from `SteerRace.steer_safe` and its `hI*` by `decide +kernel`; statements in the docstrings):
%s

**Not covered:** the premises (launch waveform, the join's return to zero, the operands' bundling); which value; the
hold half; that `coneOf` is the route's net (net.json; untrusted).
-/

namespace %s
open Formal.Target Formal.Timing.SpecChain Formal.Band.TabTree Formal.Band.TabMem Formal.Band.TabStable Formal.Band.SteerRace
""" % (A.ns, A.desc, lname(sg["out"]), kind, lname(nCond), nCond, lname(nReq), nReq, NS, KN, KD, summary, A.ns)
open(A.out, "w").write(hdr + "\n" + "\n".join(gates) + "\n\n" + "\n".join(pcsl) + "\n\n" +
                       "\n\n".join(r["body"] + "\n" + r["thm"] for r in res) + "\nend %s\n" % A.ns)
print("wrote %s: %d terms, %d gates, min margin %d ps" % (A.out, len(res), len(used), min(r["margin"] for r in res)))
