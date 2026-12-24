# xscan.py: every BENCHRES line with an x / z in a field VALUE in the farm's gensuite results (origin/claude/cluster)
import re, subprocess, sys, collections
G = ["git", "-C", sys.argv[1]]
ref = "origin/claude/cluster"
names = subprocess.run(G + ["ls-tree", "-r", "--name-only", ref, "results/"], capture_output=True, text=True).stdout.split("\n")
pat = re.compile(r"^results/(gensuite_[abcvx]\w*)/(\d+)/(g/([^/]+)/benchres.txt|vvp_ship/benchres.txt|rows.tsv|result.txt)$")
files = [n for n in names if pat.match(n)]
p = subprocess.Popen(G + ["cat-file", "--batch"], stdin=subprocess.PIPE, stdout=subprocess.PIPE)
def cat(n):
    p.stdin.write(("%s:%s\n" % (ref, n)).encode()); p.stdin.flush()
    hdr = p.stdout.readline().split()
    if hdr[-1] == b"missing": return ""
    data = p.stdout.read(int(hdr[2])); p.stdout.read(1); return data.decode(errors="replace")
rows, res = {}, {}
for n in files:
    m = pat.match(n); part, task = m.group(1), int(m.group(2))
    if n.endswith("rows.tsv"):
        for l in cat(n).splitlines():
            f = l.split("\t")
            if len(f) >= 3: rows[(part, task, f[0] + "_m" + f[1] if not f[2].startswith("vvp-") else "vvp_ship")] = f[2]
    elif n.endswith("result.txt"):
        res[(part, task)] = cat(n).strip()
out = []
for n in files:
    m = pat.match(n); part, task = m.group(1), int(m.group(2))
    if not n.endswith("benchres.txt"): continue
    run = m.group(4) or "vvp_ship"
    for l in cat(n).splitlines():
        if not l.startswith("BENCHRES"): continue
        d = re.findall(r"(\w+)=(\S+)", l)
        xf = [k for k, v in d if re.search(r"[xXzZ]", v)]
        if xf:
            b = dict(d)["batch"]; st = l.split()[-1]
            out.append((part, task, run, b, ",".join(xf), st, rows.get((part, task, run), "?"),
                        " ".join("%s=%s" % (k, v) for k, v in d if k in xf)))
k = lambda r: (r[0], r[1], r[2], int(r[3]))
for r in sorted(out, key=k): print("\t".join(map(str, r)))
sys.stderr.write("files %d, x lines %d, runs %d, tasks %d\n" % (sum(1 for n in files if n.endswith('benchres.txt')), len(out),
                 len({r[:3] for r in out}), len({r[:2] for r in out})))
for (part, task) in sorted({r[:2] for r in out}):
    kern = re.search(r"kernel=(\S+) seed=(\S+)", res.get((part, task), "")); st = re.match(r"status=(\S+)", res.get((part, task), ""))
    sys.stderr.write("%s/%d %s s%s %s\n" % (part, task, kern.group(1) if kern else "?", kern.group(2) if kern else "?", st.group(1) if st else "?"))
