# inst.py NETLIST [b]: per DSP48E1 instance: parameters, matching prjxray cells, and per arc the chosen tuple vs the max at band b
import sys, json, importlib.util, collections
spec = importlib.util.spec_from_file_location("ds", "/tmp/bot/t270/dsp2/wt/research/tools/suite/dyn_sta.py")
ds = importlib.util.module_from_spec(spec); spec.loader.exec_module(ds)
cells, _ = ds.load_dsp_timing("/home/afpga/dev2/lib/xray/prjxray-db/zynq7/timings")
b = float(sys.argv[2]) if len(sys.argv) > 2 else 0.2305
j = json.load(open(sys.argv[1])); mods = j["modules"]
top = next(m for m in mods.values() if m.get("attributes", {}).get("top")) if len(mods) > 1 else next(iter(mods.values()))
seen = {}
for name, c in top["cells"].items():
    if c["type"] not in ("DSP48E1", "DSP48E1_DSP48E1"): continue
    p = c.get("parameters", {})
    cfg = ds.dsp_config(p)
    key = tuple(sorted(cfg.items()))
    seen.setdefault(key, []).append((name, {k: p.get(k) for k in ds.DSP_ATTRS}))
for key, insts in seen.items():
    cfg = dict(key)
    print("=== config (%d instances), e.g. %s" % (len(insts), insts[0][0][-50:]))
    print("  raw params:", {k: v for k, v in insts[0][1].items()})
    print("  cfg:", " ".join("%s=%s" % kv for kv in key))
    match = [(a, io, su) for a, io, su in cells if all(cfg.get(k) == v for k, v in a.items())]
    for a, io, su in match:
        print("   cell", "_".join("%s_%s" % kv for kv in a.items()), "io", len(io), "su", len(su))
    io, su = ds.dsp_arcs_for(cfg, [(a, i, s) for a, i, s in cells])
    # arcs where the SLOW_MAX-chosen tuple is not the max at band b, or where another cell gives a larger slowbit
    for k, v in sorted(io.items()):
        cands = [i[k] for a, i, s in match if k in i]
        bb = max(ds.band_of(t, b) for t in cands)
        sb = max(1000 * (t[1] + b * (t[3] - t[1])) for t in cands)
        flag = "" if abs(bb - ds.band_of(v, b)) < 0.05 else "  <-- band max %.0f differs" % bb
        if k[0] == "CLK" or len(cands) > 1 or flag:
            print("   IOPATH %-22s cands %d chosen %s band %.0f slowbit %.0f smax %.0f%s" % ("%s->%s" % k, len(cands), v, ds.band_of(v, b), sb, 1000 * v[3], flag))
    for k, w in sorted(su.items()):
        if k[0] in ("A", "B", "C", "PCIN", "ACIN", "BCIN", "OPMODE", "ALUMODE", "CARRYIN"):
            cands = [s[k] for a, i, s in match if k in s]
            print("   SETUP %-8s cands %s chosen %s band %.0f max %.0f" % (k[0], cands, w, ds.setup_of(w, b, "band"), 1000 * w[1]))
