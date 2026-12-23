#!/usr/bin/env python3
"""clean_frac_all.py: re-judge status (rj_ship_a, then rj_ship_ar; last wins) of every route that enters the full suite's
form-matched means: the 37 (ours_v30.tsv EDGE rows, digitsum folded into digitdiv, first per seed) + validation (ours_val.tsv
less modul64). Result 12-23 19:0xZ: 37 94/148 CLEAN, val 34/56, full 128/204 = 62.7 %."""
import re, csv, collections
RS="/tmp/bot/t274/c1/rs"; FARM="/tmp/bot/t273/cl/results"
def last(p):
    try:
        L=[x for x in open(p).read().splitlines() if "status=" in x]; return dict(re.findall(r"(\w+)=(\S+)", L[-1])) if L else None
    except OSError: return None
st={}
for part, routes in (("rj_ship_a","routes_rj_a.tsv"),("rj_ship_ar","routes_rj_ar.tsv")):
    for l in open(RS+"/research/data/reaudit/"+routes):
        if l.startswith("#") or not l.strip(): continue
        c=l.rstrip("\n").split("\t"); n,sett,k,s,f=c[:5]
        d=last("%s/%s/%s/result.txt"%(FARM,part,n)); st[(sett,k,s,f)]=d["status"] if d else "NO-RESULT"
ov=list(csv.DictReader(open(RS+"/research/data/headline38/ours_v30.tsv"),delimiter="\t"))
seen=set(); c=collections.Counter()
for r in ov:
    if r["status"] not in ("EDGE","EDGE-AT-FLOOR"): continue
    kk={"digitsum":"digitdiv"}.get(r["kernel"],r["kernel"])
    if (kk,r["seed"]) in seen: continue
    seen.add((kk,r["seed"])); c[st.get(("h",r["kernel"],r["seed"],r["form"]),"NONE")]+=1
print("37:", sum(c.values()), dict(c))
vv=list(csv.DictReader(open(RS+"/research/data/validation/table/ours_val.tsv"),delimiter="\t"))
c2=collections.Counter(st.get(("v",r["kernel"],r["seed"],r["form"]),"NONE") for r in vv if r["kernel"]!="modul64")
print("val:", sum(c2.values()), dict(c2))
t=c+c2; print("full:", sum(t.values()), dict(t), "%.1f%% CLEAN"%(100*t["CLEAN"]/sum(t.values())))
