#!/usr/bin/env python3
"""wave_check.py REPO REF ROUTES_DIR REQ... -- before pass 2 collects a re-judge wave (README_all pass 2; helper dynwave
12-23): reads results/<REQ>/status.txt + <task>/result.txt from REF (e.g. origin/claude/cluster) and checks
  (1) COVERAGE: every row of the routes files the REQs read appears in exactly ONE request's array (a row in two
      requests = old and new mixed, or a rerun: FAIL), and has a result.txt (missing rows listed, not filled from anywhere);
  (2) ONE TOOL SET: every result.txt has the same patches= (dynsta patch-set md5) and lists its tree= values (main
      checks `git diff --quiet T1 T2 -- <tool paths>` between them when there are several);
  (3) SAME ROUTE: with --old REQ,REQ,... (the requests the wave replaces), fasm_md5 equals the old row's on every row
      whose env has no WRAP38_PORTB=1 (port-B rows change fasm by design: READ_FIRST);
and prints per-request status counts. Exit 0 only if (1) has no duplicate, (2) one patches= value, (3) no fasm change.
The routes file of a request: RT= in research/cluster/requests/<REQ>.sh at REF's commit line, else --rt REQ=rt."""
import argparse, collections, re, subprocess, sys
ap = argparse.ArgumentParser()
ap.add_argument("repo"); ap.add_argument("ref"); ap.add_argument("routes_dir"); ap.add_argument("reqs", nargs="+")
ap.add_argument("--old", default="", help="comma list of the replaced requests (fasm_md5 check)")
ap.add_argument("--rt", action="append", default=[], help="REQ=routes name (om, f20, ...), if not derivable")
a = ap.parse_args()
def batch(paths):
    p = subprocess.run(["git", "-C", a.repo, "cat-file", "--batch"], input="\n".join(paths) + "\n", capture_output=True, text=True)
    s, i, out = p.stdout, 0, []
    for _ in paths:
        j = s.index("\n", i); hdr = s[i:j]
        if hdr.endswith("missing"): out.append(None); i = j + 1; continue
        n = int(hdr.split()[2]); out.append(s[j + 1:j + 1 + n]); i = j + 1 + n + 1
    return out
RTO = dict(x.split("=", 1) for x in a.rt)
def req_rt(q, st):
    if q in RTO: return RTO[q]
    m = re.search(r"^commit\s+(\S+)", st or "", re.M)
    if m:
        body = batch(["%s:research/cluster/requests/%s.sh" % (m.group(1), q)])[0] or ""
        r = re.search(r"^RT=research/data/dynbuf/routes_(\w+)\.tsv", body, re.M)
        if r: return r.group(1)
    m = re.match(r"dyn\w*?_\d?(om|f20|f22|edn22|ompb|alt)", q)   # name fallback (dynrj341b_1omb -> om)
    return m.group(1) if m else None
def tasks(st):
    return [int(m.group(1)) for m in re.finditer(r"^(\d+) \S+ \S+ \S+ \S+$", st or "", re.M)]
def load(reqs):
    sts = batch(["%s:results/%s/status.txt" % (a.ref, q) for q in reqs])
    rows = []
    for q, st in zip(reqs, sts):
        rt = req_rt(q, st)
        if st is None or rt is None:
            print("FAIL %s: no status.txt or routes file" % q); rows.append((q, rt, None, None)); continue
        ts = tasks(st)
        res = batch(["%s:results/%s/%d/result.txt" % (a.ref, q, t) for t in ts])
        for t, r in zip(ts, res):
            rows.append((q, rt, t, dict(re.findall(r"(\w+)=(\S+)", (r or "").split("\n")[0])) if r else None))
    return rows
new = load(a.reqs); bad = 0
seen = collections.defaultdict(list)
for q, rt, t, kv in new:
    if t is not None: seen[(rt, t)].append(q)
route = {}
for rt in set(rt for _, rt, _, _ in new if rt):
    for l in open("%s/routes_%s.tsv" % (a.routes_dir, rt)):
        if l.startswith("#") or not l.strip(): continue
        f = l.rstrip("\n").split("\t"); route[(rt, int(f[0]))] = f
dup = {k: v for k, v in seen.items() if len(v) > 1}
miss_arr = sorted(k for k in route if k not in seen)
miss_res = sorted((rt, t) for q, rt, t, kv in new if t is not None and kv is None)
print("(1) coverage: %d routes rows, %d in an array, %d in two or more requests, %d in none, %d without result.txt"
      % (len(route), len(seen), len(dup), len(miss_arr), len(miss_res)))
for k, v in sorted(dup.items())[:20]: print("    DUPLICATE %s row %d: %s" % (k[0], k[1], " ".join(v)))
for k in miss_arr[:20]: print("    NOT IN ANY ARRAY %s row %d" % k)
for k in miss_res[:40]: print("    NO RESULT %s row %d" % k)
bad += len(dup) > 0
pm = collections.Counter(kv.get("patches", "-") for _, _, _, kv in new if kv)
tr = collections.Counter(kv.get("tree", "-") for _, _, _, kv in new if kv)
print("(2) patches= values: %s; tree= values: %s" % (dict(pm), dict(tr)))
bad += len(pm) != 1
if a.old:
    old = load(a.old.split(","))
    ofasm = {}
    for q, rt, t, kv in old:
        if kv and kv.get("fasm_md5", "-") != "-": ofasm[(rt, t)] = kv["fasm_md5"]
    same = diff = pbd = na = 0; dl = []
    for q, rt, t, kv in new:
        if not kv or (rt, t) not in ofasm or kv.get("fasm_md5", "-") == "-": na += 1; continue
        pb = "WRAP38_PORTB=1" in route[(rt, t)][6]
        if kv["fasm_md5"] == ofasm[(rt, t)]: same += 1
        elif pb: pbd += 1
        else: diff += 1; dl.append("%s %s row %d: %s -> %s" % (q, rt, t, ofasm[(rt, t)], kv["fasm_md5"]))
    print("(3) fasm_md5 vs the old row: same %d, port-B rows changed %d, NON-port-B rows changed %d, not comparable %d" % (same, pbd, diff, na))
    for l in dl[:20]: print("    ROUTE CHANGED " + l)
    bad += diff > 0
c = collections.defaultdict(collections.Counter)
for q, rt, t, kv in new:
    if t is not None: c[q][kv.get("status", "?") if kv else "no-result"] += 1
for q in a.reqs: print("    %s %s" % (q, dict(c[q])))
print("wave_check: %s" % ("PASS" if bad == 0 else "FAIL"))
sys.exit(0 if bad == 0 else 1)
