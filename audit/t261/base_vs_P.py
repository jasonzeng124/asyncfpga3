#!/usr/bin/env python3
"""base_vs_P.py REQ... -- audit T261: for every farm task of the named requests (origin/claude/cluster results), the
search's base period (search.py's model of the shipped loop route's event graph: per iteration, folded if stride > 1)
against that route's measured P (auto/it_X.txt, the same route), and the fold line if any.  A base below P = the graph
misses the binding constraint (optimistic); above = pessimistic.  Reads git objects only."""
import re, subprocess, sys
REF = "origin/claude/cluster"
def show(p):
    r = subprocess.run(["git", "show", "%s:%s" % (REF, p)], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None
print("req\ttask\tform\tkernel\tseed\troute\tP_meas\tbase\tbase/P\tfold")
for rq in sys.argv[1:]:
    ls = subprocess.run(["git", "ls-tree", "--name-only", REF, "results/%s/" % rq], capture_output=True, text=True).stdout.split()
    for t in sorted(int(x.rsplit("/", 1)[1]) for x in ls if x.rsplit("/", 1)[1].isdigit()):
        for form in ("", "u4/"):
            log = show("results/%s/%d/%sauto/log.txt" % (rq, t, form))
            s = show("results/%s/%d/%sauto/search.txt" % (rq, t, form))
            if not log or not s: continue
            m = re.search(r"^search on (\S+)_(\d+): base (\d+) ps", log, re.M)
            if not m: continue
            route, X, base = m.group(1), m.group(2), int(m.group(3))
            it = show("results/%s/%d/%sauto/it_%s.txt" % (rq, t, form, X)) or ""
            p = re.search(r"P=(\d+)", it)
            f = re.search(r"^search: fold: (.*)$", log, re.M)
            km = re.match(r"(su|u4)_(.*)_(\d+)$", route)
            P = int(p.group(1)) if p else None
            print("\t".join(str(x) for x in (rq, t, form.strip("/") or "x2", km.group(2) if km else "?", km.group(3) if km else "?",
                  route + "_" + X, P, base, "%.4f" % (base / P) if P else "NA", f.group(1)[:60] if f else "-")))
