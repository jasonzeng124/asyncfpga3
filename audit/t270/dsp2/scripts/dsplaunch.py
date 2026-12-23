# dsplaunch.py SDF NETLIST [slowbit] [max]: the worst path launched at a DSP48E1 output pin, printed
import sys, importlib.util
spec = importlib.util.spec_from_file_location("ds", "/tmp/bot/t270/dsp2/wt/research/tools/suite/dyn_sta.py")
ds = importlib.util.module_from_spec(spec); spec.loader.exec_module(ds)
SDF, NET = sys.argv[1], sys.argv[2]; opts = sys.argv[3:]
GC = {"CARRY4": 0.365, "SELMUX2_1": 0.32, "SLICE_FFX": 0.40, "RAMB18E1_RAMB18E1": 0.30}
if "slowbit" in opts: ds.band_of = lambda t4, b: 1000.0 * (t4[1] + b * (t4[3] - t4[1]))
mode = "max" if "max" in opts else "band"
b = 1.0 if "b1" in opts else 0.2305; cb = {} if "b1" in opts else GC
arcs, launch, setup, ctypes, has_arc = ds.parse_sdf(SDF, b, cb, mode)
ds.fill_dsp(arcs, launch, setup, ctypes, has_arc, NET, "/home/afpga/dev2/lib/xray/prjxray-db/zynq7/timings", b, cb, mode, sys.stderr)
isd = lambda i: ctypes.get(i) == "DSP48E1_DSP48E1"
ld = {k: v for k, v in launch.items() if isd(k[0]) and not k[1].startswith("~")}
P, path, u, n = ds.sta(arcs, ld, {k: v for k, v in setup.items() if not k[1].startswith("~")})
print("worst DSP-launched %.1f" % P)
for (i, p), w, k in path: print("  %8.1f %-6s %s/%s [%s]" % (w, k, i[-40:], p, ctypes.get(i)))
