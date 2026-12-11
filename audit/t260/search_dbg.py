# run a checkout's eventgraph/search.py logic with every candidate's ValueError printed (audit T260)
import sys, os, re, runpy
code, G, sizes = sys.argv[1], sys.argv[2], sys.argv[3]
sys.path.insert(0, os.path.join(code, "research/tools/eventgraph"))
sys.argv = ["search.py", G, sizes, "--all-sites", "--buildable-only", "--wire", "1000"]
import search
g = search.G(G); g.use_aliases = True; g.stage_wire = search.WIRE
cands = search.candidates(g, sizes)
ok = bad = 0
for c in cands:
    try:
        search.predict(g, [c]); ok += 1
    except ValueError as x:
        bad += 1; print("VALUEERROR", c, "->", str(x)[:300])
print("candidates %d modelled %d valueerror %d" % (len(cands), ok, bad))
