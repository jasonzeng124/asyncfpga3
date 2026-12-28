"""agg.py PROFDIR [N] -- top functions of the parent and of all children summed."""
import glob, os, pstats, sys, io
d = sys.argv[1]; N = int(sys.argv[2]) if len(sys.argv) > 2 else 25

def name(k):
    f, l, fn = k
    for cut in ("/wt/", "/v3/", "/rc/", "/repo/"):
        if cut in f:
            f = f.split(cut, 1)[1]
    return "%s:%d(%s)" % (f, l, fn)

def show(st, label, n):
    tot = sum(v[2] for v in st.stats.values())
    print("%s: %.1f s profiled (own time summed)" % (label, tot))
    rows = sorted(st.stats.items(), key=lambda kv: -kv[1][2])[:n]
    for k, v in rows:
        print("  self %8.1f s %5.1f %%  calls %10d  %s" % (v[2], 100 * v[2] / tot, v[1], name(k)))
    print(" cumulative (repo code):")
    rows = sorted(((k, v) for k, v in st.stats.items() if k[0].startswith(("/tmp", "/orcd"))), key=lambda kv: -kv[1][3])[:n]
    for k, v in rows:
        print("  cum  %8.1f s %5.1f %%  calls %10d  %s" % (v[3], 100 * v[3] / tot, v[1], name(k)))

tf = os.path.join(d, "times.txt"); print(open(tf).read().strip() if os.path.exists(tf) else "(running)")
os.path.exists(os.path.join(d, "parent.prof")) and show(pstats.Stats(os.path.join(d, "parent.prof")), "parent", N)
ch = sorted(glob.glob(os.path.join(d, "child_*.prof")))
if ch:
    st = pstats.Stats(ch[0])
    for c in ch[1:]:
        st.add(c)
    show(st, "children (%d forks)" % len(ch), N)
