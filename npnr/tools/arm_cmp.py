#!/usr/bin/env python3
"""arm_cmp.py ARM_A ARM_B -- two farm A/B arms (np_NAME on origin/claude/cluster) kernel by kernel: P (or call latency
when neither has a period) of B over A where both PASS, and their geometric means. Run from the repo after
`git fetch origin claude/cluster`."""
import sys, re, subprocess, math
REF="origin/claude/cluster"
def git(*a):
    r=subprocess.run(["git"]+list(a),capture_output=True,text=True); return r.stdout if r.returncode==0 else ""
def arm(name):
    out={}
    for t in git("ls-tree","--name-only",REF+":results/"+name).split():
        if not t.isdigit(): continue
        res=git("show","%s:results/%s/%s/result.txt"%(REF,name,t)).strip()
        if not res: continue
        line=res.splitlines()[-1]; k=line.split()[0]
        st=re.search(r"status=(\S+)",line); P=re.search(r"\bP=(\d+)",line); L=re.search(r"lat_call_sum_ns=(\d+)",line)
        out[k]=(st.group(1) if st else None, int(P.group(1)) if P else None, int(L.group(1)) if L else None)
    return out
a,b=arm(sys.argv[1]),arm(sys.argv[2])
rs=[];ls=[]
for k in sorted(set(a)&set(b)):
    sa,pa,la=a[k]; sb,pb,lb=b[k]
    r = pb/pa if (sa==sb=="PASS" and pa and pb) else None
    l = lb/la if (sa==sb=="PASS" and not pa and not pb and la and lb) else None
    if r: rs.append(r)
    if l: ls.append(l)
    print("%-22s %-6s %7s | %-6s %7s  %s"%(k,sa,pa if pa else la,sb,pb if pb else lb,("P %.3f"%r) if r else (("lat %.3f"%l) if l else "")))
g=lambda x: math.exp(sum(map(math.log,x))/len(x)) if x else float('nan')
print("%s vs %s: P geomean %.3f over %d, lat %.3f over %d"%(sys.argv[2],sys.argv[1],g(rs),len(rs),g(ls),len(ls)))
