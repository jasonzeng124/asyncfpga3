#!/usr/bin/env python3
"""aud_sta.py ENV ROUTED_JSON PRIMS_V PS7_V [--period PS] [--out PREFIX] -- auditor b3 (T273 B3), own static timing of the
GLS bench's clocked domain on netlist_baked.v.  Written from scratch: no import of research code (gsplit_lib, bench_sta).

Model (stated, so it can be compared):
  - netlist_baked.v parsed line by line (instances AND assign lines, which are counted and followed as zero-delay aliases);
    port directions from the Verilog module headers of PRIMS_V and PS7_V (not from a hand list).
  - clock: the BUFGCTRL O net; a pin's clock arrival = sum of ICBUF D from that net (BUFG delay common).
  - FID flop: node sees CK at +TCKI (1 when absent), D/CE/SR at +(T*I-1) (0); Q = CK pin + max(TCKQ, TCKI);
    setup: data pin arrival <= CK pin arrival + P - tsu (tsu = TSU or 25); hold: earliest >= CK arrival + thd (THD or 25).
  - comb: ICBUF D; LUT / SELMUX2_1 / CARRY4 arcs T<in><out> from the instance params, else the module default in PRIMS_V.
    An input pin with a live net and NO arc to an output is REPORTED (noarc), never silently dropped.
  - sources: bench-clock flop Q (non-kernel), PS7 outputs (PS7 MAXIGP0ACLK pin + 100 ps).  Async sources (kernel cells,
    latches, RAM/DSP, flops on other clocks / async-reset from async, harness comb loops) do NOT poison a pin: every net
    carries (sync min, sync max) over its synchronous paths AND a set of async source classes.  So a pin bench_sta calls
    "async" still gets its synchronous arrival checked here.
  - kernel comb cells are passed through for a second arrival ("via kernel comb") reported separately.
Outputs PREFIX.endpoints.tsv (one line per endpoint), PREFIX.summary.txt."""
import sys, re, json, os, collections, math

a = sys.argv[1:]
def opt(k, d):
    if k in a:
        i = a.index(k); v = a[i + 1]; del a[i:i + 2]; return v
    return d
PERIOD = int(opt("--period", "12000")); OUT = opt("--out", "aud_sta")
LAUNCHCELLS = opt("--launch-cells", None)   # file of netlist cell names: only those launch (or all but those, --launch-not)
LAUNCHRX = opt("--launch", None)   # regex on the launching cell's routed-json name (or PS7): only those launch
LAUNCHNOT = "--launch-not" in a
if LAUNCHNOT: a.remove("--launch-not")
env, rj, prims, ps7v = a[:4]

# ---- port directions from module headers ----
dirs = collections.defaultdict(dict)
txt = open(prims).read() + "\n" + open(ps7v).read()
for m in re.finditer(r"\bmodule\s+(\w+)\s*(#\s*\(.*?\)\s*)?\((.*?)\);(.*?)\bendmodule", txt, re.S):
    mod, hdr, body = m.group(1), m.group(3), m.group(4)
    cur = None
    for tok in re.split(r",", re.sub(r"//[^\n]*", "", hdr)):
        tok = tok.strip()
        mm = re.match(r"(input|output|inout)\b\s*(wire|reg)?\s*(\[[^\]]*\])?\s*(\w+)$", tok)
        if mm:
            cur = mm.group(1); dirs[mod][mm.group(4)] = cur
        elif re.match(r"^\w+$", tok) and cur:
            dirs[mod][tok] = cur
    if not dirs[mod]:   # non-ANSI header: declarations in the body
        for mm in re.finditer(r"^\s*(input|output)\s+(?:wire|reg)?\s*(\[[^\]]*\])?\s*([\w\s,]+);", body, re.M):
            for p in mm.group(3).split(","):
                dirs[mod][p.strip()] = mm.group(1)
# module default arcs
DEF = collections.defaultdict(dict)
for m in re.finditer(r"\bmodule\s+(\w+)\b(.*?)\bendmodule", txt, re.S):
    for k, v in re.findall(r"\b(T[A-Z0-9]+)\s*=\s*(-?\d+)", m.group(2)):
        DEF[m.group(1)].setdefault(k, int(v))

# ---- netlist ----
IRX = re.compile(r"^\s+(\w+)\s+(?:#\((.*)\)\s+)?(\\?\S+)\s+\((.*)\);\s*$")
PRX = re.compile(r"\.(\w+)\(([^()]*)\)")
ARX = re.compile(r"^\s*assign\s+(\S+)\s*=\s*(\S+)\s*;")
cells = {}; alias = {}; nassign = 0; unparsed = 0
for ln in open(os.path.join(env, "netlist_baked.v")):
    if ln.startswith("module") or ln.startswith("endmodule") or not ln.strip():
        continue
    mA = ARX.match(ln)
    if mA:
        nassign += 1; alias[mA.group(1)] = mA.group(2); continue
    if re.match(r"^\s*(wire|input|output|reg|`|//|\))", ln):
        continue
    m = IRX.match(ln.rstrip("\n"))
    if not m:
        unparsed += 1; continue
    typ, pr, name, body = m.groups()
    params = dict(PRX.findall(pr or ""))
    cells[name] = (typ, params, dict(PRX.findall(body)))
def canon(n):
    seen = 0
    while n in alias and seen < 100:
        n = alias[n]; seen += 1
    return n
CONST = lambda n: bool(re.match(r"^\d*'[bh][01]+$", n))
drv, rdr = {}, collections.defaultdict(list)
undir = collections.Counter()
for nm, (typ, params, ports) in cells.items():
    d = dirs.get(typ)
    if d is None:
        undir[typ] += 1; continue
    for p, n in ports.items():
        n = canon(n)
        if d.get(p) == "output":
            drv[n] = (nm, p)
        elif d.get(p) == "input":
            rdr[n].append((nm, p))
        else:
            undir[typ + "." + p] += 1

# ---- names ----
mod = list(json.load(open(rj))["modules"].values())[0]
bel2 = {c["attributes"].get("NEXTPNR_BEL"): cn for cn, c in mod["cells"].items() if c["attributes"].get("NEXTPNR_BEL")}
orig = {}
for ln in open(os.path.join(env, "names.map")):
    if ln.startswith("#"): continue
    x, _, y = ln.strip().partition(" ")
    if x.startswith("c_"): orig[x] = bel2.get(y, y)
netname = {}
for ln in open(os.path.join(env, "nets.map")):
    if ln.startswith("#"): continue
    x, _, y = ln.strip().partition(" ")
    netname[x] = y
KP = "bridge_i.udut."
def P(nm, k, dflt=None):
    typ, params, _ = cells[nm]
    v = params.get(k)
    if v is None:
        return DEF[typ].get(k, dflt)
    try:
        return int(v)
    except ValueError:
        return dflt

def chain(n):
    """(source net, sum of ICBUF D) through ICBUFs"""
    d = 0; n = canon(n); k = 0
    while n in drv and cells[drv[n][0]][0] == "ICBUF" and k < 1000:
        c = drv[n][0]; d += P(c, "D", 0); n = canon(cells[c][2]["I"]); k += 1
    return n, d

bufg = [nm for nm, c in cells.items() if c[0] == "BUFGCTRL"]
assert len(bufg) == 1, bufg
CLK = canon(cells[bufg[0]][2]["O"])
SEQ = {"SLICE_FFX"}; LAT = {"SLICE_LATX"}; COMB = {"SLICE_LUTX", "SELMUX2_1", "CARRY4"}
def kernel(nm): return orig.get(nm, "").startswith(KP)
LAUNCH = None
if LAUNCHCELLS:
    _lc = set(open(LAUNCHCELLS).read().split())
    LAUNCH = (lambda nm: nm not in _lc) if LAUNCHNOT else (lambda nm: nm in _lc)
elif LAUNCHRX:
    _lrx = re.compile(LAUNCHRX)
    LAUNCH = (lambda nm: not bool(_lrx.search(orig.get(nm, nm) if cells[nm][0] != "PS7_PS7" else "PS7"))) if LAUNCHNOT else \
             (lambda nm: bool(_lrx.search(orig.get(nm, nm) if cells[nm][0] != "PS7_PS7" else "PS7")))
def ffclk(nm):
    s, d = chain(cells[nm][2]["CK"]); return s, d
ps7 = [nm for nm, c in cells.items() if c[0] == "PS7_PS7"]
PCK = chain(cells[ps7[0]][2]["MAXIGP0ACLK"])[1] if ps7 else 0

# ---- harness comb loops (iterative Tarjan over non-kernel comb cells) ----
hcomb = [nm for nm, c in cells.items() if c[0] in COMB and not kernel(nm)]
hset = set(hcomb)
def comb_succ(nm):
    out = []
    typ, _, ports = cells[nm]
    for p, n in ports.items():
        if dirs[typ].get(p) != "output": continue
        n = canon(n)
        stack = [n]; seen = set()
        while stack:
            x = stack.pop()
            if x in seen: continue
            seen.add(x)
            for r, rp in rdr.get(x, []):
                if cells[r][0] == "ICBUF":
                    stack.append(canon(cells[r][2]["O"]))
                elif r in hset:
                    out.append(r)
    return out
succ = {c: comb_succ(c) for c in hcomb}
index, low, onst, st, loops, cnt = {}, {}, set(), [], set(), [0]
for v0 in hcomb:
    if v0 in index: continue
    work = [(v0, 0)]
    while work:
        v, i = work.pop()
        if i == 0:
            index[v] = low[v] = cnt[0]; cnt[0] += 1; st.append(v); onst.add(v)
        rec = False
        for j in range(i, len(succ[v])):
            w = succ[v][j]
            if w not in index:
                work.append((v, j + 1)); work.append((w, 0)); rec = True; break
            elif w in onst:
                low[v] = min(low[v], index[w])
        if rec: continue
        if low[v] == index[v]:
            comp = []
            while True:
                w = st.pop(); onst.discard(w); comp.append(w)
                if w == v: break
            if len(comp) > 1 or v in succ[v]: loops.update(comp)
        if work:
            u = work[-1][0]; low[u] = min(low[u], low[v])

# ---- source classification ----
# a value: (smin, smax, kmin, kmax, asy) -- sync-only arrival, arrival also through kernel comb, async classes
NONE = None
memo = {}
noarc = collections.Counter(); noarc_ex = {}
asyncsr = set()
def ff_is_bench(nm):
    s, _ = ffclk(nm)
    return s == CLK and not kernel(nm)
def src_val(n):
    """value at a net (without the ICBUF delay to the reading pin)"""
    if n in memo: return memo[n]
    memo[n] = ("CYCLE",)
    v = _src_val(n)
    memo[n] = v
    return v
def comb(vals):
    pass
def _src_val(n):
    if CONST(n): return None
    if n not in drv:
        return ("UNDRIVEN",)
    nm, p = drv[n]; typ, params, ports = cells[nm]
    if typ == "ICBUF":
        s, d = chain(n); v = src_val(s)
        return shift(v, d)
    if typ in ("PSEUDO_GND", "PSEUDO_VCC"): return None
    if typ in SEQ:
        s, dck = ffclk(nm)
        if s != CLK:
            return (None, None, None, None, frozenset(["ffclk:" + ("kernel" if kernel(nm) else "harness")]))
        if kernel(nm):
            return (None, None, None, None, frozenset(["kernelff_benchclk"]))
        if nm in asyncsr:
            return (None, None, None, None, frozenset(["asyncsr"]))
        if LAUNCH is not None and not LAUNCH(nm):
            return None
        tckq = P(nm, "TCKQ", 100); tcki = P(nm, "TCKI", -1); ak = tcki if tcki is not None and tcki >= 0 else 1
        t = dck + max(tckq, ak)
        return (t, t, t, t, frozenset())
    if typ == "PS7_PS7":
        if LAUNCH is not None and not LAUNCH(nm):
            return None
        t = PCK + 100
        return (t, t, t, t, frozenset())
    if typ in LAT: return (None, None, None, None, frozenset(["latch"]))
    if typ.startswith("RAMB") or typ.startswith("DSP"): return (None, None, None, None, frozenset(["ramdsp"]))
    if typ == "BUFGCTRL": return (None, None, None, None, frozenset(["clock"]))
    if typ in COMB:
        if nm in loops:
            return (None, None, None, None, frozenset(["hloop"]))
        k = kernel(nm)
        smin = smax = kmin = kmax = None; asy = set(); live = False
        for ip, inet in ports.items():
            if dirs[typ].get(ip) != "input": continue
            inet = canon(inet)
            if CONST(inet): continue
            dl = P(nm, "T%s%s" % (ip, p))
            s, d = chain(inet); v = src_val(s)
            if v is None: continue
            if dl is None:
                # no arc from this input to this output: is there an arc to ANY output?
                anyarc = any(P(nm, "T%s%s" % (ip, op)) is not None for op, dd in dirs[typ].items() if dd == "output")
                if not anyarc and v is not None:
                    noarc[typ + "." + ip] += 1; noarc_ex.setdefault(typ + "." + ip, nm)
                continue
            if v[0] in ("UNDRIVEN", "CYCLE"):
                asy.add(v[0].lower()); continue
            _, _, vkmin, vkmax, vasy = v
            vsmin, vsmax = v[0], v[1]
            asy |= vasy
            if vsmin is not None and not k:
                smin = vsmin + d + dl if smin is None else min(smin, vsmin + d + dl)
                smax = vsmax + d + dl if smax is None else max(smax, vsmax + d + dl)
            if vkmin is not None:
                kmin = vkmin + d + dl if kmin is None else min(kmin, vkmin + d + dl)
                kmax = vkmax + d + dl if kmax is None else max(kmax, vkmax + d + dl)
        if k:
            asy.add("kernelcomb")
        return (smin, smax, kmin, kmax, frozenset(asy))
    return (None, None, None, None, frozenset(["other:" + typ]))
def shift(v, d):
    if v is None or v[0] in ("UNDRIVEN", "CYCLE"): return v
    f = lambda x: None if x is None else x + d
    return (f(v[0]), f(v[1]), f(v[2]), f(v[3]), v[4])
def pin_val(n):
    n = canon(n)
    if CONST(n): return None
    s, d = chain(n)
    return shift(src_val(s), d)

sys.setrecursionlimit(1000000)
import threading
threading.stack_size(512 * 1024 * 1024)
res = {}
def main():
    # async SR from an async source: fixed point
    while True:
        memo.clear()
        more = set()
        for nm, (typ, params, ports) in cells.items():
            if typ in SEQ and params.get("ASYNC") == "1'b1" and ff_is_bench(nm) and nm not in asyncsr:
                v = pin_val(ports.get("SR", "1'b0"))
                if v is not None and (v[0] in ("UNDRIVEN", "CYCLE") or v[4]):
                    more.add(nm)
        if not more: break
        asyncsr.update(more)
    memo.clear()
    rows = []
    for nm, (typ, params, ports) in sorted(cells.items()):
        if typ in SEQ and ff_is_bench(nm) and nm not in asyncsr:
            _, ick = ffclk(nm)
            tsu = P(nm, "TSU", 0) or 25; thd = P(nm, "THD", 0) or 25
            for p in ("D", "CE", "SR"):
                if p not in ports: continue
                n = ports[p]
                kind = "SRasync" if (p == "SR" and params.get("ASYNC") == "1'b1") else p
                v = pin_val(n)
                rows.append(("FF", nm, kind, v, ick, tsu, thd, 1))
        elif typ == "PS7_PS7":
            for p, n in ports.items():
                if dirs[typ].get(p) != "input": continue
                if not re.match(r"MAXIGP0(RDATA|RVALID|BVALID|ARREADY|AWREADY|WREADY|BID|RID|RRESP|BRESP|RLAST)", p): continue
                v = pin_val(n)
                rows.append(("PS7", nm, p, v, PCK, 0, 0, 1))
    res["rows"] = rows
t = threading.Thread(target=main); t.start(); t.join()
rows = res["rows"]

def qn(nm):
    typ, _, ports = cells[nm]
    q = ports.get("Q")
    return netname.get(q, orig.get(nm, nm)) if q else orig.get(nm, nm)
with open(OUT + ".endpoints.tsv", "w") as f:
    f.write("# kind cell pin name smin smax req_setup(=smax-ick+tsu) setup_slack@%d hold_slack kmax req_via_kernelcomb async_classes\n" % PERIOD)
    for kind, nm, p, v, ick, tsu, thd, _ in rows:
        if v is None:
            f.write("%s\t%s\t%s\t%s\tCONST\n" % (kind, nm, p, qn(nm) if kind == "FF" else p)); continue
        if v[0] in ("UNDRIVEN", "CYCLE"):
            f.write("%s\t%s\t%s\t%s\t%s\n" % (kind, nm, p, qn(nm) if kind == "FF" else p, v[0])); continue
        smin, smax, kmin, kmax, asy = v
        req = None if smax is None else smax - ick + tsu
        hs = None if smin is None else smin - (ick + thd)
        kreq = None if kmax is None else kmax - ick + tsu
        f.write("%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n" % (kind, nm, p, qn(nm) if kind == "FF" else p, smin, smax, req,
                None if req is None else PERIOD - req, hs, kmax, kreq, ",".join(sorted(asy)) or "-"))
c = collections.Counter()
for kind, nm, p, v, ick, tsu, thd, _ in rows:
    c[(kind, "const" if v is None else v[0] if v[0] in ("UNDRIVEN", "CYCLE") else ("sync+async" if v[4] and v[0] is not None else "async-only" if v[4] else "sync" if v[0] is not None else "none"))] += 1
with open(OUT + ".summary.txt", "w") as f:
    f.write("cells %d assigns %d unparsed_lines %d undirected %s\n" % (len(cells), nassign, unparsed, dict(undir)))
    f.write("clock net %s PCK %d harness comb %d loops %d asyncsr flops %d\n" % (CLK, PCK, len(hcomb), len(loops), len(asyncsr)))
    f.write("endpoint classes %s\n" % dict(sorted(c.items())))
    f.write("noarc inputs (live net, no arc to any output) %s examples %s\n" % (dict(noarc), noarc_ex))
print(open(OUT + ".summary.txt").read())
# araddr-class flops, identified functionally: a bench flop whose D cone (through harness comb) reaches a PS7 ARADDR / ARID output
ar = []
for nm, (typ, params, ports) in cells.items():
    if typ in SEQ and ff_is_bench(nm):
        st_ = [canon(ports["D"])]; seen = set(); hit = False
        while st_ and not hit:
            n = chain(st_.pop())[0]
            if n in seen or n not in drv: continue
            seen.add(n); c_, p_ = drv[n]
            if cells[c_][0] == "PS7_PS7" and re.match(r"MAXIGP0AR(ADDR|ID)", p_): hit = True
            elif cells[c_][0] in COMB and not kernel(c_) and len(seen) < 50:
                st_.extend(canon(x) for q, x in cells[c_][2].items() if dirs[cells[c_][0]].get(q) == "input")
        if hit: ar.append(nm)
open(OUT + ".araddr_cells.txt", "w").write("\n".join(sorted(ar)) + "\n")
print("araddr-class flops (D cone reaches PS7 ARADDR/ARID):", len(ar), [qn(x) for x in sorted(ar)][:40])
