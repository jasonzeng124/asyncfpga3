# forceskip.py EG_PY W RJ OUT -- run eventgraph.py's main1 with build() wrapped so that the FIRST auto candidate's graph
# loses its marker's rising node (as on npnr's countloop s4): main1 must retry with the next candidate.
import importlib.util, sys, os
eg_py, W, RJ, OUT = sys.argv[1:5]; sys.path.insert(0, os.path.dirname(eg_py))
sys.argv = [eg_py, W, "auto", "--rj", RJ, "--out", OUT]
spec = importlib.util.spec_from_file_location("eg", eg_py); eg = importlib.util.module_from_spec(spec); spec.loader.exec_module(eg)
real = eg.build; calls = []
def wrapped(*a, **k):
    r = real(*a, **k); calls.append(k.get("skip", ()))
    if len(calls) == 1:
        G, mk = r[0], r[3]
        G.nodes = [nd if not (nd["net"] == mk and nd["edge"] == "R") else dict(nd, edge="X") for nd in G.nodes]
    return r
eg.build = wrapped
eg.main1()
print("FORCESKIP calls:", len(calls), "skips:", [list(c) for c in calls])
