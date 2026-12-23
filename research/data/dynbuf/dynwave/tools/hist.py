#!/usr/bin/env python3
"""hist.py REPO OUT.tsv -- every task of every dynbuf_* request on origin/claude/cluster: request, task, routes file,
state, seconds, and the result.txt fields (status, kernel, form, sta_meas, sta_so_slow, gls_p_ps, gls_at_p, ctl, fasm_md5)."""
import subprocess, sys, re
R, OUT = sys.argv[1], sys.argv[2]
REF = "origin/claude/cluster"
def git(*a):
    return subprocess.run(["git", "-C", R] + list(a), capture_output=True, text=True).stdout
reqs = [l.split("/")[-1] for l in git("ls-tree", "--name-only", REF, "results/").split() if l.startswith("results/dynbuf_")]
RT = {"oma": "om", "omb": "om", "omc": "om", "omarc": "om", "ompb": "ompb", "edn22": "edn22", "ednarc": "edn22",
      "alta": "alt", "altb": "alt", "altr": "alt", "f20a": "f20", "f20b": "f20", "f20c": "f20", "f20d": "f20", "f20cr": "f20",
      "f20ar": "f20", "f20arc": "f20", "f22a": "f22", "f22b": "f22", "f22c": "f22", "f22d": "f22", "f22arc": "f22"}
# batch read
paths = []
for q in reqs:
    paths.append("%s:results/%s/status.txt" % (REF, q))
p = subprocess.run(["git", "-C", R, "cat-file", "--batch"], input="\n".join(paths) + "\n", capture_output=True, text=True)
def parse_batch(s, n):
    out, i = [], 0
    for _ in range(n):
        j = s.index("\n", i); hdr = s[i:j]
        if hdr.endswith("missing"):
            out.append(None); i = j + 1; continue
        size = int(hdr.split()[2]); out.append(s[j + 1:j + 1 + size]); i = j + 1 + size + 1
    return out
sts = parse_batch(p.stdout, len(paths))
rows = []
for q, st in zip(reqs, sts):
    if st is None: continue
    w = q[len("dynbuf_"):]
    if w not in RT: continue
    commit = re.search(r"^commit\s+(\S+)", st, re.M)
    lim = re.search(r"cores, (\S+), (\d+) min", st)
    for l in st.splitlines():
        m = re.match(r"^(\d+) (\S+) (\S+) (\S+) (\S+)$", l)
        if m:
            rows.append([q, m.group(1), RT[w], m.group(2), m.group(5), (commit.group(1)[:10] if commit else "-"), (lim.group(2) if lim else "-")])
paths = ["%s:results/%s/%s/result.txt" % (REF, r[0], r[1]) for r in rows]
p = subprocess.run(["git", "-C", R, "cat-file", "--batch"], input="\n".join(paths) + "\n", capture_output=True, text=True)
res = parse_batch(p.stdout, len(paths))
F = ["status", "kernel", "form", "front", "sta_meas", "sta_so_slow", "sta_so_crpr_u", "gls_p_ps", "gls_at_p", "gls_at_neg", "ctl_neg", "ctl_flip", "fasm_md5", "sample", "reason"]
with open(OUT, "w") as f:
    f.write("\t".join(["req", "task", "rt", "state", "seconds", "commit", "limit"] + F) + "\n")
    for r, t in zip(rows, res):
        d = {}
        if t:
            line = t.splitlines()[0] if t.strip() else ""
            for kv in re.findall(r"(\w+)=(\S+)", line):
                d.setdefault(kv[0], kv[1])
        f.write("\t".join(r + [d.get(k, "-") for k in F]) + "\n")
print(len(rows), "tasks")
