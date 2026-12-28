#!/usr/bin/env python3
"""divack3_judge.py [REQ] [--local ROOT] -- judge the divack v3 A/B (research/data/divack3/README.md sections 5 and 6).

Task N = line N of research/data/divack3/tasks.txt ("kernel seed set arm", arms dv3 and base; default REQ
divack3_ab,divack3_abp: a task is read from the first request that has it).
Sources: origin/claude/cluster:results/REQ/N/... (fetch first), or --local ROOT holding tN/ (or N/) per task.
Per (kernel, seed): dv3 against base of the same kernel, seed and checkout (base = flow v32 with divack3's landed tool fixes).
THE FIGURE (owner 2026-12-22 22:34, PROGRAM 4.1): the KERNEL WINDOW at ship, kwin= (ps), ratio dv3 / base.  A pair where
either side has no usable kwin is NA (never 0, never the bench figure in its place); lat_call_sum_ns is a labelled column
("bench ratio (label only)") and decides nothing.  Per kernel: geomean of the kwin ratios over the seeds with both windows
(n shown; test_divui on its 8 seeds 5-12).  Decision (README section 5, restated in section 6 for dv3 / base on the kernel
window): (1) no (kernel, seed) loses PASS, EQUIVALENT or a clean rule against base; (2) no kernel's geomean above 1.03 -- a
kernel with fewer than 4 kwin pairs (test_divui: 8 if 57-64 were filed, else 4) is UNDECIDED, not passed; (3) AMENDED
2026-12-23 before any result (README section 6c: under signoff's gates a memory kernel such as if_loop_3 is never rule clean,
G I-capture is unfixable): the if_loop_3 s3 replay, task 65 (dv3) against task 66 (base, added for this), has no gate row
(fix "unfixable") the base lacks, and the same NOT-CLEAN rows as the base: equal sets of (rule, key) in the shipped route's
neg_<it>.txt (auto/su), margins and corners aside.  The replay pair is shown and checked by (1) and (3); it is not in (2)'s
geomean (seeds 5-8 / 5-12 as committed).  Also per dv3 task built_from.txt's shipped LUT6_2 uholds (must be > 0) and per
base task 0.  Reads only; writes nothing."""
import math, os, re, subprocess, sys
from collections import defaultdict
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../tools/kwin"))
from kwfield import kwin_ns, lat_ns, fmt   # noqa: E402
args = sys.argv[1:]
LOCAL = args[args.index("--local") + 1] if "--local" in args else None
REQ = next((a for i, a in enumerate(args) if not a.startswith("--") and (i == 0 or args[i - 1] != "--local")), "divack3_ab,divack3_abp")
D = "research/data/divack3"


def read(task, rel):
    if LOCAL:
        for d in (f"{LOCAL}/t{task}", f"{LOCAL}/{task}"):
            if os.path.exists(f"{d}/{rel}"):
                return open(f"{d}/{rel}").read()
        return None
    for rq in REQ.split(","):   # the same task numbering in both requests: the first that has the task
        r = subprocess.run(["git", "show", f"origin/claude/cluster:results/{rq}/{task}/{rel}"], capture_output=True, text=True)
        if r.returncode == 0:
            return r.stdout
    return None


def fields(t):
    return dict(re.findall(r"(\w+)=(\S+)", t.splitlines()[0])) if t and t.strip() else {}


def uholds(task):
    t = read(task, "built_from.txt") or ""
    n = [int(x) for x in re.findall(r"LUT6_2 uholds: (\d+)", t)]
    return max(n) if n else None


def negrows(task, x):
    """(rule, key) of every row, and of the unfixable ones, in the shipped route's negative rows (auto/su/neg_<it>.txt)"""
    it = (x or {}).get("it")
    t = read(task, f"auto/su/neg_{it}.txt") if it not in (None, "-", "NA") else None
    if t is None:
        return None, None
    rows = [l.split("\t") for l in t.splitlines()[1:] if l.strip()]
    return ({(r[0], r[2]) for r in rows if len(r) > 2},
            {(r[0], r[2]) for r in rows if len(r) > 3 and r[3] == "unfixable"})


REPLAY = ("if_loop_3", "3")   # tasks 65 (dv3) / 66 (base): test (3), not in (2)'s geomean


def main():
    tasks = [l.split() for l in open(os.environ.get("DV3_TASKS", f"{D}/tasks.txt")).read().splitlines() if l.strip() and not l.startswith("#")]
    by = defaultdict(dict)
    for i, (k, s, st, arm) in enumerate(tasks, 1):
        by[(k, s)].setdefault(arm, []).append(i)
    print("kernel\tseed\ttasks dv3/base\tdv3: status draws bits rule form sdf\tbase: status draws bits rule form sdf\t"
          "kwin_ns dv3/base\tKWIN RATIO\tbench lat_call_sum_ns dv3/base\tbench ratio (label only)\tLUT6_2 uholds dv3/base")
    per, lost, missing, replay = defaultdict(list), [], [], []
    for (k, s), d in by.items():
        if "base" not in d or "dv3" not in d:
            for n in ("dv3", "base"):
                for i in d.get(n, []):
                    missing.append(f"{k} s{s} {n} task {i} (no partner in tasks.txt)")
            continue
        ia, ic = d["dv3"][0], d["base"][0]
        a, c = fields(read(ia, "result.txt")), fields(read(ic, "result.txt"))
        for n, x, i in (("dv3", a, ia), ("base", c, ic)):
            if not x:
                missing.append(f"{k} s{s} {n} task {i}")
        if not a or not c:
            continue
        ka, kc = kwin_ns(a), kwin_ns(c)
        r = ka / kc if ka is not None and kc else None
        la, lc = lat_ns(a), lat_ns(c)
        rb = la / lc if la is not None and lc else None
        if (k, s) == REPLAY:
            replay.append((k, s, ia, ic, a, c))
        else:
            per[k].append(r)
        for key, good in (("status", "PASS"), ("bits", "EQUIVALENT"), ("rule", "clean")):
            if c.get(key) == good and a.get(key) != good:
                lost.append(f"{k} s{s} {key}={a.get(key)} (dv3 task {ia}; base task {ic} {good})")
        q = lambda x: " ".join(x.get(f, "?") for f in ("status", "draws", "bits", "rule", "form", "sdf"))
        print(f"{k}\t{s}\t{ia}/{ic}\t{q(a)}\t{q(c)}\t{fmt(ka, 3)}/{fmt(kc, 3)}\t{'%.3f' % r if r else 'NA'}\t"
              f"{la or '-'}/{lc or '-'}\t{'%.3f' % rb if rb else '-'}\t{uholds(ia)}/{uholds(ic)}")
    print("\nkernel\tpairs\tkwin pairs\tgeomean dv3/base (kernel window at ship)\trange")
    worst, und = [], []
    for k, rs in per.items():
        ok = [r for r in rs if r]
        g = math.exp(sum(map(math.log, ok)) / len(ok)) if ok else None
        print(f"{k}\t{len(rs)}\t{len(ok)}\t{'%.3f' % g if g else 'NA'}\t{'%.3f-%.3f' % (min(ok), max(ok)) if ok else '-'}")
        if len(ok) < 4:
            und.append((k, len(ok)))
        if g and g > 1.03:
            worst.append((k, round(g, 3)))
    t3 = []
    if not replay:
        t3.append(f"{REPLAY[0]} s{REPLAY[1]} replay pair (tasks 65 / 66): missing")
    for k, s, ia, ic, a, c in replay:
        na, ua = negrows(ia, a)
        nc, uc = negrows(ic, c)
        print(f"\nreplay {k} s{s} (test 3): dv3 task {ia} status={a.get('status')} rule={a.get('rule')} it={a.get('it')}; "
              f"base task {ic} status={c.get('status')} rule={c.get('rule')} it={c.get('it')}")
        if na is None or nc is None:
            t3.append(f"{k} s{s}: shipped neg file missing (dv3 {na is not None}, base {nc is not None})")
            continue
        print(f"  NOT-CLEAN rows (rule, key): dv3 {len(na)}, base {len(nc)}; unfixable dv3 {len(ua)}, base {len(uc)}")
        for r in sorted(ua - uc):
            t3.append(f"{k} s{s}: dv3 adds gate row {r}")
        if na != nc:
            t3.append(f"{k} s{s}: rows differ: dv3 only {sorted(na - nc)[:6]}, base only {sorted(nc - na)[:6]}")
    print(f"\ndecision (on the kernel window): (1) lost against base: {lost or 'none'}; (2) kernels with kwin geomean > 1.03: "
          f"{worst or 'none'}; UNDECIDED for (2) (fewer than 4 kwin pairs): {und or 'none'}; (3) replay dv3 vs base rows (no added gate row, same NOT-CLEAN rows): "
          f"{t3 or 'none'}\nmissing results: {missing or 'none'}")


if __name__ == "__main__":
    main()
