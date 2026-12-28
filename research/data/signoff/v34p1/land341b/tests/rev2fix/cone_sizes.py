import sys, pathlib, collections
tree, sdf = sys.argv[1], sys.argv[2]
sys.path.insert(0, tree + "/cells/verify"); sys.argv = [sys.argv[0], sdf]
import tighten as T
edges, back, stops = T.routed_graph(pathlib.Path(sdf))
o = T.starts_reaching
sizes = []
def sr(b, pin, st, limit=20000):
    seen, work = {pin}, [pin]
    while work:
        p = work.pop()
        for s in b.get(p, ()):
            if T.is_const(s) or s in st: continue
            if s not in seen: seen.add(s); work.append(s)
    sizes.append((len(seen), pin))
    return o(b, pin, st, limit)
T.starts_reaching = sr
import io, contextlib
with contextlib.redirect_stdout(io.StringIO()):
    try: T.main()
    except SystemExit: pass
sizes.sort()
print("calls %d, cone sizes: min %d median %d max %d; >=200: %d, >=50: %d, >=20: %d" % (len(sizes), sizes[0][0], sizes[len(sizes)//2][0], sizes[-1][0], sum(1 for s in sizes if s[0] >= 200), sum(1 for s in sizes if s[0] >= 50), sum(1 for s in sizes if s[0] >= 20)))
print("largest:", sizes[-3:])
