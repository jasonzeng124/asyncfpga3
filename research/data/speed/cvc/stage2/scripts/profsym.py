import bisect, collections, sys
syms=[]
for l in open(sys.argv[1]):
    p=l.split()
    if len(p)==3:
        try: syms.append((int(p[0],16),p[2]))
        except: pass
syms.sort(); keys=[a for a,_ in syms]
c=collections.Counter()
for l in open(sys.argv[2]):
    a=int(l,16); i=bisect.bisect_right(keys,a)-1
    c[syms[i][1] if i>=0 and a < 0x10000000 else 'libc/other:%x'%(a>>20)]+=1
tot=sum(c.values())
for k,v in c.most_common(int(sys.argv[3]) if len(sys.argv)>3 else 30): print("%6d %5.1f%% %s"%(v,100*v/tot,k))
