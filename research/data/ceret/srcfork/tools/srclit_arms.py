import re,sys
bits={('countloop','x4'):62,('xorshift','x4'):372,('twoloops','x4'):434,('quadrec','x4'):124,('varshift','x4'):310,
      ('xorshift','x2'):186,('twoloops','x2'):186,('quadrec','x2'):62,('varshift','x2'):124}
arms={}
for ln in open(sys.argv[1]):
    m=re.match(r'\s*(\d+) (\S+)\s+(x\d) s(\d) (\S+)\s+(\S*)\s+luts\s+(\d+)->\s*(\d*) .*lat\s+(\d+)->\s*(\d*) .*P\s+(\d+)->\s*(\d*) ceret (\S*)',ln)
    if not m: continue
    t,k,a,s,st,rule,lc,lr,tc,tr,pc,pr,ce=m.groups()
    if st!='PASS': continue
    arms.setdefault((k,a),[]).append((int(lc),int(lr),int(tc),int(tr),int(pc),int(pr)))
print("arm\tn\tdluts_mean\t%bits\tlat_ratio_%\tP_ratio_%")
import math
gl=[];gp=[]
for key in bits:
    v=arms.get(key,[]); n=len(v)
    if not n: continue
    dl=sum(r-c for c,r,*_ in v)/n
    lat=(sum(x[3] for x in v)/sum(x[2] for x in v)-1)*100
    P=(sum(x[5] for x in v)/sum(x[4] for x in v)-1)*100
    gl+= [math.log(x[3]/x[2]) for x in v]; gp+=[math.log(x[5]/x[4]) for x in v]
    print("%s %s\t%d\t%+.1f\t%.0f%%\t%+.1f\t%+.1f"%(key[0],key[1],n,dl,-dl/bits[key]*100,lat,P))
print("all %d pairs: call sum geomean %+.2f %%, P geomean %+.2f %%"%(len(gl),(math.exp(sum(gl)/len(gl))-1)*100,(math.exp(sum(gp)/len(gp))-1)*100))
