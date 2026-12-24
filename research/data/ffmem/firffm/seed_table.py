#!/usr/bin/env python3
"""seed_table.py [REPO] -- edn_fir, ffm_ab2 arm vs flow v30, per seed and per form, from the farm results on
origin/claude/cluster (read with git show; nothing written): the shipped form / it / lat_call_sum_ns, each form's own
result, the u4 search's steps (search.txt) and its verdict (auto log). Arm = ffm_ab2 tasks 61-64; v30 = the val_build
tasks the validation specs name (u4: s1/72 s2/79 s3/86 s4m/93; x2: s1/10 s2/27 s3/44 s4m/61)."""
import re, subprocess, sys, math
R = sys.argv[1] if len(sys.argv) > 1 else "/tmp/bot/repo"
def show(p):
    r = subprocess.run(["git", "-C", R, "show", "origin/claude/cluster:results/" + p], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else ""
def kv(line):
    return dict(re.findall(r"(\w+)=(\S+)", line))
ARM = {1: "ffm_ab2/61", 2: "ffm_ab2/62", 3: "ffm_ab2/63", 4: "ffm_ab2/64"}
CU4 = {1: "val_build_s1/72", 2: "val_build_s2/79", 3: "val_build_s3/86", 4: "val_build_s4m/93"}
CX2 = {1: "val_build_s1/10", 2: "val_build_s2/27", 3: "val_build_s3/44", 4: "val_build_s4m/61"}
gx, gu, gs = [], [], []
for s in (1, 2, 3, 4):
    a = kv(show(ARM[s] + "/result.txt").splitlines()[0])
    ax2 = kv(show(ARM[s] + "/result_x2.txt").splitlines()[0]) if show(ARM[s] + "/result_x2.txt") else a
    au4 = kv(show(ARM[s] + "/u4/result.txt").splitlines()[0])
    cu4 = kv(show(CU4[s] + "/result.txt").splitlines()[0]); cx2 = kv(show(CX2[s] + "/result.txt").splitlines()[0])
    cship = cu4 if int(cu4["lat_call_sum_ns"]) < int(cx2["lat_call_sum_ns"]) else cx2
    cform = "u4" if cship is cu4 else "x2"
    print("== seed %d: v30 ships %s it %s lat %s | arm ships %s it %s lat %s | ratio %.3f" % (
        s, cform, cship["it"], cship["lat_call_sum_ns"], a["form"], a["it"], a["lat_call_sum_ns"],
        int(a["lat_call_sum_ns"]) / int(cship["lat_call_sum_ns"])))
    rx = int(ax2["lat_call_sum_ns"]) / int(cx2["lat_call_sum_ns"]); gx.append(rx)
    print("   x2: arm P %s lat %s sdf %s | v30 P %s lat %s sdf %s | lat ratio %.3f" % (
        ax2["P"], ax2["lat_call_sum_ns"], ax2["sdf"], cx2["P"], cx2["lat_call_sum_ns"], cx2["sdf"], rx))
    print("   u4: arm it %s P %s lat %s sdf %s | v30 it %s P %s lat %s sdf %s" % (
        au4["it"], au4["P"], au4["lat_call_sum_ns"], au4["sdf"], cu4["it"], cu4["P"], cu4["lat_call_sum_ns"], cu4["sdf"]))
    for tag, d in (("arm", ARM[s] + "/auto/u4"), ("v30", CU4[s] + "/auto")):
        log = show(d + "/log.txt"); st = show(d + "/search.txt")
        p0 = re.search(r"final it 0 u4_\S+ \S+ P=(\d+)", log).group(1)
        if tag == "arm": pa0 = int(p0)
        else: gu.append(pa0 / int(p0))
        steps = ["%s %s" % (re.sub(r"^stage:(\S+?)_req:\S+?_ack:(.*)$", r"\1:\2", m.group(2)), m.group(3)) for m in
                 re.finditer(r"^step (\d+): best (\S+)\s+\d+ ps \((-?\d+)\)", st, re.M)]
        stop = "stop" if "stop:" in st else "-"
        v = [l for l in log.splitlines() if l.startswith("search: u4_") or l.startswith("search: ships")]
        print("   u4 %s it0 P %s; search steps: %s [%s]" % (tag, p0, ", ".join(steps), stop))
        for l in v: print("      " + l[:200])
g = lambda x: math.exp(sum(map(math.log, x)) / len(x))
print("geomean x2 lat arm/v30 %.3f (%.3f-%.3f); u4 it0 P arm/v30 %.3f (%.3f-%.3f)" % (g(gx), min(gx), max(gx), g(gu), min(gu), max(gu)))
