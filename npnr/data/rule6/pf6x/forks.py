import collections, re, sys
tot = 0; fk = 0; lvl = collections.Counter(); selfk = collections.Counter(); kind = collections.Counter()
def key(f):
    m = re.match(r'(.*?) \((?:.*/)?([^/:]+):(\d+)\)', f)
    return f"{m.group(1)} ({m.group(2)})" if m else f
for l in open(sys.argv[1]):
    st, _, n = l.rstrip('\n').rpartition(' '); n = int(n); tot += n
    fr = [key(f) for f in st.split(';')]
    if 'Pool.run (ca_fast.py)' not in fr: continue
    fk += n
    kind['verify' if 'main.<locals>.verify (corner_audit.py)' in fr else 'sens/other'] += n
    # the first frame under the worker
    try: i = len(fr) - 1 - fr[::-1].index('worker (corner_audit.py)')
    except ValueError: lvl['(no worker)'] += n; continue
    nxt = fr[i+1] if i + 1 < len(fr) else '(worker self)'
    if nxt.startswith('worker.<locals>') and i + 2 < len(fr): nxt = nxt + ' > ' + fr[i+2]
    lvl[nxt] += n
    selfk[fr[-1]] += n
print(f"forks {100*fk/tot:.1f}% of {tot}; " + ", ".join(f"{k} {100*v/tot:.1f}%" for k, v in kind.items()))
print("--- under worker (in forks), % of all samples")
for k, v in lvl.most_common(14): print(f"{100*v/tot:5.1f}% {k}")
print("--- self in forks")
for k, v in selfk.most_common(20): print(f"{100*v/tot:5.1f}% {k}")
