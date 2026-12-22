#!/usr/bin/env python3
"""T269 esplit: the two racing paths of one rule E row, summed arc by arc by OUR code.
usage:
  pathsum.py sdf  DUMP ROWKEY XRAY.sdf            -> per arc table + sums at FAST_MIN / meas / SLOW_MAX / the 4 farm draws'
                                                     bands (no scatter), and the split list (R/S/RP/SP) to stdout files
  pathsum.py gen  DUMP ROWKEY WORK ORIG_JSON K    -> sums with gen.py's OWN delays (read_sdf of WORK/routed.sdf, the
                                                     re-keyed SDF of a built GLS) under farm draw K's m50 environment
                                                     (incl. region / wire / per-arc IOPATH scatter), or K = meas|slowmax|min
DUMP: the T269_PATHDUMP file of the patched skew.py (ROW / REQPATH / SELPATH lines); ROWKEY: substring of the ROW line
(e.g. 'ucond_br11.u$LUT5').  A path is the walk's node list launch -> pin; consecutive nodes on one instance are its
IOPATH, on two instances the INTERCONNECT between them."""
import json, os, re, subprocess, sys
mode, dump, key = sys.argv[1], sys.argv[2], sys.argv[3]
HERE = os.path.dirname(os.path.abspath(__file__))
CHAIN = re.compile(r"\.chain\.g\[\d+\]\.u$")


def load_row():
    lines = open(dump).read().split("\n")
    for i, l in enumerate(lines):
        if l.startswith("ROW ") and key in l:
            rp = [x.split("@", 1)[1] for x in lines[i + 1].split()[1:]]
            sp = [x.split("@", 1)[1] for x in lines[i + 2].split()[1:]]
            return l, rp, sp
    sys.exit("no row %s" % key)


def arcs(path):
    out = []
    for a, b in zip(path, path[1:]):
        ia, pa = a.rpartition("/")[0], a.rpartition("/")[2]
        ib, pb = b.rpartition("/")[0], b.rpartition("/")[2]
        out.append(("IO", ia, pa, pb) if ia == ib else ("IC", a, b))
    return out


row, RPATH, SPATH = load_row()
RA, SA = arcs(RPATH), arcs(SPATH)


def m50(D, K):
    v = subprocess.run([sys.executable, os.path.join(HERE, "m50_params.py"), D, str(K)], capture_output=True,
                       text=True, check=True).stdout.split()
    xc, xr, yc, yf, yr, yff = map(float, v[:6])
    return dict(chain=xc, rest=xr, cell={"CARRY4": yc, "SELMUX2_1": yf, "SLICE_FFX": yff, "RAMB18E1_RAMB18E1": yr})


CORNERS = {"fastmin": dict(chain=0, rest=0, cell={}),
           "meas": dict(chain=0.2305, rest=0.2305, cell={"CARRY4": 0.365, "SELMUX2_1": 0.32, "SLICE_FFX": 0.2305,
                                                         "RAMB18E1_RAMB18E1": 0.2305}),
           "slowmax": dict(chain=1, rest=1, cell={})}
for K in (10101, 10102, 10103, 10104):
    CORNERS["draw%d_noscatter" % K] = m50("prime_bench_gen", K)

if mode == "sdf":
    xs = sys.argv[4]
    unesc = lambda s: s.replace("\\", "")
    IC, IO, CT, ICSRC = {}, {}, {}, {}
    inst = ct = None
    for line in open(xs):
        m = re.search(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\((\d+):(\d+):(\d+)\)", line)
        if m:
            IC[unesc(m[2])] = (int(m[3]), int(m[5])); ICSRC[unesc(m[2])] = unesc(m[1]); continue
        m = re.search(r'\(CELLTYPE\s+"([^"]*)"\)', line)
        if m: ct = m[1]; continue
        m = re.search(r"\(INSTANCE\s*(.*?)\)", line)
        if m: inst = unesc(m[1].strip()); CT[inst] = ct; continue
        m = re.search(r"\(IOPATH\s+(\S+)\s+(\S+)\s+\((\d+):(\d+):(\d+)\)", line)
        if m: IO[(inst, m[1], m[2])] = (int(m[3]), int(m[5]))

    def tri(a):
        if a[0] == "IC":
            # one INTERCONNECT per sink pin: keyed by the sink (the walk's launch is canonical bd_c2n naming, the
            # SDF's source may be the split pair's $LUT6 / $LUT5 cell); the source must be the same instance stem
            t = IC.get(a[2])
            if t is not None and not ICSRC[a[2]].startswith(a[1].rpartition("/")[0]):
                sys.exit("IC source mismatch %s vs %s" % (a, ICSRC[a[2]]))
            return t, None, a[2].rpartition("/")[0]
        return IO.get((a[1], a[2], a[3])), CT.get(a[1]), a[1]

    def delay(a, c):
        t, ct, inst = tri(a)
        if t is None: return None
        lo, hi = t
        if CHAIN.search(inst): b = c["chain"]
        elif a[0] == "IO": b = c["cell"].get(ct, c["rest"])
        else: b = c["rest"]
        return lo + b * (hi - lo)

    print(row)
    for nm, A in (("REQUEST", RA), ("SELECT", SA)):
        print("\n%s path: %d arcs" % (nm, len(A)))
        tot = 0
        for a in A:
            t, ct, inst = tri(a)
            tot += t[0] if t else 0
            print("  %-2s %-6s %6s %6s cum %6d  %s" % (a[0], (ct or "-")[:6], t[0] if t else "MISSING", t[1] if t else "",
                                                     tot, " -> ".join(a[1:])))
    print("\nsums (ps; band per arc as gen.py: chain LUTs + wires into them at 'chains', IOPATH by CELLTYPE, else 'rest'):")
    print("%-22s %9s %9s %9s %8s %8s %8s" % ("corner", "t_req", "t_sel", "raw", "kr", "ks", "ks/kr"))
    base = None
    for nm, c in CORNERS.items():
        tr = sum(delay(a, c) or 0 for a in RA); ts = sum(delay(a, c) or 0 for a in SA)
        if base is None: base = (tr, ts)
        kr, ks = tr / base[0], ts / base[1]
        print("%-22s %9.0f %9.0f %+9.0f %8.4f %8.4f %8.4f" % (nm, tr, ts, tr - ts, kr, ks, ks / kr))
    miss = [a for a in RA + SA if tri(a)[0] is None]
    print("arcs not found in the SDF: %d %s" % (len(miss), miss[:3]))
    # the split lists: instances only on one side (the launch's own instance is common: its IOPATH is not on either path)
    ri = {n.rpartition("/")[0] for n in RPATH[1:]}; si = {n.rpartition("/")[0] for n in SPATH[1:]}
    gate = RPATH[-1].rpartition("/")[0]
    assert gate == SPATH[-1].rpartition("/")[0]
    with open(os.environ.get("SPLIT_OUT", "/dev/null"), "w") as o:
        o.write("# %s\n" % row)
        for i in sorted(ri - si - {gate}): o.write("R %s\n" % i)
        for i in sorted(si - ri - {gate}): o.write("S %s\n" % i)
        o.write("RP %s\nSP %s\n" % (RPATH[-1], SPATH[-1]))
    print("instances: request side %d, select side %d, common %d (%s)" % (
        len(ri - si - {gate}), len(si - ri - {gate}), len((ri & si) - {gate}), sorted((ri & si) - {gate})[:4]))
else:
    W, OJ, K = sys.argv[4], sys.argv[5], sys.argv[6]
    bel = {n: c["attributes"].get("NEXTPNR_BEL", "?") for n, c in
           list(json.load(open(OJ))["modules"].values())[0]["cells"].items()}
    env = {}
    if K.isdigit():
        p = m50("prime_bench_gen", int(K))
        cf = open(os.path.join(W, "chains_K.band"), "w")
        for n in sorted({bel[n] for n in bel if CHAIN.search(n)}): cf.write("%s %s\n" % (n, "%.4f" % p["chain"]))
        cf.close()
        env = dict(GLS_SDF_FIELD="band", GLS_SDF_BAND="%.4f" % p["rest"],
                   GLS_SDF_BAND_CELL=",".join("%s=%.4f" % kv for kv in p["cell"].items()),
                   GLS_SDF_BAND_INST="@" + os.path.join(W, "chains_K.band"), GLS_SCATTER_REGION="0.02",
                   GLS_SCATTER="0.126", GLS_SCATTER_MODE="wire", GLS_SCATTER_SEED=K)
    elif K == "meas":
        cf = open(os.path.join(W, "chains_K.band"), "w")
        for n in sorted({bel[n] for n in bel if CHAIN.search(n)}): cf.write("%s 0.2305\n" % n)
        cf.close()
        env = dict(GLS_SDF_FIELD="band", GLS_SDF_BAND="0.2305", GLS_SDF_BAND_INST="@" + os.path.join(W, "chains_K.band"),
                   GLS_SDF_BAND_CELL="CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305")
    elif K == "slowmax": env = dict(GLS_SDF_FIELD="max")
    else: env = dict(GLS_SDF_FIELD="min")
    for k in list(os.environ):
        if k.startswith("GLS_"): del os.environ[k]
    os.environ.update(env); os.environ["GLS_WORK"] = W
    sys.path.insert(0, "/tmp/bot/t269/esplit/src/cells/gls")
    import gen
    iop, ic, *_ = gen.read_sdf(os.path.join(W, "routed.sdf"))
    ICD = {d: ps for s, d, ps in ic}          # one INTERCONNECT per sink (fasm2net re-keys by sink)
    IOD = {}
    for i, lst in iop.items():
        for a, z, ps in lst: IOD[(i, a, z)] = ps
    def pin(n):
        i, _, p = n.rpartition("/"); return bel.get(i, "?") + "/" + p
    def d(a):
        if a[0] == "IC": return ICD.get(pin(a[2]))
        return IOD.get((bel.get(a[1], "?"), a[2], a[3]))
    tr = [d(a) for a in RA]; ts = [d(a) for a in SA]
    print("%s env %s: t_req %s t_sel %s raw %s missing %d/%d" % (K, " ".join("%s=%s" % kv for kv in env.items()),
          sum(x or 0 for x in tr), sum(x or 0 for x in ts), sum(x or 0 for x in tr) - sum(x or 0 for x in ts),
          tr.count(None), ts.count(None)))
