# agg3.py DIR: instr2.py (extended) stats per part of skew.walk's C call, parent vs forks; + instr3's level identity
import glob, os, sys, collections
d = sys.argv[1]
forks = {}
fp = os.path.join(d, "st.forks")
for l in (open(fp) if os.path.exists(fp) else []):
    f = l.split(); forks[int(f[1])] = (float(f[2]), float(f[3]), int(f[4]))
for t in glob.glob(os.path.join(d, "time_*.txt")):
    print(os.path.basename(t), open(t).read().strip())
fu = sum(v[0] for v in forks.values()); fs = sum(v[1] for v in forks.values()); ff = sum(v[2] for v in forks.values())
print("forks %d: user %.1f sys %.1f minflt %d (%.0f / fork)" % (len(forks), fu, fs, ff, ff / max(1, len(forks))))
if os.path.exists(os.path.join(d, "st.gc")):
    print(open(os.path.join(d, "st.gc")).read().strip())
PARTS = ["SY", "RF", "RS", "L", "P1", "P2", "P3", "SD", "tot"]
S = collections.defaultdict(lambda: collections.defaultdict(lambda: [0, 0, 0, 0]))
C = collections.defaultdict(lambda: [0, 0, 0])
for fn in glob.glob(os.path.join(d, "st.[0-9]*")):
    if fn.endswith(".r"):
        continue
    pid = int(fn.rsplit(".", 1)[1])
    who = "fork" if pid in forks else "parent"
    for l in open(fn):
        if not l.startswith("W "):
            continue
        head, *groups = l.split("|")
        h = head.split()
        nc, lng, res, slot, nlv, reach = (int(x) for x in h[1:7])
        keys = [(who, "all"), (who, ("lng" if lng else "sht") + ("/res" if res else "/full"))]
        for g in groups:
            g = g.split(); name = g[0]; vals = [int(x) for x in g[1:5]]
            for k in keys:
                a = S[k][name]
                for i in range(4):
                    a[i] += vals[i]
        for k in keys:
            C[k][0] += 1; C[k][1] += nlv; C[k][2] += reach
print("thread CPU s (faults) per part: SY = arguments + graph/stops/binc sync (RF = rows_for, inside SY); RS = the resumed level's table read;")
print("L = relaxation loop; P1/P2/P3 = PyLong / tab / pred dict build; SD = crossing seeds; tot = whole call")
print("%-6s %-9s %6s %6s %9s " % ("who", "kind", "calls", "levels", "pins") + " ".join("%15s" % p for p in PARTS))
for k in sorted(S):
    print("%-6s %-9s %6d %6d %9d " % (k[0], k[1], *C[k]) + " ".join("%7.2f(%6dk)" % (S[k][p][0] / 1e9, S[k][p][3] / 1000) for p in PARTS))
# level identity (instr3)
R = collections.defaultdict(lambda: [0] * 6)
for fn in glob.glob(os.path.join(d, "st.*.r")):
    for l in open(fn):
        f = l.split()
        k = (f[1], f[2]); a = R[k]
        fsv, nl, ncmp, nid, pid_, pall, nb = (int(x) for x in f[3:10])
        a[0] += 1; a[1] += nl - fsv; a[2] += ncmp; a[3] += nid; a[4] += pid_; a[5] += pall
for k in sorted(R):
    a = R[k]
    print("redo %-10s %-6s calls %5d levels made %6d compared %6d identical %6d (%.1f%%) pins identical %9d of %9d (%.1f%%)" % (
        k[0], k[1], a[0], a[1], a[2], a[3], 100 * a[3] / max(1, a[2]), a[4], a[5], 100 * a[4] / max(1, a[5])))
