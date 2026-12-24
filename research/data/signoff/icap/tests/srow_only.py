import sys, pathlib, time, json
tree, sdf, log = sys.argv[1], sys.argv[2], sys.argv[3]
sys.argv = [sys.argv[0], sdf]
sys.path.insert(0, tree + "/cells/verify"); sys.path.insert(0, tree + "/research/tools")
import tighten as T, station_row as SR
t0 = time.time()
cons, st = SR.rows(T, sdf, open(log).read(), "bridge_i.udut.")
for k, c in cons.items(): print(k, c["margin"], c["text"])
for k, v in st.items():
    if v[0] != "S": print("NO", k, v)
print("time %.1f s" % (time.time() - t0))
