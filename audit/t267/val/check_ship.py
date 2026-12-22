#!/usr/bin/env python3
"""check_ship.py CLUSTER_RESULTS VALIDATION_DIR -- audit T267: from the val_build_* farm rows alone, which form ships per
(kernel, seed) under the rule stated in research/data/validation/README.md "Our edge" / edge_tasks.txt header
(x2 ships unless x2 PASSes with rw=none and another form PASSes with a smaller lat_call_sum_ns, rule-clean where x2 is);
compare with edge_tasks.txt. Also lists every build row (status, restarts)."""
import os, re, sys
RES, VAL = sys.argv[1], sys.argv[2]
T = [l.split() for l in open(os.path.join(VAL, "tasks_build.txt")) if l.strip() and not l.startswith("#")]
E = [l.split() for l in open(os.path.join(VAL, "edge_tasks.txt")) if l.strip() and not l.startswith("#")]
reqs = sorted(d for d in os.listdir(RES) if d.startswith("val_build_"))
rows = {}
print("task\treq\tkernel\tseed\tform\tstatus\tlat_call_sum_ns\trule\trw\tstarts\ttask.txt")
for n, (k, s, f) in enumerate(T, 1):
    got = []
    for q in reqs:
        p = os.path.join(RES, q, str(n), "result.txt")
        if os.path.exists(p):
            L = [l for l in open(p) if "status=" in l]
            if L:
                got.append((q, L[-1].strip()))
    if not got:
        print("%d\t-\t%s\t%s\t%s\tNO-ROW" % (n, k, s, f)); continue
    if len(got) > 1:
        print("# task %d has rows in several requests: %s" % (n, [g[0] for g in got]))
    q, ln = got[-1]
    d = dict(re.findall(r"(\w+)=(\S+)", ln))
    toks = ln.split()
    if toks[0] != k or toks[1] != s:
        print("# MISMATCH task %d: %s vs %s %s" % (n, toks[:2], k, s))
    lg = os.path.join(RES, q, str(n), "log.txt")
    st_ = sum(1 for l in open(lg) if re.match(r"^== \S+ job ", l)) if os.path.exists(lg) else 0
    tt = open(os.path.join(RES, q, str(n), "task.txt")).read().strip().replace("\n", " ") if os.path.exists(os.path.join(RES, q, str(n), "task.txt")) else ""
    if ("form %s" % f) not in tt:
        print("# FORM MISMATCH task %d: %s" % (n, tt))
    rows[(k, s, f)] = d
    print("%d\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%d\t%s" % (n, q, k, s, f, d.get("status"), d.get("lat_call_sum_ns", "-"), d.get("rule", "-"),
                                                     d.get("rw", "-"), st_, tt[:110]))
print()
ship = {}
for (k, s) in sorted({(k, s) for (k, s, f) in rows}):
    x2 = rows.get((k, s, "x2"))
    choice = "x2" if x2 and x2.get("status") == "PASS" else None
    if x2 and x2.get("status") == "PASS" and x2.get("rw", "").startswith("none"):
        best = float(x2["lat_call_sum_ns"])
        for f in ("u4", "p8"):
            r = rows.get((k, s, f))
            if r and r.get("status") == "PASS" and float(r["lat_call_sum_ns"]) < best and (x2.get("rule") != "clean" or r.get("rule") == "clean"):
                choice, best = f, float(r["lat_call_sum_ns"])
    ship[(k, s)] = choice
el = {(k, s): f for (f, k, s) in E}
print("kernel\tseed\tship_by_rule\tedge_tasks.txt\tagree")
bad = 0
for ks in sorted(set(ship) | set(el)):
    a, b = ship.get(ks), el.get(ks)
    ok = a == b
    bad += not ok
    print("%s\t%s\t%s\t%s\t%s" % (ks[0], ks[1], a, b, "ok" if ok else "DIFF"))
print("disagreements:", bad)
