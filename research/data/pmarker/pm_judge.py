#!/usr/bin/env python3
"""pm_judge.py REQ DIR -- the P-marker A/B's own check, beside research/tools/ab_pair_ctl.py REQ DIR (tests 1 and 2).
Reads origin/claude/cluster:results/REQ/N/{result.txt, auto/*/log.txt} (fetch first); writes nothing.
Per (kernel, seed): every comparison the arm's auto_size.sh logged ("... P markers: new P=a on ... vs base P=b on ...:
<how>: lower | not lower"); a comparison CHANGED when the arm's verdict differs from what the old test (a < b) gives
(possible only on a "NOT one loop" line). Test 3 (README "The A/B"): a pair with no changed comparison must be the same
task twice -- the same sdf= / x4_sdf= / form= and lat_call_sum_ns as its ctl; a difference there means the patch changed
something besides the comparison. Also listed: "marker unknown" and "pmark.py failed" lines (expected: none)."""
import re, subprocess, sys
from collections import defaultdict

REQ, D = sys.argv[1], sys.argv[2]


def show(p):
    r = subprocess.run(["git", "show", "origin/claude/cluster:" + p], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None


def ls(p):
    r = subprocess.run(["git", "ls-tree", "-r", "--name-only", "origin/claude/cluster", p], capture_output=True, text=True)
    return r.stdout.split()


def res(i):
    t = show(f"results/{REQ}/{i}/result.txt")
    return dict(re.findall(r"(\w+)=(\S+)", t.splitlines()[0])) if t and t.strip() else None


tasks = [l.split() for l in open(f"{D}/tasks.txt").read().splitlines() if l.strip() and not l.startswith("#")]
side = defaultdict(dict)
for i, (k, s, st, arm) in enumerate(tasks, 1):
    side[(k, s)]["ctl" if arm == "ctl" else "arm"] = i
bad3, unk = [], []
print("kernel\tseed\tarm\tctl\tcomparisons\tnot_one_loop\tchanged\tidentical(sdf,x4_sdf,form,lat,kwin,kwtail)\ttest3")
for (k, s), d in sorted(side.items()):
    ai, ci = d.get("arm"), d.get("ctl")
    a, c = res(ai), res(ci)
    n = nol = ch = 0
    for f in ls(f"results/{REQ}/{ai}/auto"):
        if not f.endswith("/log.txt"):
            continue
        for l in (show(f) or "").splitlines():
            if "pmark.py failed" in l:
                unk.append(f"{k} s{s}: {l[:160]}")
            m = re.search(r"P markers: new P=(\d+) on .* vs base P=(\d+) on .*: (lower|not lower)$", l)
            if not m:
                continue
            n += 1
            if "marker unknown" in l:
                unk.append(f"{k} s{s}: {l[:160]}")
            old = "lower" if int(m.group(1)) < int(m.group(2)) else "not lower"
            if "NOT one loop" in l:
                nol += 1
                ch += m.group(3) != old
    same = None
    if a and c:
        keys = ("sdf", "x4_sdf", "form", "lat_call_sum_ns", "kwin", "kwtail")   # kwin / kwtail: research/data/kwin (absent = equal)
        same = all(a.get(x) == c.get(x) for x in keys)
    t3 = "-" if same is None else ("n/a (changed)" if ch else ("PASS" if same else "FAIL"))
    if t3 == "FAIL":
        bad3.append(f"{k} s{s} (arm task {ai}, ctl task {ci})")
    print(f"{k}\t{s}\t{ai}\t{ci}\t{n}\t{nol}\t{ch}\t{same}\t{t3}")
print(f"\n# test 3 (no changed comparison -> the same task twice): {'PASS' if not bad3 else 'FAIL: ' + '; '.join(bad3)}")
print(f"# marker unknown / tool failures: {'none' if not unk else '; '.join(unk)}")
