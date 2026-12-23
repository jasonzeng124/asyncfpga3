#!/usr/bin/env python3
"""resid.py NAME ROUTED_JSON XRAY_SDF OUT_TSV [--dump conn.tsv] [--log pnr.log] [--kernel cell:PREFIX | net:PREFIX]

fitchk: a21's placer estimate A (Arch::predictDelay = async_wire_estimate, band 0.288; npnr-a21 xilinx/arch.cc:823-839,
common/async_timing.cc:1188-1228, from_npnr :264-267, slice_xy :269-281, predictDelayNative xilinx/arch.cc:841-867)
reimplemented from a routed json's placement, against the judge's wire of the same connection: xray_delay.py's
INTERCONNECT, min + 0.288 (max - min) (npnr/tools/fit_wire.py, fit_est.py: "the flow column").

Writes one row per placed connection (driver cell/port -> sink cell/port) to OUT_TSV.
--dump: the fitchk binary's NEXTPNR_FITCHK table; every connection's reimplemented A is checked against nextpnr's own.
--log: nextpnr's pnr.log; the arcs of the LAST "Critical path report" are flagged crit=1.
--kernel cell:P flags an arc kernel=1 when its driver and sink cells start with P (ours: bridge_i.udut.);
         net:P when one of the net's names starts with P (Dynamatic: dut.; its cells lose the hierarchy in synth).
"""
import json, math, re, sys, os
from collections import defaultdict

BAND = 0.288
XRAY_DB = os.environ.get("XRAY_DB", os.path.expanduser("~/dev2/lib/xray/prjxray-db/zynq7"))
SLICE_TYPES = {"SLICE_LUTX", "SLICE_FFX", "CARRY4", "SELMUX2_1"}
SITE_RE = re.compile(r"^SLICE_X(\d+)Y(\d+)$")

def from_npnr(d, band=BAND):
    return max(150.0, (0.642 + 0.1 * (band - 0.21)) * d + 126 + 51 * (band - 0.21))

_grid = None
def site_grid():
    global _grid
    if _grid is None:
        tg = json.load(open(os.path.join(XRAY_DB, "xc7z010", "tilegrid.json")))
        _grid = {}
        for tn, t in tg.items():
            for s in t.get("sites", {}):
                _grid[s] = (t["grid_x"], t["grid_y"], tn)
    return _grid

FF2 = {"A5FF", "B5FF", "C5FF", "D5FF"}   # BEL_FF2: the slice's second flop of each letter
def native(dbel, sbel):
    """predictDelayNative (xilinx/arch.cc:841-867) with tiles from prjxray's tilegrid (nextpnr-xilinx's tile grid)."""
    g = site_grid()
    ds, ss = dbel.split("/")[0], sbel.split("/")[0]
    if ds not in g or ss not in g:
        return None
    (x0, y0, t0), (x1, y1, t1) = g[ds], g[ss]
    if t0 == t1:
        if ds == ss:
            return 0
        return 700 if dbel.split("/")[-1] in FF2 else 150
    dx, dy = abs(x1 - x0), abs(y1 - y0)
    base = 30 * min(dx, 18) + 10 * max(dx - 18, 0) + 60 * min(dy, 6) + 20 * max(dy - 6, 0) + 300
    return (base * 3) // 2

def slice_xy(ctype, bel):
    if ctype not in SLICE_TYPES:
        return None
    m = SITE_RE.match(bel.split("/")[0])
    return (int(m.group(1)), int(m.group(2))) if m else None

def estimate(dtype, dbel, stype, sbel, nusers):
    """A as predictDelay returns it (delay_t: truncated), and which branch made it."""
    a, b = slice_xy(dtype, dbel), slice_xy(stype, sbel)
    if a and b:
        (x0, y0), (x1, y1) = a, b
        dx, dy = abs(x0 // 2 - x1 // 2), abs(y0 - y1)
        same = 1 if (x0, y0) == (x1, y1) else 0
        lf = math.log2(max(1, nusers))
        e = (172.7 + 45.6 * dx + 16.1 * dy + 33.0 * min(dy, 3) + 25.7 * min(dx, 2) - 47.7 * same + 20.3 * lf +
             616.7 * BAND)
        return int(max(150.0, e)), "slice", dx, dy, same
    n = native(dbel, sbel)
    if n is None:
        return None, "nogrid", -1, -1, 0
    return int(from_npnr(n)), "native", -1, -1, 0

def unesc(s):
    return s.replace("\\", "")

def main():
    a = sys.argv[1:]
    opts = {}
    pos = []
    i = 0
    while i < len(a):
        if a[i].startswith("--"):
            opts[a[i][2:]] = a[i + 1]; i += 2
        else:
            pos.append(a[i]); i += 1
    name, rj, xsdf, out = pos
    j = json.load(open(rj))
    m = list(j["modules"].values())[0]
    cells = m["cells"]
    bel = {k: c.get("attributes", {}).get("NEXTPNR_BEL", "") for k, c in cells.items()}
    ctype = {k: c["type"] for k, c in cells.items()}
    drv, users = {}, defaultdict(list)
    for k, c in cells.items():
        pd = c.get("port_directions", {})
        for p, bits in c["connections"].items():
            for b in bits:
                if not isinstance(b, int):
                    continue
                if pd.get(p, "input") == "output":
                    drv[b] = (k, p)
                else:
                    users[b].append((k, p))
    names = defaultdict(list)
    for n, v in m["netnames"].items():
        for b in v["bits"]:
            if isinstance(b, int):
                names[b].append(n)
    # the judge
    pat = re.compile(r"\(INTERCONNECT (\S+) (\S+) \((-?\d+):(-?\d+):(-?\d+)\)")
    J = {}
    for l in open(xsdf):
        mm = pat.search(l)
        if not mm:
            continue
        s, d = unesc(mm.group(1)), unesc(mm.group(2))
        sc, sp = s.rsplit("/", 1); dc, dp = d.rsplit("/", 1)
        lo, hi = int(mm.group(3)), int(mm.group(5))
        J[(sc, sp, dc, dp)] = (lo, hi)
    # critical path arcs (the last report)
    crit = set()
    if "log" in opts:
        txt = open(opts["log"]).read().split("Critical path report for clock")
        if len(txt) > 1:
            last, src = txt[-1], None
            for l in last.splitlines():
                mm = re.search(r"Info:\s+[-0-9.]+\s+[-0-9.]+\s+Source (\S+)$", l)
                if mm:
                    src = mm.group(1).rsplit(".", 1); continue
                mm = re.search(r"Info:\s+Sink (\S+)$", l)
                if mm and src:
                    crit.add((src[0], src[1]) + tuple(mm.group(1).rsplit(".", 1)))
                if l.startswith("Info: Max frequency") or "Critical path report" in l:
                    break
    kmode, kpre = (opts.get("kernel", ":").split(":", 1))
    dump = {}
    if "dump" in opts:
        import csv
        for r in csv.DictReader(open(opts["dump"]), delimiter="\t"):
            dump[(r["drv"], r["dport"], r["sink"], r["sport"])] = r
    fo = open(out, "w")
    fo.write("route\tnet\tnusers\tdrv\tdport\tdtype\tsink\tsport\tstype\tdbel\tsbel\tbranch\tdx\tdy\tsame\test\tjudge\tjmin\tjmax\t"
             "kernel\tcrit\tglobal\tconst\tnp_predict\tnp_users\n")
    nchk = nbad = nusr_bad = nmiss = 0
    bad_ex = []
    for b, (dc, dp) in drv.items():
        if not bel.get(dc):
            continue
        us = users.get(b, [])
        nu = len(us)
        nm = min(names.get(b, ["?"]), key=len)
        dt = ctype[dc]
        glob = 1 if dt in ("BUFGCTRL", "BUFG", "BUFHCE") else 0
        const = 1 if dt in ("PSEUDO_GND", "PSEUDO_VCC") else 0
        knet = any(n.startswith(kpre) for n in names.get(b, [])) if kmode == "net" else False
        for (sc, sp) in us:
            if not bel.get(sc):
                continue
            st = ctype[sc]
            e, br, dx, dy, same = estimate(dt, bel[dc], st, bel[sc], nu)
            jj = J.get((unesc(dc), dp, unesc(sc), sp))
            if jj is None:
                nmiss += 1
            jv = jj[0] + BAND * (jj[1] - jj[0]) if jj else None
            if kmode == "cell":
                k = 1 if dc.startswith(kpre) and sc.startswith(kpre) else 0
            elif kmode == "net":
                k = 1 if knet else 0
            else:
                k = 0
            c = 1 if (dc, dp, sc, sp) in crit else 0
            npv, npu = "", ""
            if dump:
                r = dump.get((dc, dp, sc, sp))
                if r is not None:
                    npv, npu = r["predict"], r["nusers"]
                    nchk += 1
                    if e is None or int(r["predict"]) != e:
                        nbad += 1
                        if len(bad_ex) < 8:
                            bad_ex.append((dc, dp, sc, sp, bel[dc], bel[sc], e, r["predict"], r["native"], br, nu, r["nusers"]))
                    if int(r["nusers"]) != nu:
                        nusr_bad += 1
            fo.write("\t".join(str(x) for x in (name, nm, nu, dc, dp, dt, sc, sp, st, bel[dc], bel[sc], br, dx, dy, same,
                                                  "" if e is None else e, "" if jv is None else "%.1f" % jv,
                                                  jj[0] if jj else "", jj[1] if jj else "", k, c, glob, const, npv, npu)) + "\n")
    fo.close()
    print("%s: %d connections in the json; %d not in the xray SDF; %d critical-path arcs found of %d listed" %
          (name, sum(len(users.get(b, [])) for b in drv), nmiss, 0 if not crit else sum(1 for _ in crit), len(crit)))
    if dump:
        print("%s: reimplemented A vs nextpnr's own predictDelay: %d connections compared, %d differ; nusers differ on %d; "
              "dump rows %d" % (name, nchk, nbad, nusr_bad, len(dump)))
        for x in bad_ex:
            print("  DIFF", x)

if __name__ == "__main__":
    main()
