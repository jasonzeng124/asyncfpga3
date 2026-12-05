import collections,re,sys,os
def share(p):
    tot=fk=tw=sg=ra=bw=0
    for l in open(p):
        st,_,n=l.rstrip('\n').rpartition(' '); n=int(n); tot+=n
        fr=st.split(';')
        isf=any('ca_fast.py:9' in f and 'Pool.run' in f for f in fr) and any(f.startswith('worker ') for f in fr)
        if isf: fk+=n
        if any(re.match(r'walk \((?:.*/)?tighten\.py',f) for f in fr): tw+=n
        if any(re.match(r'main \((?:.*/)?skew\.py:(\d+)\)',f) and 1150<=int(re.match(r'main \((?:.*/)?skew\.py:(\d+)\)',f).group(1))<=1395 for f in fr): sg+=n
        if any(f.startswith('rule_a_') for f in fr): ra+=n
    return tot,fk,tw,sg,ra
print(f"{'route':16s} {'samples':>8s} {'forks':>6s} {'tighten.walk':>12s} {'skew gates':>10s} {'rule_a':>7s}")
for d in sys.argv[1:]:
    t,f,w,g,r=share(d)
    print(f"{os.path.basename(os.path.dirname(d)):16s} {t:8d} {100*f/t:5.1f}% {100*w/t:11.1f}% {100*g/t:9.1f}% {100*r/t:6.1f}%")
