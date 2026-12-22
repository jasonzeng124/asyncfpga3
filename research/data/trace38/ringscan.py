#!/usr/bin/env python3
"""ringscan.py RTLDIR SCANDIR REPO [DYNALL] -- emitter scan for the M9 shape (trace38 task 4). Per kernel K in SCANDIR (emitscan38.sh's
K.v / K.form: the shipped seed-1 spec's form, MLIR and ENV), the request-flow graph of the kernel module's instances (port
directions from cells/rtl and the file's own bdc_* modules; `assign` aliases followed). Every bd_mux whose loop-back input
(y_req) is produced downstream of the mux is a loop header; its RING = instances on some mux -> y-producer path
(forward-reach(mux) & backward-reach(y-producer)). On each ring: the fused regions (ops from the emitter's "Fused region:"
comment; line elements AT THE EDGE RUNG: the s1 edge task's ladder.txt ("X ship->rung": the edge rung's value, else the ship value
from any rung's line; farm tasks in
$WD/farm/s1all, fold64's local one, collatz64's c64ladder.sh one), else (line not on the ladder, or no ladder: p8 / digitdiv)
the spec's SIZES start .vh, flagged "start" (the INPLACE sizer moves those a lot: quadrec UADDI8 61 -> 33 shipped).
Per kernel the loop region with the longest line ("body region", BR) and how many regions share its innermost ring.
M9 shape (varshift, measured): the loop-carried body is ONE fused stage whose own four-phase cycle (line rise + ~11.4 ns of
handshake and fall, varshift's measured split) is the iteration period. Estimate per kernel: LOC = 0.2986*E + 11.4 ns
(varshift's ns per element at meas and its handshake: HYPOTHESIS off varshift) vs Dynamatic's time per iteration of its most
executed loop = mean edge x cycles per iteration (DYNALL/K.est.txt, keep/dynest_all.sh). EST = LOC / that (a 1-loop
estimate: it ignores per-call cost and other loops; ours/Dyn at the edge, table_v30s, beside it)."""
import re, sys, os, glob, collections
def ports(text):
    d = {}
    for m in re.finditer(r"^module\s+(\w+)\s*(?:#\s*\((?:[^()]|\([^()]*\))*\))?\s*\((.*?)\);", text, re.S | re.M):
        pd = {}
        for pm in re.finditer(r"(input|output|inout)\s+wire\s*(?:\[[^\]]*\])?\s*(\w+)", m.group(2)): pd[pm.group(2)] = pm.group(1)
        d[m.group(1)] = pd
    return d
RTL, SC, REPO = sys.argv[1:4]; DYNALL = sys.argv[4] if len(sys.argv) > 4 else None
WD = os.path.join(os.environ["SHARED"], "helpers/trace38")
task = {}
for l in open(os.path.join(REPO, "research/data/headline38/ours_v30.tsv")).read().split("\n")[1:]:
    f = l.split("\t")
    if len(f) > 4 and f[4] == "1": task[f[3]] = os.path.join(WD, "farm/s1all/results/tfedge_%s/%s" % (f[0], f[1]))
task["fold64"] = os.path.join(WD, "farm/local/fold64_s1"); task["collatz64"] = os.path.join(WD, "farm/local/collatz64_s1")
def edge_sizes(K):
    d = task.get(K, ""); r = os.path.join(d, "result.txt"); L = os.path.join(d, "ladder.txt")
    if not (os.path.exists(r) and os.path.exists(L)): return None, {}
    m = re.search(r"edge=(\w+)", open(r).read())
    if not m: return None, {}
    e = m.group(1); out = {}; edge = {}
    for l in open(L):   # ship value of every laddered line from any rung's "X ship->rung"; the edge rung's value over it
        for mm in re.finditer(r"(\w+) (\d+)->(\d+)", l):
            out.setdefault(mm.group(1), int(mm.group(2)))
            if l.split()[:1] == [e]: edge[mm.group(1)] = int(mm.group(3))
    out.update(edge)
    return e, out
def dyn_ii(K):
    if not DYNALL or not os.path.exists(os.path.join(DYNALL, K + ".est.txt")): return None
    m = re.search(r"^cycles per iteration: ([\d.]+)", open(os.path.join(DYNALL, K + ".est.txt")).read(), re.M)
    return float(m.group(1)) if m else None
P = {}
for f in glob.glob(os.path.join(RTL, "*.v")) + glob.glob(os.path.join(RTL, "*", "*.v")): P.update(ports(open(f).read()))
dyn = collections.defaultdict(list)
for l in open(os.path.join(REPO, "research/data/headline38/dyn_v30s.tsv")).read().split("\n")[1:]:
    f = l.split("\t")
    if len(f) > 4 and f[2] == "OK": dyn[f[0]].append(float(f[4]) / 1000)
ratio = {}
for l in open(os.path.join(REPO, "research/data/headline38/table_v30s.txt")):
    m = re.match(r"\| (\w+) \| .*?\| \*\*([\d.]+)\*\*", l)
    if m: ratio[m.group(1)] = float(m.group(2))
NS_EL, HS = 0.2986, 11.4
rows = []
for kv in sorted(glob.glob(os.path.join(SC, "*.v"))):
    K = os.path.basename(kv)[:-2]; txt = open(kv).read(); MP = dict(P); MP.update(ports(txt))
    form, spec = open(kv[:-2] + ".form").read().split()[:2]
    sz = {}
    sp = open(os.path.join(REPO, spec)).read() if spec != "-" and os.path.exists(os.path.join(REPO, spec)) else ""
    m = re.search(r"^SIZES=(\S+)", sp, re.M)
    if m and os.path.exists(os.path.join(REPO, m.group(1))):
        for mm in re.finditer(r"`define BD_SZ_BRIDGE_I_UDUT_(\w+)\s+(\d+)", open(os.path.join(REPO, m.group(1))).read()): sz[mm.group(1)] = int(mm.group(2))
    rung, esz = edge_sizes(K); src = {}
    for k in sz: src[k] = "start"
    for k, v in esz.items(): sz[k] = v; src[k] = rung
    ops = {}
    for m in re.finditer(r"// Fused region: (.*?)\.\s+Generated.*?\nmodule (bdc_fused_\w+)", txt, re.S):
        ops[m.group(2)] = m.group(1).count("->") + 1
    km = re.search(r"^module bdc_%s\b.*?^endmodule" % re.escape(K), txt, re.S | re.M)
    if not km: print("%s: no kernel module" % K); continue
    body = km.group(0); alias = {}
    def find(x):
        while alias.get(x, x) != x: x = alias[x]
        return x
    for m in re.finditer(r"^\s*assign\s+(\w+)\s*=\s*(\w+)\s*;", body, re.M):
        if find(m.group(1)) != find(m.group(2)): alias[find(m.group(1))] = find(m.group(2))
    prod = {}; cons = collections.defaultdict(list); itype = {}; yin = {}
    for m in re.finditer(r"^\s*(\w+)\s*(?:#\s*\((?:[^()]|\([^()]*\))*\))?\s+(\w+)\s*\((.*?)\);", body, re.S | re.M):
        typ, inst, conn = m.groups()
        if typ in ("wire", "assign", "reg", "module"): continue
        itype[inst] = typ; pd = MP.get(typ, {})
        for pm in re.finditer(r"\.(\w+)\s*\(([^()]*)\)", conn):
            p, e = pm.groups()
            if "req" not in p: continue
            for n in [find(x) for x in re.findall(r"(?<!')\b([A-Za-z_]\w*)\b", e)]:
                if pd.get(p) == "output": prod[n] = inst
                elif pd.get(p) == "input":
                    cons[n].append(inst)
                    if typ == "bd_mux" and p == "y_req": yin[inst] = n
    succ = collections.defaultdict(set); pred = collections.defaultdict(set)
    for n, cs in cons.items():
        if n in prod:
            for c in cs: succ[prod[n]].add(c); pred[c].add(prod[n])
    def reach(s, nb, stop):
        seen = {s}; q = [s]
        while q:
            u = q.pop()
            for v in nb[u]:
                if v not in seen and v != stop: seen.add(v); q.append(v)
        return seen
    def el(i): return sz.get(i.upper(), 0)
    rings = []; rings_members = {}
    for mux, yn in yin.items():
        last = prod.get(yn)
        if last is None: continue
        F = reach(mux, succ, mux)
        if last not in F: continue
        ring = F & reach(last, pred, mux); rings_members[mux] = ring | {mux}
        regs = sorted([(el(i), ops[itype[i]], i) for i in ring if itype[i] in ops], reverse=True)
        rings.append((len(ring), mux, regs))
    loopregs = {}
    for L, mux, regs in rings:
        for e, o, i in regs: loopregs[i] = (e, o)
    if not loopregs:
        rows.append((K, form, len(rings), "-", 0, 0, 0, 0)); continue
    br = max(loopregs, key=lambda i: (loopregs[i][0], loopregs[i][1]))
    inner = min((r for r in rings if any(i == br for _, _, i in r[2])), key=lambda r: r[0])
    if os.environ.get("RINGSCAN_V") == K:   # debug: BR's innermost ring, its members by type
        print("RING %s %s: %s" % (K, inner[1], " ".join(sorted("%s:%s" % (i, itype[i]) for i in rings_members[inner[1]]))))
    rows.append((K, form, len(rings), br, loopregs[br][0], loopregs[br][1], len(inner[2]), inner[0], inner[1],
                 sum(e for e, _, _ in inner[2]), src.get(br.upper(), "?")))
print("# ringscan.py: K form loop_rings | body region BR (longest line at the edge rung on any loop ring): elements (source: edge"
      " rung name / start), ops | regions on BR's innermost ring, ring size (instances), header mux | LOC = 0.2986*E + 11.4 ns"
      " (varshift-measured constants, HYPOTHESIS elsewhere) | Dynamatic: mean edge ns x cycles per iteration (most executed loop)"
      " = ns per iteration | EST = LOC / Dyn ns per iteration | ours/Dyn at the edge (table_v30s)")
for r in sorted(rows, key=lambda r: -ratio.get(r[0], 0)):
    K = r[0]; d = sum(dyn[K]) / len(dyn[K]) if dyn.get(K) else float("nan"); ii = dyn_ii(K)
    di = "Dyn %5.2f x %6.3f = %6.2f" % (d, ii, d * ii) if ii else "Dyn %5.2f x   ?    =    ?  " % d
    if r[3] == "-":
        print("%-18s %-3s rings %2d | no fused region on a loop ring | %s | ours/Dyn %.3f" % (K, r[1], r[2], di, ratio.get(K, 0))); continue
    loc = NS_EL * r[4] + HS; shape = "M9-shape" if r[6] == 1 else "split   "
    est = "EST %.2f" % (loc / (d * ii)) if ii else "EST  ?  "
    print("%-18s %-3s rings %2d | BR %-12s %3d el (%-5s) %3d ops | %s ring %2d regions %3d inst %-7s | LOC %6.2f | %s | %s | ours/Dyn %.3f"
          % (K, r[1], r[2], r[3], r[4], r[10], r[5], shape, r[6], r[7], r[8], loc, di, est, ratio.get(K, 0)))
