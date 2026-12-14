# cycsplit.py -- flow v29 seed-1 routes: the critical cycle (research/tools/eventgraph cycdecomp, the flow's cyc_<it>.txt of the shipped iteration) split into matched-delay chain / inter-cell wire / cell ("other") shares of P; run from the repo root against origin/claude/cluster. Writes cycsplit_v29s1.txt (with the local-part rows added by hand).
import glob, re, subprocess, sys
def show(p): return subprocess.run(["git","show","origin/claude/cluster:"+p],capture_output=True,text=True).stdout
rows=[]
specs=sorted(glob.glob("research/data/suite/board/v29/*_s1.spec"))+sorted(glob.glob("research/data/tripfuse/board_comprest/*_s1.spec"))
for sp in specs:
    t=open(sp).read()
    m=re.search(r"farm results (\S+)/(\d+)\)", t); r=re.search(r"shipped route (\S+)", t)
    k=re.search(r"^K=(\S+)",t,re.M).group(1)
    if not m: print("no ref", sp); continue
    q,n=m.groups(); route=r.group(1) if r else "?"
    res=show("results/%s/%s/result.txt"%(q,n)).strip().split("\n")[-1]
    it=re.search(r" it=(\d+)",res); it=it.group(1) if it else "0"
    sub="u4/auto" if route.startswith("u4_") else "auto"
    c=show("results/%s/%s/%s/cyc_%s.txt"%(q,n,sub,it))
    tot=re.search(r"TOTAL chain (\d+)\s+inter-wire (\d+)\s+other (\d+)\s+= (\d+)",c)
    arcs=re.search(r"cycle (\d+) arcs, tokens (\d+)",c)
    units=len([l for l in c.splitlines() if re.match(r"\s+\S+\s+chain",l)])
    if not tot: print("no total", k, q, n, sub, it); continue
    ch,w,o,P=map(int,tot.groups())
    rows.append((k,sub[:2],P,ch,w,o,units,arcs.group(2) if arcs else "?"))
print("%-20s %-4s %6s %6s %6s %6s %5s %s"%("kernel","form","P","chain","wire","other","units","tok"))
for k,f,P,ch,w,o,u,tk in rows:
    print("%-20s %-4s %6d %5.0f%% %5.0f%% %5.0f%% %5d %s  wire/unit %4.0f"%(k,"x4" if f=="u4" else "x2",P,100*ch/P,100*w/P,100*o/P,u,tk,w/max(u,1)))
import math
g=lambda v: math.exp(sum(map(math.log,v))/len(v))
print("geomean share: chain %.2f wire %.2f other %.2f over %d"%(g([r[3]/r[2] for r in rows if r[3]]), g([r[4]/r[2] for r in rows]), g([r[5]/r[2] for r in rows]), len(rows)))
