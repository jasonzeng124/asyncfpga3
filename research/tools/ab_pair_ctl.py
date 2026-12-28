#!/usr/bin/env python3
"""ab_pair_ctl.py REQ DIR -- the arm / same-checkout ctl ratio of an A/B whose tasks.txt (DIR/tasks.txt: kernel seed set arm)
holds both arms of each (kernel, seed). Reads origin/claude/cluster:results/REQ/N/result.txt (fetch first); writes nothing.
Per (kernel, seed): arm and ctl per-call time, status / bits / rule of each, ratio arm / ctl.
Since 2026-12-22 (owner 22:34 UTC, research/data/kwin/README.md) the ratio is on the KERNEL WINDOW (the kwin= token, ps; ns
here), with the bench-inclusive lat_call_sum_ns beside it as a labelled column; a pair where either side has no usable
window is ratioed on the bench figure on BOTH sides and marked "bench" (never a window against a bench figure). Per kernel: geomean over the
seeds with both sides back, and the two decision tests of the A/B READMEs (1: no PASS / EQUIVALENT / clean lost against
the ctl; 2: no kernel's geomean above 1.03). A task with no result.txt is listed as missing (failed or running).
--kwin-only [--min-pairs N] (opt-in, 2026-12-23; without it nothing changes): the ratio is the kernel window or NA -- a pair
where either side has no usable window is NA (never the bench figure in its place, never 0) and stays out of the geomean;
a kernel with fewer than N kwin pairs (default 4) is listed as UNDECIDED for test 2, not passed. The bench ratio stays a
labelled column."""
import math, os, re, subprocess, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "kwin"))
from kwfield import pair, kwin_ns, fmt   # noqa: E402
from collections import defaultdict

REQ, D = sys.argv[1], sys.argv[2]
KWONLY = "--kwin-only" in sys.argv
MINP = int(sys.argv[sys.argv.index("--min-pairs") + 1]) if "--min-pairs" in sys.argv else 4


def res(i):
    r = subprocess.run(["git", "show", f"origin/claude/cluster:results/{REQ}/{i}/result.txt"], capture_output=True, text=True)
    if r.returncode or not r.stdout.strip():
        return None
    return dict(re.findall(r"(\w+)=(\S+)", r.stdout.splitlines()[0]))


tasks = [l.split() for l in open(f"{D}/tasks.txt").read().splitlines() if l.strip() and not l.startswith("#")]
side = defaultdict(dict)
for i, (k, s, st, arm) in enumerate(tasks, 1):
    side[(k, s)]["ctl" if arm == "ctl" else "arm"] = (i, res(i))
per, lost, missing = defaultdict(list), [], []
print("kernel\tseed\tarm_task\tarm_kwin_ns\tarm_lat_with_bench_ns\tarm_status/bits/rule\tctl_task\tctl_kwin_ns\t"
      "ctl_lat_with_bench_ns\tctl_status/bits/rule\tratio\tmeasure\tratio_with_bench")
for (k, s), d in sorted(side.items()):
    (ai, a), (ci, c) = d.get("arm", (None, None)), d.get("ctl", (None, None))
    for n, x in (("arm", (ai, a)), ("ctl", (ci, c))):
        if x[0] is not None and x[1] is None:
            missing.append(f"{k} s{s} {n} task {x[0]}")
    ratio, meas, rb = "", "", ""
    p = pair(a, c) if a and c else None
    if p and KWONLY and p[2] != "kwin":
        p = None
        ratio, meas = "NA", "NA(no kernel window on both sides)"
    if p:
        r = p[0] / p[1]
        per[k].append((r, p[2]))
        ratio, meas = f"{r:.3f}", p[2]
    if a and c and a.get("lat_call_sum_ns", "NA") != "NA" and c.get("lat_call_sum_ns", "NA") != "NA":
        rb = f"{float(a['lat_call_sum_ns']) / float(c['lat_call_sum_ns']):.3f}"
    if a and c:
        for key, good in (("status", "PASS"), ("bits", "EQUIVALENT"), ("rule", "clean")):
            if c.get(key) == good and a.get(key) != good:
                lost.append(f"{k} s{s} {key}={a.get(key)} (arm task {ai}; ctl task {ci} {good})")
    f = lambda x: "/".join(x.get(q, "?") for q in ("status", "bits", "rule")) if x else "-"
    print(f"{k}\t{s}\t{ai}\t{fmt(kwin_ns(a), 3)}\t{a.get('lat_call_sum_ns', '?') if a else '-'}\t{f(a)}\t{ci}\t"
          f"{fmt(kwin_ns(c), 3)}\t{c.get('lat_call_sum_ns', '?') if c else '-'}\t{f(c)}\t{ratio}\t{meas}\t{rb}")
print("\n# per kernel: geomean arm / ctl over the seeds with both sides back (test 2: none above 1.03)"
      + (f"; --kwin-only: kernel windows only, UNDECIDED below {MINP} kwin pairs" if KWONLY else ""))
und = []
if KWONLY:
    for (k, s), d in sorted(side.items()):
        if k not in per:
            per.setdefault(k, [])
for k, rm in sorted(per.items()):
    if KWONLY and len(rm) < MINP:
        und.append(f"{k} ({len(rm)} kwin pairs)")
    if not rm:
        print(f"{k}\t0 seeds\tgeomean NA")
        continue
    rs = [r for r, _ in rm]; ms = sorted(set(m for _, m in rm))
    g = math.exp(sum(map(math.log, rs)) / len(rs))
    print(f"{k}\t{len(rs)} seeds\tgeomean {g:.3f}\trange {min(rs):.3f}-{max(rs):.3f}\tmeasure {'/'.join(ms)}"
          f"{' (MIXED: some seeds have no kernel window)' if len(ms) > 1 else ''}{chr(9) + 'ABOVE 1.03' if g > 1.03 else ''}")
print(f"\n# test 1 (nothing lost against the ctl): {'none lost' if not lost else '; '.join(lost)}")
print(f"# missing results: {', '.join(missing) if missing else 'none'}")
if KWONLY:
    print(f"# test 2 UNDECIDED (fewer than {MINP} kwin pairs; not passed): {'; '.join(und) if und else 'none'}")
