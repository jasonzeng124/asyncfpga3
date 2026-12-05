import collections, re, sys
# children of frame NAME (first occurrence from the root) in fork stacks, and callers of LEAF
name, leaf = sys.argv[2], sys.argv[3]
tot = 0; kids = collections.Counter(); callers = collections.Counter()
def key(f):
    m = re.match(r'(.*?) \((?:.*/)?([^/:]+):(\d+)\)', f)
    return (f"{m.group(1)} ({m.group(2)}:{m.group(3)})", f"{m.group(1)} ({m.group(2)})") if m else (f, f)
for l in open(sys.argv[1]):
    st, _, n = l.rstrip('\n').rpartition(' '); n = int(n); tot += n
    fr = [key(f) for f in st.split(';')]
    short = [b for a, b in fr]
    if 'Pool.run (ca_fast.py)' not in short: continue
    if name in short:
        i = short.index(name)
        kids[fr[i+1][0] if i + 1 < len(fr) else '(self)'] += n
    if short[-1] == leaf:
        callers[' < '.join(b for a, b in fr[-4:-1][::-1])] += n
print(f"--- children of {name} (with call line), % of all")
for k, v in kids.most_common(25): print(f"{100*v/tot:5.1f}% {k}")
print(f"--- callers of {leaf}")
for k, v in callers.most_common(10): print(f"{100*v/tot:5.1f}% {k}")
