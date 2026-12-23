# variants.py SDF NETLIST: research's DSP fill under alternative DSP numbers; per variant the period and the worst
# path launched at / captured at / inside a DSP48E1.  Uses the PATCHED dyn_sta.py's own parse_sdf / fill_dsp / sta.
import sys, json, copy, importlib.util
spec = importlib.util.spec_from_file_location("ds", "/tmp/bot/t270/dsp2/wt/research/tools/suite/dyn_sta.py")
ds = importlib.util.module_from_spec(spec); spec.loader.exec_module(ds)
SDF, NET = sys.argv[1], sys.argv[2]
DB = "/home/afpga/dev2/lib/xray/prjxray-db/zynq7/timings"
GC = {"CARRY4": 0.365, "SELMUX2_1": 0.32, "SLICE_FFX": 0.40, "RAMB18E1_RAMB18E1": 0.30}
band_fastbit = ds.band_of
def band_slowbit(t4, b):          # the slowest bit at the same corner fraction
    return 1000.0 * (t4[1] + b * (t4[3] - t4[1]))
j = json.load(open(NET)); top = next(iter(j["modules"].values()))
cfgs = {}
for n, c in top["cells"].items():
    if c["type"] in ("DSP48E1", "DSP48E1_DSP48E1"):
        cfgs[n] = ds.dsp_config(c.get("parameters", {}))
# DS187 v1.21 Table 66, -1 grade (ns): setup floors by (pin group, which register captures) and clock-to-out floors
def ds187_setup(cfg, grp):
    mult = cfg["USE_MULT"] != "NONE"
    if grp == "A":   return 0.37 if cfg["AREG"] != "0" else (3.29 if cfg["MREG"] != "0" else 5.48 if cfg["PREG"] != "0" else None)
    if grp == "B":   return 0.45 if cfg["BREG"] != "0" else (3.29 if cfg["MREG"] != "0" else 5.48 if cfg["PREG"] != "0" else None)
    if grp == "BCIN":return 0.36 if cfg["BREG"] != "0" else (3.29 if cfg["MREG"] != "0" else 5.48 if cfg["PREG"] != "0" else None)
    if grp == "ACIN":return 0.32 if cfg["AREG"] != "0" else (3.29 if cfg["MREG"] != "0" else 5.48 if cfg["PREG"] != "0" else None)
    if grp == "C":   return 0.24 if cfg["CREG"] != "0" else (2.10 if cfg["PREG"] != "0" else None)
    if grp == "PCIN":return 1.80 if cfg["PREG"] != "0" else None
    return None
def ds187_cq(cfg, grp):
    if grp == "P" and cfg["PREG"] != "0": return 0.44
    if grp in ("P", "PCOUT") and cfg["PREG"] == "0" and cfg["MREG"] == "0" and (cfg["AREG"] != "0" or cfg["BREG"] != "0"):
        return 5.37 if grp == "P" else 5.37 + (4.206 - 4.009)   # TDSPCKO_P_AREG_MULT; PCOUT: + prjxray's PCOUT-P step
    if grp in ("P", "PCOUT") and cfg["PREG"] == "0" and cfg["MREG"] != "0":
        return 2.31
    return None
def run(name, band, cb, setup_mode, bandf, ds187=False, gls_like=False):
    ds.band_of = bandf
    arcs, launch, setup, ctypes, has_arc = ds.parse_sdf(SDF, band, cb, setup_mode)
    ds.fill_dsp(arcs, launch, setup, ctypes, has_arc, NET, DB, band, cb, setup_mode, sys.stderr)
    ds.band_of = band_fastbit
    isdsp = lambda i: ctypes.get(i) == "DSP48E1_DSP48E1"
    if ds187:
        for (i, p), v in list(setup.items()):
            if isdsp(i) and not p.startswith("~"):
                f = ds187_setup(cfgs[ds.unescape(i)], ds.pin_group(p))
                if f is not None and 1000 * f > v: setup[(i, p)] = 1000 * f
            elif isdsp(i) and p == "~A2>P" or p == "~B2>P":
                pass
        for (i, p), v in list(launch.items()):
            if isdsp(i) and not p.startswith("~"):
                f = ds187_cq(cfgs[ds.unescape(i)], ds.pin_group(p))
                if f is not None and 1000 * f > v: launch[(i, p)] = 1000 * f
        # internal A2/B2 -> P without MREG: DS187 FMAX_MULT_NOMREG 257.47 MHz = 3884 ps (launch + setup together)
        for (i, p), v in list(launch.items()):
            if p in ("~A2", "~B2"):
                s = setup.get((i, p + ">P"))
                if s is not None and v + s < 3884: setup[(i, p + ">P")] = 3884 - v
    if gls_like:   # what the GLS model checks: DSP setups 0, no internal paths
        for (i, p) in list(setup):
            if isdsp(i):
                if p.startswith("~"): del setup[(i, p)]
                else: setup[(i, p)] = 0.0
    res = {}
    P, path, uns, ncap = ds.sta(arcs, launch, setup)
    res["period"] = P
    sd = {k: v for k, v in setup.items() if isdsp(k[0]) and not k[1].startswith("~")}
    res["dsp_capture"] = ds.sta(arcs, launch, sd)[0]
    ld = {k: v for k, v in launch.items() if isdsp(k[0]) and not k[1].startswith("~")}
    res["dsp_launch"] = ds.sta(arcs, ld, {k: v for k, v in setup.items() if not k[1].startswith("~")})[0]
    si = {k: v for k, v in setup.items() if k[1].startswith("~")}
    res["internal"] = ds.sta(arcs, launch, si)[0] if si else None
    nd = {k: v for k, v in setup.items() if not isdsp(k[0])}
    lnd = {k: v for k, v in launch.items() if not isdsp(k[0])}
    res["fabric_only"] = ds.sta(arcs, lnd, nd)[0]
    end = path[-1][0] if path else None
    f = lambda x: "-" if x is None else "%.1f" % x
    print("%-34s period %8s | worst: DSP-captured %8s  DSP-launched %8s  internal %8s  no-DSP %8s | unsorted %d | crit end %s/%s [%s]" % (
        name, f(P), f(res["dsp_capture"]), f(res["dsp_launch"]), f(res["internal"]), f(res["fabric_only"]), uns,
        end[0][-24:] if end else "-", end[1] if end else "-", ctypes.get(end[0], "?") if end else "-"))
    sys.stdout.flush()
b = 0.2305
run("meas: band setup (research)", b, GC, "band", band_fastbit)
run("meas: setup max (dmax)", b, GC, "max", band_fastbit)
run("meas: slowbit IOPATH + setup max", b, GC, "max", band_slowbit)
run("meas: GLS-like (DSP setup 0)", b, GC, "band", band_fastbit, gls_like=True)
run("smax: band 1 (setup = hi)", 1.0, {}, "band", band_fastbit)
run("smax: + DS187 -1 floors", 1.0, {}, "max", band_fastbit, ds187=True)
