import collections, json, re, sys
M = sys.argv[1]
N = json.load(open(M + "/net.json")); G = N["gates"]; names = N["nodes"]
cells = json.load(open(M + "/routed.json"))["modules"]["top"]["cells"]
bel = {v["attributes"].get("NEXTPNR_BEL"): k for k, v in cells.items()}
drv = {g["out"]: gi for gi, g in enumerate(G)}
BB = json.load(open(M + "/bnd.json")); idx = {n: i for i, n in enumerate(names)}
env = {idx[v] if isinstance(v, str) else v for v in BB.get("env", [])}
def cellof(g):
    m = re.match(r"^(SLICE_X\d+Y\d+)\.([A-D])LUT\.O([56])$", g["name"])
    return bel.get("%s/%s%sLUT" % m.groups(), "") if m else g["name"]
def through(u):
    for _ in range(400):
        gi = drv.get(u)
        if gi is None or G[gi]["kind"] not in ("pip", "hop"): return u
        u = G[gi]["ins"][0]
    return u
lname = lambda u: cellof(G[drv[u]]).replace("bridge_i.udut.", "")
storage = {g["out"] for g in G if g["kind"] in ("lut5", "lut6") and any(through(u) == g["out"] for u in g["ins"])}
ctls = [g["out"] for g in G if g["kind"] in ("lut5", "lut6") and ".ctl." in cellof(g) and g["out"] in storage]
cset = set(ctls); latch_of = collections.defaultdict(list); enable_ctl = {}
for gi, g in enumerate(G):
    if g["kind"] not in ("lut5", "lut6") or ".lat." not in cellof(g) or g["out"] not in storage: continue
    for p, u in enumerate(g["ins"]):
        s = through(u)
        if s in cset: latch_of[s].append(gi); enable_ctl[g["out"]] = s; break
for C in ctls:
    ups = set()
    for gi in latch_of.get(C, []):
        st = [x for x in G[gi]["ins"] if through(x) != C and through(x) != G[gi]["out"]]; seen = set()
        while st:
            u = st.pop()
            if u in seen: continue
            seen.add(u); gu = drv.get(u)
            if gu is None or u in env: continue
            if u in storage:
                U = enable_ctl.get(u)
                if U is not None and U != C: ups.add(U)
                continue
            st.extend(G[gu]["ins"])
    for U in sorted(ups): print("%s\t%s" % (lname(C), lname(U)))
