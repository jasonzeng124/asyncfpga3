#!/usr/bin/env python3
"""fof_judge.py [REQ[,REQ...]] [--local ROOT] [--ref] -- judge the fork-output fast-fall A/B (research/data/fofall/README.md "The A/B").

Task N = line N of research/data/fofall/tasks.txt (the same numbering in every part's request: a task is read from
the first REQ of the list that has it, default fofall_a1,fofall_a2,fofall_b1,fofall_b2); a fof task's control is the ctl task on the next line (same kernel,
seed, checkout).  Sources: the farm's results (git show origin/claude/cluster:results/REQ/N/..., fetch first), or with
--local ROOT a directory holding tN/ (or N/) per task (the local pilots).  Per pair: status / draws / bits / rule of
both, the shipped form, lat_call_sum_ns and its ratio fof / ctl, P ratio, and the RUNAWAY screen: the longest
link / mux line in each route's sizes_final.vh (auto/{su,u4,p8}/ of the shipped form) -- a fof route is RUNAWAY when its
longest line is > 50 elements and > 3x its ctl's, or its P is > 1.5x its ctl's (tripfuse arm B's collatz64 s2:
rlink 402 elements, P 4.6x, and PASS / EQUIVALENT / rule clean).  Then per kernel the geomean ratio over the pairs back
and the decision rule's three tests.  --ref: also each fof route against v30's build figure (as research/data/ffmem/
ab_judge.py pins it), a secondary reference.  Reads only; writes nothing.
Since 2026-12-22 (owner 22:34 UTC, research/data/kwin/README.md): the ratio is on the KERNEL WINDOW (the kwin= token) when
both tasks carry one, else on lat_call_sum_ns on both sides (column "measure"); the bench-inclusive pair stays beside it."""
import math, os, re, subprocess, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../tools/kwin"))
from kwfield import pair, kwin_ns, fmt   # noqa: E402
from collections import defaultdict
args = sys.argv[1:]
REQ = next((a for a in args if not a.startswith("--") and (args.index(a) == 0 or args[args.index(a) - 1] != "--local")), "fofall_a1,fofall_a2,fofall_b1,fofall_b2")
LOCAL = args[args.index("--local") + 1] if "--local" in args else None
REF = "--ref" in args
D = "research/data/fofall"


def read(task, rel):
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


def fields(line):
    return dict(re.findall(r"(\w+)=(\S+)", line or ""))


SZ = re.compile(r"`define BD_SZ_BRIDGE_I_UDUT_(\S+)\s+(\d+)")


def maxline(task, form):
    sub = {"x2": "su", "x4": "u4", "p8": "p8"}.get(form, "su")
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


def main():
    tasks = [l.split() for l in open(os.environ.get("FOF_TASKS", f"{D}/tasks.txt")).read().splitlines() if l.strip() and not l.startswith("#")]
    print("task\tkernel\tseed\tset\tfof: status draws bits rule form sdf\tctl: status draws bits rule form sdf\t"
          "kwin_ns fof/ctl\tlat_with_bench fof/ctl\tratio\tmeasure\tP ratio\tmaxline fof (ctl)\tscreen")
    per, lost, run = defaultdict(list), [], []
    for i, (k, s, st, arm) in enumerate(tasks, 1):
        if arm != "fof" or i >= len(tasks) or tasks[i][:3] != [k, s, st] or tasks[i][3] != "ctl":
            continue
        ra, rc = read(i, "result.txt"), read(i + 1, "result.txt")
        if ra is None or rc is None:
            continue
        a, c = fields(ra.splitlines()[0] if ra.strip() else ""), fields(rc.splitlines()[0] if rc.strip() else "")
        la, lc = num(a.get("lat_call_sum_ns")), num(c.get("lat_call_sum_ns"))
        pa, pc = num(a.get("P")), num(c.get("P"))
        ma, mia = maxline(i, a.get("form", "x2"))
        mc, mic = maxline(i + 1, c.get("form", "x2"))
        pp = pair(a, c)
        ratio, meas = (pp[0] / pp[1], pp[2]) if pp else (None, "-")
        pr = pa / pc if pa and pc else None
        scr = "ok"
        if (ma and mc and ma > 50 and ma > 3 * mc) or (pr and pr > 1.5):
            scr = "RUNAWAY"; run.append((k, s))
        bad = [f for f in ("status", "bits", "rule") if c.get(f) in ("PASS", "EQUIVALENT", "clean") and a.get(f) != c.get(f)]
        if bad:
            lost.append((k, s, bad))
        if ratio:
            per[k].append((ratio, meas))
        q = lambda d: " ".join(d.get(f, "?") for f in ("status", "draws", "bits", "rule", "form", "sdf"))
        print(f"{i}\t{k}\t{s}\t{st}\t{q(a)}\t{q(c)}\t{fmt(kwin_ns(a), 3)}/{fmt(kwin_ns(c), 3)}\t{la or '-'}/{lc or '-'}\t"
              f"{ratio and f'{ratio:.3f}' or '-'}\t{meas}\t"
              f"{pr and f'{pr:.3f}' or '-'}\t{ma}({mia}) ({mc})\t{scr}{' LOST ' + ','.join(bad) if bad else ''}")
    print("\nkernel\tpairs\tgeomean fof/ctl\tmeasure")
    worst = []
    for k, rm in per.items():
        rs = [r for r, _ in rm]; ms = sorted(set(m for _, m in rm))
        g = math.exp(sum(map(math.log, rs)) / len(rs))
        print(f"{k}\t{len(rs)}\t{g:.3f}\t{'/'.join(ms)}{' MIXED' if len(ms) > 1 else ''}")
        if len(rs) == 4 and g > 1.03:
            worst.append((k, g))
    print(f"\ndecision: (1) PASS / EQUIVALENT / clean lost against ctl: {lost or 'none'}; (2) kernels with 4 pairs and "
          f"geomean > 1.03: {worst or 'none'}; (3) RUNAWAY routes: {run or 'none'}")
    if REF:
        sys.path.insert(0, "research/data/ffmem")
        import ab_judge as AJ
        sp = AJ.specs()
        print("\nreference: fof against v30's build figure (ab_judge.py's pin)")
        for i, (k, s, st, arm) in enumerate(tasks, 1):
            if arm != "fof":
                continue
            ra = read(i, "result.txt")
            if not ra:
                continue
            a = fields(ra.splitlines()[0])
            spec = sp.get((st, k, s))
            c, cref = AJ.control(spec, k, s) if spec else (None, "no shipped spec")
            if c:
                r = num(a.get("lat_call_sum_ns")) / num(c.get("lat_call_sum_ns")) if num(a.get("lat_call_sum_ns")) and num(c.get("lat_call_sum_ns")) else None
                print(f"{i}\t{k}\t{s}\tfof {a.get('lat_call_sum_ns')} {a.get('form')}\tv30 {c.get('lat_call_sum_ns')} {c.get('form', '?')} ({cref})\t{r and f'{r:.3f}' or '-'}")
            else:
                print(f"{i}\t{k}\t{s}\tfof {a.get('lat_call_sum_ns')}\tv30: {cref}")


if __name__ == "__main__":
    main()
