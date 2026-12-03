import collections, re, sys
tot = 0; self_ = collections.Counter(); incl = collections.Counter()
def key(f):
    m = re.match(r"(.*?) \((.*?)(?::\d+)?\)$", f)
    return (m.group(1) + " " + m.group(2).split("/")[-1]) if m else f
for ln in open(sys.argv[1]):
    ln = ln.rstrip("\n")
    if not ln: continue
    stack, n = ln.rsplit(" ", 1); n = int(n); tot += n
    ks = [key(f) for f in stack.split(";")]
    self_[ks[-1]] += n
    for k in set(ks): incl[k] += n
N = int(sys.argv[2]) if len(sys.argv) > 2 else 25
print("total samples", tot)
print("== inclusive"); [print("%5.1f%%  %s" % (100.0 * v / tot, k[:140])) for k, v in incl.most_common(N)]
print("== self"); [print("%5.1f%%  %s" % (100.0 * v / tot, k[:140])) for k, v in self_.most_common(N)]
