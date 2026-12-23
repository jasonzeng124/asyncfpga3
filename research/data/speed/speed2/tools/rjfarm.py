#!/usr/bin/env python3
"""rjfarm.py REPO REF REQ...: per rj_ship request on REF (origin/claude/cluster), core-h by the route source rj_task.sh
used (result.txt tries=: the last try is the one that gave the verdict) and status.  cores x status seconds."""
import re, subprocess, sys, collections
repo, ref, reqs = sys.argv[1], sys.argv[2], sys.argv[3:]
def show(p):
    r = subprocess.run(["git", "-C", repo, "show", f"{ref}:{p}"], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None
for req in reqs:
    st = show(f"results/{req}/status.txt")
    cores = int(re.search(r"(\d+) cores", st).group(1))
    secs = {}
    for ln in st.splitlines():
        m = re.match(r"(\d+) (\S+) \S+ (\S+) (\S+)$", ln)
        if m and m.group(4) != "-": secs[int(m.group(1))] = (m.group(2), int(m.group(4)))
    agg = collections.defaultdict(lambda: [0, 0.0, []])
    for t, (state, s) in sorted(secs.items()):
        res = show(f"results/{req}/{t}/result.txt") or ""
        tries = re.search(r"tries=(\S*)", res); status = re.match(r"status=(\S+)", res)
        tr = tries.group(1) if tries else "none"
        k = f"{tr} -> {status.group(1) if status else 'none'}"
        a = agg[k]; a[0] += 1; a[1] += cores * s / 3600; a[2].append(s)
    tot = sum(a[1] for a in agg.values())
    print(f"== {req}: {len(secs)} finished tasks, {tot:.1f} core-h ({cores} cores x status seconds)")
    for k, (n, ch, ss) in sorted(agg.items(), key=lambda x: -x[1][1]):
        ss.sort()
        print(f"  {n:4d} tasks {ch:6.1f} core-h  s min/median/max {ss[0]}/{ss[len(ss)//2]}/{ss[-1]}  {k}")
