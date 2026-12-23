import subprocess, re
def sh(*a): return subprocess.run(a, capture_output=True, text=True).stdout
C = "origin/claude/cluster"
rows = sh("git", "show", "origin/claude/research:research/data/tripfuse/comp_ab_rows.tsv").splitlines()
hdr = rows[0].split("\t"); ref = {}
for l in rows[1:]:
    f = l.split("\t"); d = dict(zip(hdr, f))
    ref[(d["kernel"], d["seed"])] = (d.get("comp_lat"), f[3])
# all top-level result.txt lines on the cluster branch, once
g = sh("git", "grep", "-h", "-e", " status=PASS", C, "--", "results/*/[0-9]*/result.txt")
idx = {}
for l in g.splitlines():
    m = re.match(r"(\S+) (\d+) status=PASS.*?sdf=([0-9a-f]+).*?lat_call_sum_ns=(\d+)", l)
    if m: idx.setdefault((m.group(1), m.group(2), m.group(4)), set()).add(m.group(3))
out = {"same": 0, "diff": 0, "nopair": 0}
for part in "ab":
    for t in range(1, 25):
        p = "results/np_np_self_%s/%d" % (part, t)
        r = sh("git", "show", "%s:%s/result.txt" % (C, p))
        m = re.match(r"(\S+) (\d+) status=(\S+).*?sdf=([0-9a-f]+).*?lat_call_sum_ns=(\d+)", r)
        if not m: print(p, "no result"); continue
        k, s, st, sdf, lat = m.groups()
        cl = sh("git", "show", "%s:%s/cycle_lines.txt" % (C, p))
        ships = "p2" if "pass 2 ships" in cl else ("p1" if ("pass 1 ships" in cl or "no second pass" in cl or "ship" in cl.lower()) else "?")
        rl, arm = ref.get((k, s), (None, None))
        rs = idx.get((k, s, rl), set())
        same = sdf in rs
        tag = "SAME" if same else ("nopair" if not rs else "DIFF")
        print("%-20s %s %s %-4s new %s %5s | v29 %s %5s %s | %s" % (k, s, part+str(t), ships, sdf, lat, arm, rl, ",".join(sorted(rs)), tag))
