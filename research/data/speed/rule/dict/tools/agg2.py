# agg2.py DIR: summarize instr2.py's stats (DIR/st.<pid>, st.forks, st.gc): skew.walk's dict-build parts, parent vs forks
import glob, os, sys, collections
d = sys.argv[1]
forks = {}
for l in open(os.path.join(d, "st.forks")) if os.path.exists(os.path.join(d, "st.forks")) else []:
    f = l.split(); forks[int(f[1])] = (float(f[2]), float(f[3]), int(f[4]))
tm = open(os.path.join(d, "time_0.31.txt")).read().strip() if os.path.exists(os.path.join(d, "time_0.31.txt")) else ""
print(d, tm)
fu = sum(v[0] for v in forks.values()); fs = sum(v[1] for v in forks.values()); ff = sum(v[2] for v in forks.values())
print("forks %d: user %.1f sys %.1f minflt %d (%.0f / fork)" % (len(forks), fu, fs, ff, ff / max(1, len(forks))))
if os.path.exists(os.path.join(d, "st.gc")):
    print(open(os.path.join(d, "st.gc")).read().strip())
S = collections.defaultdict(lambda: [0] * 32)
for fn in glob.glob(os.path.join(d, "st.*")):
    try:
        pid = int(fn.rsplit(".", 1)[1])
    except ValueError:
        continue
    who = "fork" if pid in forks else "parent"
    for l in open(fn):
        f = l.split()
        if f[0] != "W":
            continue
        nc, lng, res, slot, nlv, reach, small, pmiss = (int(x) for x in f[1:9])
        nums = [int(x) for x in f[10:] if x not in ("|", "L", "P1", "P2", "P3", "tot")]
        first = "1st" if nc == 1 else ("2-3" if nc <= 3 else "4+")
        for key in ((who, "all"), (who, "lng" if lng else "sht"), (who, first)):
            a = S[key]
            a[0] += 1; a[1] += nlv; a[2] += reach; a[3] += small; a[4] += pmiss
            for i, x in enumerate(nums):
                a[5 + i] += x
print("%-6s %-4s %6s %7s %10s %6s %8s | %-28s | %-28s | %-28s | %-28s | %s" % ("who", "kind", "calls", "levels", "pins", "small%", "pmiss",
      "loop s (u/s/flt)", "P1 PyLong s (u/s/flt)", "P2 tab s (u/s/flt)", "P3 pred s (u/s/flt)", "dict ns/pin  total s"))
for key in sorted(S):
    a = S[key]
    def part(i):
        return "%6.2f %6.2f/%5.2f %8d" % (a[5 + 4 * i] / 1e9, a[6 + 4 * i] / 1e6, a[7 + 4 * i] / 1e6, a[8 + 4 * i])
    dict_ns = a[9] + a[13] + a[17]
    print("%-6s %-4s %6d %7d %10d %5.1f%% %8d | %s | %s | %s | %s | %6.0f %7.2f" % (key[0], key[1], a[0], a[1], a[2], 100 * a[3] / max(1, a[2]), a[4],
          part(0), part(1), part(2), part(3), dict_ns / max(1, a[2]), a[21] / 1e9))
