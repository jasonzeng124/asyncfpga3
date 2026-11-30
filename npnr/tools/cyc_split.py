#!/usr/bin/env python3
"""cyc_split.py ARM -- for every PASS task of a farm arm (np_NAME on origin/claude/cluster), the shipped route's critical cycle
(auto/cyc_*.txt whose P is the result's) split into delay-line chains, wire between instances and the rest (cells and
arcs inside instances), with the three instances holding most of the rest; then the means over kernels. Run from the
repo after `git fetch origin claude/cluster`."""
import sys, re, subprocess
from collections import defaultdict
REF="origin/claude/cluster"; arm=sys.argv[1]
def git(*a):
    r=subprocess.run(["git"]+list(a),capture_output=True,text=True); return r.stdout if r.returncode==0 else ""
files=git("ls-tree","-r","--name-only",REF,"results/%s/"%arm).split()
tasks=sorted({f.split('/')[2] for f in files if f.split('/')[2].isdigit()},key=int)
agg=defaultdict(float); kinds=defaultdict(float); n=0
for t in tasks:
    res=git("show","%s:results/%s/%s/result.txt"%(REF,arm,t)).strip()
    if not res: continue
    line=res.splitlines()[-1]; m=re.search(r"\bP=(\d+)",line)
    if "status=PASS" not in line or not m: continue
    P=int(m.group(1)); k=line.split()[0]
    cyc=[f for f in files if f.startswith("results/%s/%s/auto/cyc_"%(arm,t)) and "untrimmed" not in f and "_r" not in f.split('/')[-1]]
    best=None
    for f in cyc:
        txt=git("show",REF+":"+f)
        if re.search(r"P=%d\b"%P,txt.splitlines()[0] if txt else ""): best=txt
    if not best: print("%-20s P %6d: no cyc file matches"%(k,P)); continue
    tot=re.search(r"TOTAL chain (\d+)\s+inter-wire (\d+)\s+other (\d+)",best)
    c,w,o=map(int,tot.groups()); n+=1; T=c+w+o  # a cycle of k tokens sums to k x P: shares are of the sum
    for key,v in (("chain",c),("wire",w),("other",o)): agg[key]+=v/T
    top=[]
    for l in best.splitlines()[1:]:
        mm=re.match(r"\s+(\S+)\s+chain\s+(\d+).*inter-wire\s+(\d+)\s+other\s+(\d+)",l)
        if mm and mm.group(1)!="TOTAL":
            nm=mm.group(1); ot=int(mm.group(4)); kind=re.sub(r"\d+","",nm.split('_')[0] if not nm.startswith('umem') else 'umem_controller')
            kinds[kind]+=ot/T; top.append((ot,nm))
    top.sort(reverse=True)
    print("%-20s P %6d chain %4.1f%% wire %4.1f%% other %4.1f%%  top other: %s"%(k,P,100*c/T,100*w/T,100*o/T,", ".join("%s %d"%(b,a) for a,b in top[:3])))
print("mean over %d kernels: chain %.1f%% wire %.1f%% other %.1f%%"%(n,100*agg['chain']/n,100*agg['wire']/n,100*agg['other']/n))
print("other by kind (mean share of P):", ", ".join("%s %.1f%%"%(k,100*v/n) for k,v in sorted(kinds.items(),key=lambda x:-x[1])[:10]))
