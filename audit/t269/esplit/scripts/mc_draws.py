#!/usr/bin/env python3
"""T269 esplit: what split between ONE rule E row's two paths can research's m50 draw model produce?
usage: mc_draws.py DUMP ROWKEY XRAY.sdf WORK ORIG_JSON N
  - the two paths from the patched skew.py's dump (as pathsum.py), arcs' FAST_MIN / SLOW_MAX from the route's xray SDF;
  - the m50 model exactly as bench_gate_m50.sh + gen.py apply it, per arc:
      d = (lo + b (hi - lo)) * region(inst) * s,  b = chains band for a chain LUT (its IOPATH and the wire into it),
      CELLTYPE band for other IOPATHs (CARRY4 / SELMUX2_1 / SLICE_FFX / RAMB), 'rest' otherwise;
      region = gen.RegionModel(json, 0.02, seed K) per 10x10-slice region (both arc kinds);
      s = gen.WireModel(json, 0.126, K).factor(sink) for an INTERCONNECT (per-pip, hashed: exact), and for an IOPATH an
          independent 1 + 0.126 N(0,1) (gen.py draws it from one stream in SDF file order: here i.i.d. from a stream
          seeded by K -- the same distribution, NOT the same numbers as the farm's draw K);
  - draws K = 10000 + 100 s + j (s = 1..N/4, j = 1..4), N in total; s = 1 = the farm record's K 10101..10104.
Prints per draw (first 8) and the distribution of t_req / t_sel / raw margin and of ks/kr (relative to FAST_MIN)."""
import json, math, os, random, re, subprocess, sys
dump, key, xs, W, OJ, N = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4], sys.argv[5], int(sys.argv[6])
HERE = os.path.dirname(os.path.abspath(__file__))
sys.argv = [sys.argv[0], "sdf", dump, key, xs]
# reuse pathsum.py's parsing (paths, SDF triples) without its printing
src = open(os.path.join(HERE, "pathsum.py")).read().split('if mode == "sdf":')[0]
g = {"__name__": "ps", "__file__": os.path.join(HERE, "pathsum.py")}
exec(compile(src, "pathsum.py", "exec"), g)
RA, SA, CHAIN, m50 = g["RA"], g["SA"], g["CHAIN"], g["m50"]
unesc = lambda s: s.replace("\\", "")
IC, IO, CT = {}, {}, {}
inst = ct = None
for line in open(xs):
    m = re.search(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\((\d+):(\d+):(\d+)\)", line)
    if m: IC[unesc(m[2])] = (int(m[3]), int(m[5])); continue
    m = re.search(r'\(CELLTYPE\s+"([^"]*)"\)', line)
    if m: ct = m[1]; continue
    m = re.search(r"\(INSTANCE\s*(.*?)\)", line)
    if m: inst = unesc(m[1].strip()); CT[inst] = ct; continue
    m = re.search(r"\(IOPATH\s+(\S+)\s+(\S+)\s+\((\d+):(\d+):(\d+)\)", line)
    if m: IO[(inst, m[1], m[2])] = (int(m[3]), int(m[5]))
bel = {n: c["attributes"].get("NEXTPNR_BEL", "?") for n, c in
       list(json.load(open(OJ))["modules"].values())[0]["cells"].items()}
os.environ["GLS_WORK"] = W
sys.path.insert(0, "/tmp/bot/t269/esplit/src/cells/gls")
import gen   # noqa: E402  (module-level config only; main() not run)
WJ = os.path.join(W, "routed.json")


def arcinfo(a):
    if a[0] == "IC":
        lo, hi = IC[a[2]]; i = a[2].rpartition("/")[0]
        return lo, hi, i, None, nm(i) + "/" + a[2].rpartition("/")[2]
    lo, hi = IO[(a[1], a[2], a[3])]
    return lo, hi, a[1], CT.get(a[1]), None


if not os.path.exists(WJ): WJ = W            # smoke test: W may be a routed json itself (original names)
REG = gen.RegionModel(WJ, 0.02, "1", 10)
ORIGNAMES = any(n.startswith("bridge_i.") for n in REG.cells)
nm = (lambda i: i) if ORIGNAMES else (lambda i: bel.get(i, "?"))
WIRE = gen.WireModel(WJ, 0.126, "1")
RI = [arcinfo(a) for a in RA]; SI = [arcinfo(a) for a in SA]
fm = (sum(x[0] for x in RI), sum(x[0] for x in SI))


def draw(K, scatter=True):
    p = m50("prime_bench_gen", K)
    reg, wire = REG, WIRE
    reg.seed, reg.cache, wire.seed = str(K), {}, str(K)     # the models' only seed-dependent state
    rng = random.Random(K)
    out = []
    for arcs in (RI, SI):
        t = 0.0
        for lo, hi, i, ctp, sink in arcs:
            if CHAIN.search(i): b = p["chain"]
            elif ctp is not None: b = p["cell"].get(ctp, p["rest"])
            else: b = p["rest"]
            d = lo + b * (hi - lo)
            if scatter:
                f = reg.factor(nm(i))
                d *= 1 if f is None else f
                if sink is not None:
                    wf = wire.factor(sink)
                    d *= 1 + 0.126 * rng.gauss(0, 1) if wf is None else wf
                else:
                    d *= max(0.0, 1 + 0.126 * rng.gauss(0, 1))
            t += d
        out.append(t)
    return out


print("FAST_MIN t_req %d t_sel %d raw %+d ; rule E zero-margin ratio ks/kr = t_req/t_sel = %.4f" % (
    fm[0], fm[1], fm[0] - fm[1], fm[0] / fm[1]))
rows = []
for s in range(1, N // 4 + 1):
    for j in range(1, 5):
        K = 10000 + 100 * s + j      # suite_one.sh: K = 10000 + 100 SEED + j (s = 1: the farm record's 4 draws' bands)
        tr, ts = draw(K)
        tr0, ts0 = draw(K, False)
        rows.append((K, tr, ts, tr - ts, (ts / fm[1]) / (tr / fm[0]), tr0, ts0))
for r in rows[:8]:
    print("draw K=%d t_req %.0f t_sel %.0f raw %+.0f ks/kr %.4f (bands only: raw %+.0f ks/kr %.4f)" % (
        r[0], r[1], r[2], r[3], r[4], r[5] - r[6], (r[6] / fm[1]) / (r[5] / fm[0])))
kk = sorted(r[4] for r in rows); mm = sorted(r[3] for r in rows)
q = lambda a, f: a[min(len(a) - 1, int(f * len(a)))]
print("N=%d draws: ks/kr min %.4f median %.4f p99 %.4f max %.4f ; raw margin min %+.0f median %+.0f max %+.0f ps" % (
    len(rows), kk[0], q(kk, .5), q(kk, .99), kk[-1], mm[0], q(mm, .5), mm[-1]))
print("bands only (no region / wire / per-arc scatter): ks/kr range %.4f .. %.4f" % (
    min((r[6] / fm[1]) / (r[5] / fm[0]) for r in rows), max((r[6] / fm[1]) / (r[5] / fm[0]) for r in rows)))
