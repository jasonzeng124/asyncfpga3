#!/usr/bin/env python3
"""tools-A/race/lean_ramrace.py MDIR SITE LAUNCH --out FILE --ns NAME [--su PS]  (shard A, 2026-11-29; UNTRUSTED
extraction: Lean checks everything it emits)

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
ap = argparse.ArgumentParser()
ap.add_argument("mdir"); ap.add_argument("site"); ap.add_argument("launch")
ap.add_argument("--out", required=True); ap.add_argument("--ns", required=True)
ap.add_argument("--su", type=int, default=None)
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

ram = [g for g in G if g["kind"] == "ram" and g["ram"]["site"] == A.site]
if not ram: sys.exit("no RAMB18 gate at " + A.site)
r0 = ram[0]; clk = r0["ins"][0]; setup = r0["ram"]["setup"]
pins = sorted({u for g in ram for p, u in enumerate(g["ins"]) if p >= 2 and constval(u) is None})

# ---- clock side -----------------------------------------------------------------------------------------------
BIG = 10 ** 9
rowsC = []   # dicts: gi, pcs, ps, rk
consts = {}  # const node -> gate index
gi = drv[clk]; assert G[gi]["kind"] in ("pip", "hop")
pcs = [chain(G[gi]["ins"][0])]
walk = [(gi, pcs, [0])]
u = pcs[0][0]; claimnode = None; zeros = []; orrow = None
for _ in range(100):
    gi = drv.get(u)
    if gi is None or G[gi]["kind"] not in ("lut5", "lut6"): sys.exit("clock walk reached %s (%s)" % (names[u], G[gi]["kind"] if gi is not None else "-"))
    g = G[gi]; pcs = pcs_of(gi); k = len(g["ins"])
    cp = {j: constval(g["ins"][j]) for j in range(k) if constval(g["ins"][j]) is not None}
    for j in cp: consts[pcs[j][0]] = drv[pcs[j][0]]
    if u in storage and len(walk) > 1:
        sys.exit("clock walk reached storage node %s before an OR of claims (single-claim port: not handled)" % lname(u))
    single = [q for q in range(k) if q not in cp and pcs[q][0] != u and forces(g, upd(cp, q, 0), 0)]
    if single:
        best = None
        for q in single:
            score = (1 if "chain" in lname(pcs[q][0]) else 0, -q)
            if best is None or score > best[0]: best = (score, q)
        q = best[1]
        walk.append((gi, pcs, [q] + sorted(cp)))
        u = pcs[q][0]; continue
    # the OR of claims
    ws = [q for q in range(k) if q not in cp]
    hits = [q for q in ws if A.launch in lname(pcs[q][0])]
    if len(hits) != 1: sys.exit("OR %s: launch %r matches %d of its claims %s" % (g["name"], A.launch, len(hits), [lname(pcs[q][0]) for q in ws]))
    asg = dict(cp); asg.update({q: 0 for q in ws})
    if not forces(g, asg, 0): sys.exit("OR %s: all claims at 0 do not force 0" % g["name"])
    claimnode = pcs[hits[0]][0]
    zeros = [pcs[q][0] for q in ws if q != hits[0]]
    walk.append((gi, pcs, ws + sorted(cp)))
    break
else:
    sys.exit("clock walk too long")
walk.reverse()   # OR first

# ---- data side: payload pins whose driving LUT reads the claim ------------------------------------------------
dtabs = []; refused = []; notsw = []
for pn in pins:
    gi = drv.get(pn)
    if gi is None or G[gi]["kind"] not in ("pip", "hop"): refused.append((names[pn], "not driven by routing")); continue
    fpcs = [chain(G[gi]["ins"][0])]
    lut = drv.get(fpcs[0][0])
    if lut is None or G[lut]["kind"] not in ("lut5", "lut6"): refused.append((names[pn], "routing does not start at a LUT")); continue
    g = G[lut]; pcs = pcs_of(lut); k = len(g["ins"])
    srcs = [p[0] for p in pcs]
    if claimnode not in srcs: continue   # not switched by this claim
    cp = {j: constval(g["ins"][j]) for j in range(k) if constval(g["ins"][j]) is not None}
    base = dict(cp)
    for j in range(k):
        if srcs[j] == claimnode: base[j] = 1
        elif srcs[j] in zeros: base[j] = 0
    found = None
    for d in range(k):
        if d in base: continue
        if forces(g, upd(base, d, 0), 0) and forces(g, upd(base, d, 1), 1): found = d; break
    if found is None:
        # not switched at all? (claim 0 vs 1, the other claims at 0, constants fixed, every other pin free)
        free = [j for j in range(k) if j not in base]
        init = int(g["init"]); cl = [j for j in range(k) if srcs[j] == claimnode]
        sw = False
        for fa in range(1 << len(free)):
            a0 = sum(((fa >> i) & 1) << free[i] for i in range(len(free))) + sum(b << j for j, b in base.items() if j not in cl)
            a1 = a0 + sum(1 << j for j in cl)
            if ((init >> a0) & 1) != ((init >> a1) & 1): sw = True; break
        if not sw: notsw.append(names[pn]); continue
        refused.append((names[pn], "switched by the claim, but no single pin decides the LUT with the claim at 1")); continue
    for j in cp: consts[pcs[j][0]] = drv[pcs[j][0]]
    dtabs.append({"pin": pn, "fgi": gi, "fpcs": fpcs, "lut": lut, "pcs": pcs, "ps": sorted(base) + [found],
                  "dsrc": srcs[found], "claimpins": [j for j in range(k) if srcs[j] == claimnode],
                  "zpins": [j for j in range(k) if srcs[j] in zeros], "dpin": found})
if not dtabs: sys.exit("no payload pin is switched by the claim through one LUT; refused: %s" % refused)

# ---- windows (per slice k of the corner range; the premises are global) --------------------------------------
cnodes = set(consts)
def clock_windows(k, KA, aoZ, Ez=None):
    ao = {claimnode: 0}; bo = {claimnode: KA}
    for z in zeros: ao[z] = aoZ; bo[z] = Ez
    for c in cnodes: ao[c] = 0; bo[c] = BIG
    rows = []
    for gi, pcs, ps in walk:
        a = max(ao[pcs[j][0]] + Up(k, gi, pcs, j) for j in ps)
        b = min((bo[pcs[j][0]] + Lp(k, gi, pcs, j)) for j in ps if bo[pcs[j][0]] is not None)
        ao[G[gi]["out"]] = a; bo[G[gi]["out"]] = b
        rows.append((gi, pcs, ps, a, b))
    zend = 0
    for gi, pcs, ps, a, b in rows:
        for j in ps:
            if pcs[j][0] in zeros: zend = max(zend, b - Lp(k, gi, pcs, j))
    return rows, zend
or_gi, or_pcs, or_ps = walk[0]
zst = []
for k in range(NS):
    ao_or = max([Up(k, or_gi, or_pcs, j) for j in or_ps if or_pcs[j][0] == claimnode or or_pcs[j][0] in cnodes])
    zst += [max(0, ao_or - Up(k, or_gi, or_pcs, j)) for j in or_ps if or_pcs[j][0] in zeros]
aoZ0 = min(zst) if zst else 0
# KA: every slice's clock-low window [aClk_k, KA + sumL_k] must contain the global start aClkG = max_k aClk_k, so that
# the theorem's te range (from aClkG on) holds every clock rise the claim causes, in every slice
aCk, sLk = [], []
for k in range(NS):
    rr, _ = clock_windows(k, 0, aoZ0)
    aCk.append(rr[-1][3]); sLk.append(rr[-1][4])
KA = max(0, max(aCk) - min(sLk))
for d in dtabs:
    lut, pcs = d["lut"], d["pcs"]; allowD = []
    for k in range(NS):
        a = max([KA + 1 + Up(k, lut, pcs, j) for j in d["claimpins"]] + [Up(k, lut, pcs, j) for j in d["ps"] if pcs[j][0] in cnodes])
        zst += [max(0, a - Up(k, lut, pcs, j)) for j in d["zpins"]]
        allowD.append(max(0, a - Up(k, lut, pcs, d["dpin"])))
    d["aoD"] = min(allowD)
aoZ = min(zst) if zst else 0
slC = []; Eclk = 0
for k in range(NS):
    rows, zend = clock_windows(k, KA, aoZ, None)
    slC.append(rows); Eclk = max(Eclk, zend)
aClkG = max(r[-1][3] for r in slC)
role = lambda n: "A" if "ADDR" in n else "W" if "WE" in n else "D"
for d in dtabs:
    lut, pcs = d["lut"], d["pcs"]; d["ao_lut"] = []; d["ao_pin"] = []
    for k in range(NS):
        a = max([KA + 1 + Up(k, lut, pcs, j) for j in d["claimpins"]] + [aoZ + Up(k, lut, pcs, j) for j in d["zpins"]] +
                [d["aoD"] + Up(k, lut, pcs, d["dpin"])] + [Up(k, lut, pcs, j) for j in d["ps"] if pcs[j][0] in cnodes])
        d["ao_lut"].append(a); d["ao_pin"].append(a + Up(k, d["fgi"], d["fpcs"], 0))
    sraw = setup[role(names[d["pin"]])]
    d["su"] = A.su if A.su is not None else -(-(KD + KN) * sraw // KD)   # ceil((1 + kappa) setup)
su = max(d["su"] for d in dtabs)
Smax = max([2 * cStartN(gi, pcs) for gi, pcs, ps in walk] +
           [2 * cStartN(d["lut"], d["pcs"]) for d in dtabs] + [2 * cStartN(d["fgi"], d["fpcs"]) for d in dtabs] + [0])
margin = {(k, i): slC[k][-1][4] + 1 - su - d["ao_pin"][k] for k in range(NS) for i, d in enumerate(dtabs)}

# ---- report --------------------------------------------------------------------------------------------------
print("site %s, launch %s (node %d %s), other claims held at 0: %s" % (A.site, lname(claimnode), claimnode, names[claimnode], [lname(z) for z in zeros]))
print("kappa %d/%d, %d corner slice(s); clock side: %d gates (OR first): %s" % (KN, KD, NS, len(walk), " -> ".join(G[w[0]]["name"].split()[-1][:28] for w in walk)))
print("  KA %d, aClkG %d, Eclk %d, aoZ %d, Smax %d, su %d" % (KA, aClkG, Eclk, aoZ, Smax, su))
for k in range(NS):
    print("  slice %d/%d: clock pin 0 on [t0 + %d, t0 + %d] (to the claim's rise + %d)" % (k, NS, slC[k][-1][3], slC[k][-1][4], slC[k][-1][4] - KA - 1))
worst = min(margin.values())
for i, d in enumerate(dtabs):
    mk = min(range(NS), key=lambda k: margin[(k, i)])
    print("  %-40s LUT %s pin %d <- %s: address source from %+d ps of the claim's rise; worst slice %d: settled at claim + %d, margin %+d ps" % (
        names[d["pin"]], G[d["lut"]]["name"], d["dpin"], lname(d["dsrc"]), d["aoD"] - KA - 1, mk, d["ao_pin"][mk] - KA - 1, margin[(mk, i)]))
for n, why in refused: print("  REFUSED %s: %s" % (n, why))
if notsw: print("  not switched by this claim (the other claims at 0): %d pins: %s" % (len(notsw), " ".join(n.split("_")[-1] for n in notsw)))
print("min margin %+d ps" % worst)

# ---- emit ----------------------------------------------------------------------------------------------------
used = set()
def gref(gi): used.add(gi); return "g%d" % gi
def pcs_lean(pcs): return "[" + ", ".join("⟨%d, [%s]⟩" % (s, ", ".join(gref(c) for c in cs)) for s, cs in pcs) + "]"
def row_lean(gi, pcs, ps, a, b, rk):
    return "{ gate := %s, pcs := %s, ps := %s, ao := %d, bo := %d, rk := %d }" % (gref(gi), pcs_lean(pcs), list(ps), a, b, rk)
crow = [row_lean(cg, [], [], 0, BIG, 0) for c, cg in sorted(consts.items())]
rowsC_l = []
for k in range(NS):
    rs = list(crow) + [row_lean(gi, pcs, ps, a, b, i + 1) for i, (gi, pcs, ps, a, b) in enumerate(slC[k])]
    rowsC_l.append("[" + ",\n      ".join(rs) + "]")
rootsC_l = ["{ node := %d, ao := 0, bo := %d }" % (claimnode, KA)] + ["{ node := %d, ao := %d, bo := %d }" % (z, aoZ, Eclk) for z in zeros]
onesC = sorted(c for c in consts if int(G[consts[c]]["init"]) & 1)
rowsA_l = []
for k in range(NS):
    per = []
    for d in dtabs:
        rs = [row_lean(consts[c], [], [], 0, 0, 0) for c in sorted({d["pcs"][j][0] for j in d["ps"]} & cnodes)]
        rs.append(row_lean(d["lut"], d["pcs"], d["ps"], d["ao_lut"][k], 0, 1))
        rs.append(row_lean(d["fgi"], d["fpcs"], [0], d["ao_pin"][k], 0, 2))
        per.append("[" + ",\n        ".join(rs) + "]")
    rowsA_l.append("[" + ",\n      ".join(per) + "]")
rootsA_l, onesA_l, datA_l = [], [], []
for d in dtabs:
    rq = ["{ node := %d, ao := %d, bo := 0 }" % (claimnode, KA + 1)] + \
         ["{ node := %d, ao := %d, bo := 0 }" % (z, aoZ) for z in zeros if z in [d["pcs"][j][0] for j in d["zpins"]]] + \
         ["{ node := %d, ao := %d, bo := 0 }" % (d["dsrc"], d["aoD"])]
    rootsA_l.append("[" + ", ".join(rq) + "]")
    onesA_l.append(sorted([claimnode] + [c for c in cnodes if int(G[consts[c]]["init"]) & 1]))
    datA_l.append(sorted([d["dsrc"], G[d["lut"]]["out"], d["pin"]]))

def gate_lean(gi):
    g = G[gi]
    arcs = ", ".join("⟨%d, %d, %d, %d⟩" % (e["fmin"], e["fmax"], e["smin"], e["smax"]) for e in g["arcs"])
    return "def g%d : Gate := { name := %s, k := %d, init := %d, ins := %s, arcs := [%s], out := %d }" % (
        gi, json.dumps(g["name"]), len(g["ins"]), int(g["init"]), list(g["ins"]), arcs, g["out"])

body = ["/-- The table (generated). -/", "def I : Inst where",
        "  kn := %d" % KN, "  kd := %d" % KD, "  n := %d" % NS,
        "  rowsC := [" + ",\n    ".join(rowsC_l) + "]",
        "  rootsC := [" + ", ".join(rootsC_l) + "]",
        "  onesC := %s" % onesC, "  nClaim := %d" % claimnode, "  zeros := %s" % zeros, "  aoZ := %d" % aoZ,
        "  KA := %d" % KA, "  nClk := %d" % clk, "  aClkG := %d" % aClkG, "  Smax := %d" % Smax, "  Eclk := %d" % Eclk,
        "  su := %d" % su,
        "  rowsA := [" + ",\n    ".join(rowsA_l) + "]",
        "  rootsA := [" + ",\n    ".join(rootsA_l) + "]",
        "  onesA := %s" % onesA_l, "  datA := %s" % datA_l,
        "  dsrc := %s" % [d["dsrc"] for d in dtabs], "  aoD := %s" % [d["aoD"] for d in dtabs],
        "  apin := %s" % [d["pin"] for d in dtabs]]
gates = [gate_lean(gi) for gi in sorted(used)]
nA = len(dtabs)
pinlist = "\n".join("- %d `%s`: address source %d `%s`, from `t0 + %d` (%+d ps from the claim's rise); worst slice %d, margin %d ps." % (
    d["pin"], names[d["pin"]], d["dsrc"], lname(d["dsrc"]), d["aoD"], d["aoD"] - KA - 1,
    min(range(NS), key=lambda k: margin[(k, i)]), min(margin[(k, i)] for k in range(NS))) for i, d in enumerate(dtabs))
slicelist = "; ".join("[%d/%d, %d/%d]: clock 0 until the claim's rise + %d" % (k, NS, k + 1, NS, slC[k][-1][4] - KA - 1) for k in range(NS))
zl = ", ".join("`%s` (node %d)" % (lname(z), z) for z in zeros)
hdr = """import Formal.Band.RamSetup

/-!
# %s -- GENERATED by formal/tools-A/race/lean_ramrace.py (shard A, 2026-11-29)

%s

**Problem, plainly.** RAMB18 %s (`%s`) on this route: when the port's claim `%s` (node %d) rises, the RAM's clock
rises a few ns later; the %d address pins the claim switches must already show the new address, for the RAM's setup
time, before that. Delays: the band-rewritten net, every arc anywhere in its band at any corner `c` in `[0, 1]`
(tonight's operating point to August's), within-die scatter %d/%d (`pk %d %d`).

**Proved** (`setup`, from `RamSetup.ram_setup` and `hI : instOK I = true` by `decide +kernel`; the corner range is cut
into %d slice(s), one table each): in every behaviour `x` of every well-formed net containing the %d listed gates
(`coneOf I`), if the claim is 0 on `[t0, t0 + %d]` and 1 on `[t0 + %d, t1]`, the other claims (%s) are 0 on
`[t0 + %d, t1]`, each address source holds its value from its start on until `t1`, `%d <= t0` and `t0 + %d <= t1`,
then at every time `te` in `[t0 + %d, t1]` at which the clock pin (node %d) is 1, every listed address pin shows its
source's value during `[te - %d, te]` (%d ps = (1 + kappa) x the RAM's setup time). Slices: %s.
Minimum margin over pins and slices: %d ps.

Address pins:
%s

**Not covered:** the payload pins the claim does not switch; RAM hold and clock-to-out; that the clock does rise;
the premises (the claim's waveform, the other claims at 0, the address sources stable: the port's own bundling and
arbitration); that `coneOf I` really is the route's net (the generator reads net.json; untrusted).
-/

namespace %s
open Formal.Target Formal.Timing.SpecChain Formal.Band.TabTree Formal.Band.RamSetup
""" % (A.ns, A.desc, A.site, r0["ram"].get("json_cell", A.site).replace("bridge_i.udut.", ""), lname(claimnode), claimnode,
       nA, KN, KD, KN, KD, NS, len(used), KA, KA + 1, zl, aoZ, Smax, Eclk, aClkG, clk, su, su, slicelist, worst, pinlist, A.ns)
thm = """
theorem hI : instOK I = true := by decide +kernel

theorem setup (N : Net) (x : Beh) (hN : N.WF) (hb : Behaves (pk %d %d) N x) (hmem : ∀ g ∈ coneOf I, g ∈ N.gates)
    (t0 t1 : Nat) (hS : %d ≤ t0) (h01 : t0 + %d ≤ t1) (vs : Nat → Bool)
    (hcl0 : ∀ t, t0 ≤ t → t ≤ t0 + %d → x %d t = false)
    (hcl1 : ∀ t, t0 + %d + 1 ≤ t → t ≤ t1 → x %d t = true)
    (hzero : ∀ u ∈ (%s : List Nat), ∀ t, t0 + %d ≤ t → t ≤ t1 → x u t = false)
    (hdat : ∀ i, i < %d → ∀ t, t0 + (%s : List Nat).getD i 0 ≤ t → t ≤ t1 → x ((%s : List Nat).getD i 0) t = vs i)
    (te : Nat) (hte0 : t0 + %d ≤ te) (hte1 : te ≤ t1) (hclk : x %d te = true) :
    ∀ i, i < %d → ∀ t, te - %d ≤ t → t ≤ te → x ((%s : List Nat).getD i 0) t = vs i :=
  ram_setup I hI N x hN hb hmem t0 t1 hS h01 vs hcl0 hcl1 hzero hdat te hte0 hte1 hclk

end %s
""" % (KN, KD, Smax, Eclk, KA, claimnode, KA, claimnode, zeros, aoZ, nA, [d["aoD"] for d in dtabs], [d["dsrc"] for d in dtabs],
       aClkG, clk, nA, su, [d["pin"] for d in dtabs], A.ns)
if worst < 0:
    print("NOT EMITTED: the margin is negative (%d ps); instOK would be false" % worst)
    sys.exit(2)
open(A.out, "w").write(hdr + "\n" + "\n".join(gates) + "\n\n" + "\n".join(body) + "\n" + thm)
print("wrote %s: %d gates, %d clock rows per slice, %d address tables, %d slice(s)" % (A.out, len(used), len(walk) + len(crow), nA, NS))
