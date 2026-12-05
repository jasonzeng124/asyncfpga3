import collections, re, sys
self_c = collections.Counter(); incl = collections.Counter(); tot = 0
for l in open(sys.argv[1]):
    st, _, n = l.rstrip('\n').rpartition(' '); n = int(n); tot += n
    fr = st.split(';')
    def key(f):
        m = re.match(r'(.*?) \((?:.*/)?([^/:]+):(\d+)\)', f)
        return f"{m.group(1)} ({m.group(2)})" if m else f
    self_c[key(fr[-1])] += n
    for k in set(key(f) for f in fr): incl[k] += n
print("samples", tot)
print("--- self")
for k, v in self_c.most_common(30): print(f"{100*v/tot:5.1f}% {k}")
print("--- inclusive")
for k, v in incl.most_common(60): print(f"{100*v/tot:5.1f}% {k}")
