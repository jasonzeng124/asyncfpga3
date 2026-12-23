import sys, runpy, collections
sys.argv = ["port_sta.py"] + sys.argv[1:3]
g = runpy.run_path("/tmp/bot/t274/c4/scripts/port_sta.py", run_name="dbg")
cells, arcs, sinks, is_storage, rtl_of, cbel, bdata = g["cells"], g["arcs"], g["sinks"], g["is_storage"], g["rtl_of"], g["cbel"], g["bdata"]
# rebuild the late cone from data pins (no op storage pass) and find a cycle
succ = collections.defaultdict(list); seen=set(); work=[("p",c,p) for c,p,w,n,nm in bdata]
while work:
    x=work.pop()
    if x in seen: continue
    seen.add(x)
    if x[0]=="p":
        if not is_storage(x[1]):
            for n,d in arcs(x[1],x[2]): succ[x].append(("n",n,None)); work.append(("n",n,None))
    else:
        for c,p,w,d in sinks.get(x[1],()): succ[x].append(("p",c,p)); work.append(("p",c,p))
sys.setrecursionlimit(100000)
idx={}; low={}; st=[]; on=set(); sccs=[]; i=[0]
def sc(v):
    idx[v]=low[v]=i[0]; i[0]+=1; st.append(v); on.add(v)
    for w in succ[v]:
        if w not in idx: sc(w); low[v]=min(low[v],low[w])
        elif w in on: low[v]=min(low[v],idx[w])
    if low[v]==idx[v]:
        comp=[]
        while True:
            w=st.pop(); on.discard(w); comp.append(w)
            if w==v: break
        if len(comp)>1: sccs.append(comp)
for v in list(seen):
    if v not in idx: sc(v)
for comp in sorted(sccs,key=len,reverse=True)[:2]:
    cs = sorted({x[1] for x in comp if x[0]=="p"})
    print("SCC", len(comp), [(c, cells[c][0], cbel.get(c), (rtl_of(c) or ["?"])[0][-50:]) for c in cs[:12]])
selfl = [v for v in seen if v in succ and any(w == v for w in succ[v])]
print("self-loops", len(selfl), selfl[:5])
# 2-step loops pin->net->pin
loops = []
for v in seen:
    if v[0] == "p":
        for w in succ[v]:
            if v in succ.get(w, []): loops.append((v, w))
print("2-loops", len(loops), loops[:5])
# check indegree-zero count
indeg = collections.Counter()
for x in seen:
    for y in succ[x]: indeg[y] += 1
print("zero-indeg", sum(1 for x in seen if indeg[x] == 0), "of", len(seen))
