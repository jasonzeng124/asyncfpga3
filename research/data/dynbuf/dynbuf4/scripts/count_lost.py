#!/usr/bin/env python3
"""count_lost.py REPO REF -- every dynbuf_* route result on REF: status / reason; for reason=GLS-FAILED the gls.log
delay-gate line (nocell / lost cell arcs) and the fasm_equiv verdict line. Prints one TSV row per GLS-FAILED task and
a summary by kernel/form/wave."""
import collections, re, subprocess, sys
repo, ref = sys.argv[1:3]
ls = subprocess.run(["git", "-C", repo, "ls-tree", "-r", "--name-only", ref, "results/"], capture_output=True, text=True, check=True).stdout.split()
res = [p for p in ls if re.fullmatch(r"results/dynbuf_(?!milp)[^/]+/\d+/result\.txt", p)]
have = set(ls)
def show(p):
    return subprocess.run(["git", "-C", repo, "show", "%s:%s" % (ref, p)], capture_output=True, text=True).stdout
st = collections.Counter(); rows = []
for p in sorted(res, key=lambda x: (x.split("/")[1], int(x.split("/")[2]))):
    req, task = p.split("/")[1:3]
    t = show(p).strip().splitlines()
    if not t:
        st[(req, "EMPTY")] += 1; continue
    l = t[0]
    kv = dict(re.findall(r"(\w+)=(\S+)", l))
    st[(req, kv.get("status", "?"))] += 1
    if kv.get("reason") == "GLS-FAILED":
        g = "results/%s/%s/gls.log" % (req, task)
        gl = show(g) if g in have else ""
        gate = re.search(r"delay gate: (\d+) nocell arcs, (\d+) lost cell arcs", gl)
        names = re.search(r"fasm2net lost arcs (\d+)", gl)
        verd = re.search(r"VERDICT: ([A-Z ]+)", gl)
        other = "" if gate else (gl.strip().splitlines()[-1][:100] if gl.strip() else "no gls.log")
        rows.append((req, task, kv.get("kernel"), kv.get("form"), kv.get("seed"), kv.get("front"), kv.get("nextpnr"),
                     gate.group(1) if gate else "-", gate.group(2) if gate else "-", verd.group(1).strip() if verd else "-", other))
print("# request\ttask\tkernel\tform\tseed\tfront\tnextpnr\tnocell\tlost\tequiv\tother")
for r in rows:
    print("\t".join(map(str, r)))
print("# status by request: " + "; ".join("%s %s %d" % (a, b, n) for (a, b), n in sorted(st.items())))
print("# route results read: %d" % len(res))
by = collections.Counter((r[2], r[3]) for r in rows if r[8] not in ("-", "0"))
print("# lost>0 by kernel/form: " + "; ".join("%s %s %d" % (k, f, n) for (k, f), n in sorted(by.items())))
byw = collections.Counter((r[0][:-1] if r[0][-1].isalpha() and not r[0].endswith("ompb") else r[0], r[3]) for r in rows if r[8] not in ("-", "0"))
print("# lost>0 by wave/form: " + "; ".join("%s %s %d" % (k, f, n) for (k, f), n in sorted(byw.items())))
