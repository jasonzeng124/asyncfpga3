import subprocess, re, sys, statistics as st
S = sys.argv[1]
paths = open(S + "/v18res.txt").read().split()
# resumes (_r1) override their part's task
def key(p):
    m = re.match(r"results/suite13t_s5a_v18_([1-4][ab])(_r1)?/(\d+)/result.txt", p); return m.group(1), int(m.group(3)), bool(m.group(2))
inp = "".join("origin/claude/cluster:%s\n" % p for p in paths)
out = subprocess.run(["git", "cat-file", "--batch"], input=inp, capture_output=True, text=True).stdout
# parse batch: header "<sha> blob <size>" then content
res = {}; i = 0; lines = out.split("\n"); pi = 0; pos = 0
data = out.encode()
idx = 0
for p in paths:
    nl = data.index(b"\n", idx); hdr = data[idx:nl].decode().split(); size = int(hdr[2])
    body = data[nl+1: nl+1+size].decode(); idx = nl + 1 + size + 1
    last = [l for l in body.strip().splitlines() if l.strip()]
    if not last: continue
    part, t, r1 = key(p)
    prev = res.get((part, t))
    if prev is None or r1: res[(part, t)] = last[-1]
def f(r, k):
    m = re.search(r"\b%s=(\S+)" % k, r); return m.group(1) if m else None
by = {}
for (part, t), r in res.items():
    w = r.split(); k, s = w[0], w[1]
    if f(r, "status") != "PASS": continue
    by.setdefault(k, {})[s] = r
rows = []
for k in sorted(by):
    for metric in ("P", "lat_call_sum_ns"):
        v = [float(f(r, metric)) for r in by[k].values() if f(r, metric) not in (None, "NA")]
        if len(v) < 3: continue
        m = st.mean(v); rows.append((k, metric, len(v), m, min(v), max(v), (m - min(v)) / m * 100, (max(v) - min(v)) / m * 100))
for metric in ("P", "lat_call_sum_ns"):
    rr = [r for r in rows if r[1] == metric]
    print("== %s: %d kernels with >=3 PASS seeds" % (metric, len(rr)))
    for r in rr: print("  %-16s n=%d mean %8.0f min %8.0f max %8.0f  best-vs-mean %5.1f %%  range %5.1f %%" % (r[0], r[2], r[3], r[4], r[5], r[6], r[7]))
    g = [r[6] for r in rr]; print("  best-of-n vs mean: median %.1f %%, mean %.1f %%, max %.1f %%" % (st.median(g), st.mean(g), max(g)))
    import math
    gm = math.exp(st.mean(math.log(r[4] / r[3]) for r in rr)); print("  geomean(min/mean) = %.3f" % gm)
