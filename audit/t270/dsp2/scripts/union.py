import sys, importlib.util, collections
spec = importlib.util.spec_from_file_location("ds", "/tmp/bot/t270/dsp2/wt/research/tools/suite/dyn_sta.py")
ds = importlib.util.module_from_spec(spec); spec.loader.exec_module(ds)
cells, path = ds.load_dsp_timing("/home/afpga/dev2/lib/xray/prjxray-db/zynq7/timings")
print("cells parsed", len(cells))
# attributes seen in names and their values
vals = collections.defaultdict(set)
for a, io, su in cells:
    for k, v in a.items(): vals[k].add(v)
for k in sorted(vals): print(" attr", k, sorted(vals[k]))
def show(over):
    cfg = dict(ds.DSP_DEFAULTS, **over)
    io, su = ds.dsp_arcs_for(cfg, cells)
    match = [a for a, i, s in cells if all(cfg.get(k) == v for k, v in a.items())]
    print("CONFIG", over, "matching cells", len(match))
    for a in match: print("   ", "_".join("%s_%s" % kv for kv in a.items()))
    for (f, t), v in sorted(io.items()):
        print("  IOPATH %s->%s  %s" % (f, t, v))
    for (p, c), w in sorted(su.items()):
        print("  SETUP %s %s  %s" % (p, c, w))
for spec_ in sys.argv[1:]:
    show(dict(kv.split("=") for kv in spec_.split(",")) if spec_ else {})
