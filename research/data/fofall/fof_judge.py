#!/usr/bin/env python3
"""fof_judge.py [REQ[,REQ...]] [--local ROOT] [--ref] -- judge the fork-output fast-fall A/B (research/data/fofall/README.md
"The A/B" and "Re-cut for flow v32").

Task N = line N of research/data/fofall/tasks.txt ("kernel seed set arm [form]"; the same numbering in every part's request:
a task is read from the first REQ of the list that has it, default fofall_a1,fofall_a2,fofall_a8,fofall_a8l,fofall_b1,
fofall_b2).  Sources: the farm's results (git show origin/claude/cluster:results/REQ/N/..., fetch first), or with --local
ROOT a directory holding tN/ (or N/) per task (local runs).

The shipped line of each (kernel, seed, arm) is ASSEMBLED by suite_x4.sh's rule (flow v32: x2, then x4, x8, p8): the main
task (form main: x2 / x4 / p8 in one task, its per-form lines result_x2.txt, u4/result.txt, p8/result.txt) and the x8 task
(form u8, its result.txt).  Another form is tried only after a PASSING x2 route with rw=none*; it replaces the best so far
only if it PASSES, is rule-clean where that one is, and has a smaller lat_call_sum_ns (the flow's ship rule is on the bench
figure; that is the flow's, unchanged here).  x8 is FORM-MATCHED: when either arm's x8 line is missing (not run, TIMEOUT,
no result line), x8 is left out of BOTH arms of that (kernel, seed) and the row says so.

THE FIGURE (owner 2026-12-22 22:34, PROGRAM 4.1): the KERNEL WINDOW at ship, the kwin= token (ps), ratio fof / ctl.  A pair
where either side has no usable kwin (absent or kwin=NA(...)) is NA: never 0, never the bench figure in its place.  The
bench-inclusive lat_call_sum_ns ratio is printed beside it as a labelled column ("bench") and decides nothing.
Per pair: status / draws / bits / rule of both, the shipped form, both ratios, P ratio, and the RUNAWAY screen: the longest
link / mux line in the shipped route's sizes_final.vh (auto/{su,u4,u8,p8}/) -- a fof route is RUNAWAY when its longest line
is > 50 elements and > 3x its ctl's, or its P is > 1.5x its ctl's (tripfuse arm B's collatz64 s2: rlink 402 elements, P 4.6x,
and PASS / EQUIVALENT / rule clean).  Then per kernel the geomean kwin ratio over the pairs with both windows (n shown) and
the decision rule's three tests; a kernel with fewer than 4 kwin pairs is listed as UNDECIDED for test (2), not passed.
Also the x8 pairs form-matched (x8 fof / x8 ctl, kwin), whatever ships.  --ref: each fof route against v30's build figure
(as research/data/ffmem/ab_judge.py pins it), a secondary reference on the bench figure.  Reads only; writes nothing."""
import math, os, re, subprocess, sys
from collections import defaultdict
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../tools/kwin"))
from kwfield import kwin_ns, lat_ns, fmt   # noqa: E402
args = sys.argv[1:]
REQ = next((a for a in args if not a.startswith("--") and (args.index(a) == 0 or args[args.index(a) - 1] != "--local")),
           "fofall_a1,fofall_a2,fofall_a8,fofall_a8l,fofall_b1,fofall_b2")
LOCAL = args[args.index("--local") + 1] if "--local" in args else None
REF = "--ref" in args
D = "research/data/fofall"


def read(task, rel):
    if task is None:
        return None
    if LOCAL:
        for d in (f"{LOCAL}/t{task}", f"{LOCAL}/{task}"):
            p = f"{d}/{rel}"
            if os.path.exists(p):
                return open(p).read()
        return None
    for rq in REQ.split(","):
        r = subprocess.run(["git", "show", f"origin/claude/cluster:results/{rq}/{task}/{rel}"], capture_output=True, text=True)
        if r.returncode == 0:
            return r.stdout
    return None


def fields(text):
    line = text.splitlines()[0] if text and text.strip() else ""
    return dict(re.findall(r"(\w+)=(\S+)", line))


SZ = re.compile(r"`define BD_SZ_BRIDGE_I_UDUT_(\S+)\s+(\d+)")
SUB = {"x2": "su", "x4": "u4", "x8": "u8", "p8": "p8"}


def maxline(task, form):
    sub = SUB.get(form, "su")
    t = read(task, f"auto/{sub}/sizes_final.vh") or (read(task, "auto/sizes_final.vh") if sub == "su" else None)
    if not t:
        return None, "-"
    sz = {a: int(b) for a, b in SZ.findall(t) if not a.endswith(("_UACK", "_SDELAY")) and ("LINK" in a or "MUX" in a)}
    if not sz:
        return None, "-"
    k = max(sz, key=sz.get)
    return sz[k], k


def num(x):
    try:
        return float(x)
    except (TypeError, ValueError):
        return None


def x8_line(t8):
    """the x8 task's line, or None when it gave no result (not run, TIMEOUT, the body's 'left no result line', a check)"""
    if t8 is None:
        return None, "not in tasks.txt"
    r = read(t8, "result.txt")
    if r is None:
        return None, "no result (not run / TIMEOUT)"
    d = fields(r)
    if d.get("status", "").startswith("FLOW-FAILED") or "status" not in d:
        return None, "x8 " + (r.splitlines()[0][:80] if r.strip() else "empty")
    return d, "ok"


def assemble(tm, x8):
    """suite_x4.sh's rule over the per-form lines: (shipped dict with 'form', task the shipped form's files are in, note)"""
    rm = read(tm, "result.txt")
    if rm is None:
        return None, None, "main: no result"
    m = fields(rm)
    x2 = fields(read(tm, "result_x2.txt")) or (m if m.get("form", "x2") == "x2" else {})
    if not x2:
        return None, None, "main: no x2 line"
    if x2.get("status") != "PASS" or not x2.get("rw", "none").startswith("none"):
        return dict(x2, form="x2"), tm, "x2 ships (other forms not tried)"
    best, bt, bf = x2, tm, "x2"
    for nm, d, t in (("x4", fields(read(tm, "u4/result.txt")), tm), ("x8", x8, None), ("p8", fields(read(tm, "p8/result.txt")), tm)):
        if not d or d.get("status") != "PASS":
            continue
        if best.get("rule") == "clean" and d.get("rule") != "clean":
            continue
        lf, lb = num(d.get("lat_call_sum_ns")), num(best.get("lat_call_sum_ns"))
        if lf is not None and lb is not None and lf < lb:
            best, bt, bf = d, t, nm
    return dict(best, form=bf), bt, "assembled"


def ratio(a, c):
    return a / c if a is not None and c is not None and c > 0 else None


def main():
    tasks = [l.split() for l in open(os.environ.get("FOF_TASKS", f"{D}/tasks.txt")).read().splitlines() if l.strip() and not l.startswith("#")]
    idx = {}
    for i, t in enumerate(tasks, 1):
        k, s, st, arm = t[:4]; fm = t[4] if len(t) > 4 else "main"
        idx[(k, s, st, arm, fm)] = i
    print("kernel\tseed\tset\ttasks fof/ctl (x8)\tfof: status draws bits rule form sdf\tctl: status draws bits rule form sdf\t"
          "kwin_ns fof/ctl\tKWIN RATIO\tbench lat_call_sum_ns fof/ctl\tbench ratio (label only)\tP ratio\tmaxline fof (ctl)\tscreen\tx8")
    per, lost, run, x8p = defaultdict(list), [], [], []
    seen = set()
    for (k, s, st, arm, fm), i in sorted(idx.items(), key=lambda x: x[1]):
        if arm != "fof" or fm != "main" or (k, s, st) in seen:
            continue
        seen.add((k, s, st))
        tc = idx.get((k, s, st, "ctl", "main"))
        f8, c8 = idx.get((k, s, st, "fof", "u8")), idx.get((k, s, st, "ctl", "u8"))
        xa, na = x8_line(f8)
        xc, nc = x8_line(c8)
        if f8 is None and c8 is None:
            x8note = "-"
        elif xa is not None and xc is not None:
            x8note = "x8 in"
            ka, kc = kwin_ns(xa), kwin_ns(xc)
            x8p.append((k, s, xa.get("status"), xc.get("status"), ratio(ka, kc)))
        else:
            x8note = f"x8 LEFT OUT of both arms (fof: {na}; ctl: {nc})"
            xa = xc = None
        a, ta, _ = assemble(i, xa)
        c, tcc, _ = assemble(tc, xc)
        if a is None or c is None:
            continue
        ka, kc = kwin_ns(a), kwin_ns(c)
        r = ratio(ka, kc)
        la, lc = lat_ns(a), lat_ns(c)
        rb = ratio(la, lc)
        pa, pc = num(a.get("P")), num(c.get("P"))
        pr = ratio(pa, pc)
        ma, mia = maxline(ta if ta else f8, a.get("form", "x2"))
        mc, mic = maxline(tcc if tcc else c8, c.get("form", "x2"))
        scr = "ok"
        if (ma and mc and ma > 50 and ma > 3 * mc) or (pr and pr > 1.5):
            scr = "RUNAWAY"; run.append((k, s))
        bad = [f for f in ("status", "bits", "rule") if c.get(f) in ("PASS", "EQUIVALENT", "clean") and a.get(f) != c.get(f)]
        if bad:
            lost.append((k, s, bad))
        per[k].append(r)
        q = lambda d: " ".join(d.get(f, "?") for f in ("status", "draws", "bits", "rule", "form", "sdf"))
        print(f"{k}\t{s}\t{st}\t{i}/{tc} ({f8 or '-'}/{c8 or '-'})\t{q(a)}\t{q(c)}\t{fmt(ka, 3)}/{fmt(kc, 3)}\t"
              f"{'%.3f' % r if r else 'NA'}\t{la or '-'}/{lc or '-'}\t{'%.3f' % rb if rb else '-'}\t"
              f"{'%.3f' % pr if pr else '-'}\t{ma}({mia}) ({mc})\t{scr}{' LOST ' + ','.join(bad) if bad else ''}\t{x8note}")
    print("\nkernel\tpairs\tkwin pairs\tgeomean fof/ctl (kernel window at ship)")
    worst, undecided = [], []
    for k, rs in per.items():
        ok = [r for r in rs if r]
        g = math.exp(sum(map(math.log, ok)) / len(ok)) if ok else None
        print(f"{k}\t{len(rs)}\t{len(ok)}\t{'%.3f' % g if g else 'NA'}")
        if len(ok) < 4:
            undecided.append((k, len(ok)))
        if g and g > 1.03:
            worst.append((k, round(g, 3), len(ok)))
    if x8p:
        print("\nx8 form-matched (both arms' x8 lines; whatever ships): kernel seed status fof/ctl kwin ratio")
        for k, s, sa, sc, r in x8p:
            print(f"{k}\t{s}\t{sa}/{sc}\t{'%.3f' % r if r else 'NA'}")
    print(f"\ndecision (on the kernel window): (1) PASS / EQUIVALENT / clean lost against ctl: {lost or 'none'}; (2) kernels with "
          f"kwin geomean > 1.03: {worst or 'none'}; UNDECIDED for (2) (fewer than 4 kwin pairs): {undecided or 'none'}; "
          f"(3) RUNAWAY routes: {run or 'none'}")
    if REF:
        sys.path.insert(0, "research/data/ffmem")
        import ab_judge as AJ
        sp = AJ.specs()
        print("\nreference (bench figure): fof's main line against v30's build figure (ab_judge.py's pin)")
        for (k, s, st, arm, fm), i in sorted(idx.items(), key=lambda x: x[1]):
            if arm != "fof" or fm != "main":
                continue
            ra = read(i, "result.txt")
            if not ra:
                continue
            a = fields(ra)
            spec = sp.get((st, k, s))
            c, cref = AJ.control(spec, k, s) if spec else (None, "no shipped spec")
            if c:
                r = ratio(num(a.get("lat_call_sum_ns")), num(c.get("lat_call_sum_ns")))
                print(f"{i}\t{k}\t{s}\tfof {a.get('lat_call_sum_ns')} {a.get('form')}\tv30 {c.get('lat_call_sum_ns')} {c.get('form', '?')} ({cref})\t{r and f'{r:.3f}' or '-'}")
            else:
                print(f"{i}\t{k}\t{s}\tfof {a.get('lat_call_sum_ns')}\tv30: {cref}")


if __name__ == "__main__":
    main()
