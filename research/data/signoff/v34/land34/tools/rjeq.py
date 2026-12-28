#!/usr/bin/env python3
"""rjeq.py RJDIR ARM_A ARM_B TASK... -- are two re-judge arms of the same routes the same judgement? Per task: every
verdict / gating / negative / ceret / race file byte-identical; report_*.txt identical once the run-path, corner_audit
path and wall-time text are masked; result.txt tokens identical except rule_code / code_head / code_dirty / build_tree /
wall_s / tries timing. Prints one line per task and SAME / DIFFERENT."""
import os, re, sys
D, A, B = sys.argv[1:4]; tasks = sys.argv[4:]
SKIP_TOK = {"rule_code", "code_head", "code_dirty", "build_tree", "wall_s"}
def tok(p):
    l = open(p).read().strip().splitlines()[-1]
    return {k: v for k, v in re.findall(r"(?:^| )([a-z_0-9]+)=(\S*)", l) if k not in SKIP_TOK}
def mask(t):
    t = re.sub(r"/tmp/bot/tmp/l34r_[a-z0-9]+", "RUNS", t)
    t = re.sub(r"[0-9.]+ s wall.*", "", t)
    return t
allsame = True
for n in tasks:
    a, b = os.path.join(D, A, n), os.path.join(D, B, n)
    if not (os.path.exists(os.path.join(a, "result.txt")) and os.path.exists(os.path.join(b, "result.txt"))):
        print("task %s: missing result (%s %s)" % (n, os.path.exists(a), os.path.exists(b))); allsame = False; continue
    diffs = []
    ta, tb = tok(os.path.join(a, "result.txt")), tok(os.path.join(b, "result.txt"))
    for k in sorted(set(ta) | set(tb)):
        if ta.get(k) != tb.get(k): diffs.append("result %s: %s -> %s" % (k, ta.get(k), tb.get(k)))
    nf = 0
    for f in sorted(os.listdir(a)):
        if not re.match(r"(verdict_|gating|negative_|ceret|race|report_|sizes_judged|trims_applied)", f): continue
        q = os.path.join(b, f)
        if not os.path.exists(q): diffs.append("missing in %s: %s" % (B, f)); continue
        x, y = open(os.path.join(a, f)).read(), open(q).read()
        if f.startswith("report_"): x, y = mask(x), mask(y)
        nf += 1
        if x != y:
            dl = [l for l in set(x.splitlines()) ^ set(y.splitlines())]
            diffs.append("%s: %d line(s) differ, e.g. %s" % (f, len(dl), dl[:1]))
    allsame &= not diffs
    print("task %s %s (%s): %s files compared; %s" % (n, ta.get("kernel"), ta.get("status"), nf, "SAME" if not diffs else "DIFFERENT: " + " | ".join(d[:200] for d in diffs[:6])))
print("rjeq %s vs %s: %s" % (A, B, "SAME" if allsame else "DIFFERENT"))
sys.exit(0 if allsame else 1)
