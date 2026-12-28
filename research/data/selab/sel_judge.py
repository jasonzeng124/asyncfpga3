#!/usr/bin/env python3
"""sel_judge.py [REQ[,REQ...]] [--local ROOT] -- judge the loop-header select A/B, flow v33 (research/data/selab/README.md;
PREDICTION and decision rule: research/data/selab/PREDICTION.txt, written before any routed result).

Task N = line N of research/data/selab/tasks.txt ("kernel seed form arm expect"); every sel task's control is the ctl task
on the next line.  Sources: the farm's results (git show origin/claude/cluster:results/REQ/N/..., fetch first; default
selab_ab,selab_ab8), or with --local ROOT a directory holding tN/ (or N/) per task (local runs).  SEL_TASKS / SEL_CENSUS:
other tasks / census files (the negative controls).

THE FIGURE (owner 2026-12-22 22:34, PROGRAM 4.1): kwin= (ps) of each task's route as shipped, ratio sel / ctl.  A pair where
either side has no usable kwin is NA (never 0, never the bench figure in its place); lat_call_sum_ns is a labelled column only.
Per pair: status / draws / bits / rule of both, both ratios, P ratio, the RUNAWAY screen (fofall's: the longest link / mux
line in auto/sizes_final.vh > 50 elements and > 3x its ctl's, or P > 1.5x its ctl's), and BUILT: the arm's routed netlists
must hold the census's count of init links (research/data/selab/census_raw.tsv, column converted, for the task's form
fixture) and the ctl's none (built_from.txt "init links N"), and task.txt's emission must equal the census's.
Decision (PREDICTION.txt): (1) no (kernel, seed) loses PASS / EQUIVALENT / clean against its ctl; (2) no kernel's kwin geomean
above 1.03, a kernel with fewer than 4 kwin pairs UNDECIDED (not passed); (3) every pair BUILT ok (a pair that is not is
VOID: rerun, never read).  Geomeans are per (kernel, form): the start-test lines (twoloops x4) never mix with twoloops x8.
Reads only; writes nothing."""
import math, os, re, subprocess, sys
from collections import defaultdict
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "../../tools/kwin"))
from kwfield import kwin_ns, lat_ns, fmt   # noqa: E402
args = sys.argv[1:]
LOCAL = args[args.index("--local") + 1] if "--local" in args else None
pos = [a for i, a in enumerate(args) if not a.startswith("--") and (i == 0 or args[i - 1] != "--local")]
REQ = pos[0] if pos else "selab_ab,selab_ab8"
TAG = {"x2": "frontend", "x4": "frontend_u4", "x8": "frontend_u8", "p8": "frontend_p8"}


def read(task, rel):
    if LOCAL:
        for d in (f"{LOCAL}/t{task}", f"{LOCAL}/{task}"):
            if os.path.exists(f"{d}/{rel}"):
                return open(f"{d}/{rel}").read()
        return None
    for rq in REQ.split(","):
        r = subprocess.run(["git", "show", f"origin/claude/cluster:results/{rq}/{task}/{rel}"], capture_output=True, text=True)
        if r.returncode == 0:
            return r.stdout
    return None


def fields(text):
    line = text.splitlines()[0] if text and text.strip() else ""
    return dict(re.findall(r"(\w+)=(\S+)", line))


def num(x):
    try:
        return float(x)
    except (TypeError, ValueError):
        return None


def ratio(a, c):
    return a / c if a is not None and c is not None and c > 0 else None


SZ = re.compile(r"`define BD_SZ_BRIDGE_I_UDUT_(\S+)\s+(\d+)")


def maxline(task):
    t = read(task, "auto/sizes_final.vh")
    sz = {a: int(b) for a, b in SZ.findall(t or "") if not a.endswith(("_UACK", "_SDELAY")) and ("LINK" in a or "MUX" in a)}
    return (max(sz.values()), max(sz, key=sz.get)) if sz else (None, "-")


def built(task, arm, want_links, want_md5):
    """'ok' or why not: the emission in task.txt and every routed netlist's init links (built_from.txt)."""
    tt, bf = read(task, "task.txt") or "", read(task, "built_from.txt") or ""
    m = re.search(r"emits (\S+) \(census (\S+)\)", tt)
    if not m:
        return "no emission line in task.txt"
    if m.group(1) != want_md5 or m.group(2) != want_md5:
        return f"emitted {m.group(1)}, census {want_md5}"
    links = [int(x) for x in re.findall(r" init links (\d+) muxes", bf)]
    if not links:
        return "no routed netlist in built_from.txt"
    want = want_links if arm == "sel" else 0
    bad = [n for n in links if n != want]
    return "ok" if not bad else f"init links {bad} in routed netlists, census {want}"


def main():
    tasks = [l.split() for l in open(os.environ.get("SEL_TASKS", f"{HERE}/tasks.txt")).read().splitlines()
             if l.strip() and not l.startswith("#")]
    census = {}
    for l in open(os.environ.get("SEL_CENSUS", f"{HERE}/census_raw.tsv")):
        f = l.rstrip("\n").split("\t")
        if len(f) > 4 and f[1] == "yes":
            census[f[0]] = int(f[4])
    print("kernel\tseed\tform\ttasks sel/ctl\tsel: status draws bits rule sdf\tctl: status draws bits rule sdf\tkwin_ns sel/ctl\t"
          "KWIN RATIO\tbench lat_call_sum_ns sel/ctl\tbench ratio (label only)\tP ratio\tmaxline sel (ctl)\tscreen\tbuilt")
    per, lost, run, void = defaultdict(list), [], [], []
    for i, t in enumerate(tasks, 1):
        if len(t) < 5 or t[3] != "sel":
            continue
        k, s, form, _arm, md5 = t[:5]
        j = i + 1
        if j > len(tasks) or tasks[j - 1][:3] != t[:3] or tasks[j - 1][3] != "ctl":
            print(f"{k}\t{s}\t{form}\t{i}/-\ttasks.txt: line {j} is not this task's ctl"); void.append((k, s)); continue
        ra, rc = read(i, "result.txt"), read(j, "result.txt")
        if ra is None or rc is None:
            print(f"{k}\t{s}\t{form}\t{i}/{j}\tnot finished ({'sel' if ra is None else ''} {'ctl' if rc is None else ''})")
            per[f"{k} {form}"].append(None); continue
        a, c = fields(ra), fields(rc)
        links = census.get(f"{TAG[form]}_{k}")
        ba = built(i, "sel", links, md5) if links is not None else f"no census row {TAG[form]}_{k}"
        bc = built(j, "ctl", links, tasks[j - 1][4]) if links is not None else "-"
        bnote = "ok" if ba == bc == "ok" else f"VOID (sel: {ba}; ctl: {bc})"
        if bnote != "ok":
            void.append((k, s))
        ka, kc = kwin_ns(a), kwin_ns(c)
        r = ratio(ka, kc) if bnote == "ok" else None
        la, lc = lat_ns(a), lat_ns(c)
        rb = ratio(la, lc)
        pr = ratio(num(a.get("P")), num(c.get("P")))
        ma, mia = maxline(i)
        mc, _ = maxline(j)
        scr = "ok"
        if (ma and mc and ma > 50 and ma > 3 * mc) or (pr and pr > 1.5):
            scr = "RUNAWAY"; run.append((k, s))
        bad = [f for f in ("status", "bits", "rule") if c.get(f) in ("PASS", "EQUIVALENT", "clean") and a.get(f) != c.get(f)]
        if bad and bnote == "ok":
            lost.append((k, s, bad))
        per[f"{k} {form}"].append(r)
        q = lambda d: " ".join(d.get(f, "?") for f in ("status", "draws", "bits", "rule", "sdf"))
        print(f"{k}\t{s}\t{form}\t{i}/{j}\t{q(a)}\t{q(c)}\t{fmt(ka, 3)}/{fmt(kc, 3)}\t{'%.3f' % r if r else 'NA'}\t"
              f"{la or '-'}/{lc or '-'}\t{'%.3f' % rb if rb else '-'}\t{'%.3f' % pr if pr else '-'}\t{ma}({mia}) ({mc})\t"
              f"{scr}{' LOST ' + ','.join(bad) if bad else ''}\t{bnote}")
    print("\nkernel form\tpairs\tkwin pairs\tgeomean sel/ctl (kernel window at ship)\trange")
    worst, undecided = [], []
    for k, rs in per.items():
        ok = [r for r in rs if r]
        g = math.exp(sum(map(math.log, ok)) / len(ok)) if ok else None
        print(f"{k}\t{len(rs)}\t{len(ok)}\t{'%.3f' % g if g else 'NA'}\t{'%.3f-%.3f' % (min(ok), max(ok)) if ok else '-'}")
        if len(ok) < 4:
            undecided.append((k, len(ok)))
        if g and g > 1.03:
            worst.append((k, round(g, 3), len(ok)))
    print(f"\ndecision (kwin at ship): (1) PASS / EQUIVALENT / clean lost against ctl: {lost or 'none'}; (2) kernels with kwin "
          f"geomean > 1.03: {worst or 'none'}; UNDECIDED for (2) (fewer than 4 kwin pairs): {undecided or 'none'}; "
          f"(3) VOID pairs (built not as the census says; rerun): {void or 'none'}; RUNAWAY screen: {run or 'none'}")
    ok = not lost and not worst and not undecided and not void
    print("VERDICT: " + ("DEFAULT (rule holds)" if ok else "NOT YET / NO (see the tests above)"))


if __name__ == "__main__":
    main()
