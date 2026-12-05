import collections,re,sys
def load(p):
    selfc=collections.Counter(); inc=collections.Counter(); tot=0; fk=0; base=0
    for l in open(p):
        st,_,n=l.rstrip('\n').rpartition(' '); n=int(n); tot+=n
        fr=[re.sub(r' \((?:.*/)?([^/]*\.py):\d+\)$',r' (\1)',f) for f in st.split(';')[1:]]
        isf=any('Pool.run' in f for f in fr) and any(f.startswith('worker ') for f in fr)
        if isf: fk+=n
        if fr: selfc[fr[-1]]+=n
        for f in set(fr): inc[f]+=n
    return selfc,inc,tot,fk
a=load(sys.argv[1]); b=load(sys.argv[2])
print(f"samples v19 {a[2]} (forks {a[3]}), r6a {b[2]} (forks {b[3]}); ratio {b[2]/a[2]:.3f}")
print("--- self samples, biggest r6a - v19 differences")
keys=set(a[0])|set(b[0])
for k in sorted(keys,key=lambda k:-(abs(b[0][k]-a[0][k])))[:22]:
    print(f"{a[0][k]:7d} {b[0][k]:7d} {b[0][k]-a[0][k]:+7d}  {k}")
print("--- inclusive, selected")
for k in ['worker (corner_audit.py)','main (tighten.py)','main (skew.py)','rule_a_from_link (corner_audit.py)','rule_a_joined (corner_audit.py)',
          'main.<locals>.one_check (skew.py)','check_memo (ca_fast.py)','call (ca_fast.py)','_valid (ca_fast.py)','_fine_ok (ca_fast.py)','deepcopy (copy.py)',
          'fine_level_at (ca_fast.py)','fine_level_get (ca_fast.py)','_fine (ca_fast.py)','touch_quiet (ca_fast.py)','touch (ca_fast.py)','walk (skew.py)','_per_site (corner_audit.py)']:
    print(f"{a[1][k]:7d} {b[1][k]:7d} {b[1][k]-a[1][k]:+7d}  {k}")
