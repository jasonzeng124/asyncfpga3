#!/usr/bin/env python3
"""farm_time.py -- per kernel of fofall's tasks.txt, the longest farm run of the same per-kernel step (all forms) at
v29 / v30 / v30 + ffm, from origin/claude/cluster's status.txt files: (1) ffm_ab2 (the same body family, suite_x4.sh,
2 cores; its tasks.txt), (2) the farm task each v30 / validation shipped spec names (x4all_b ran x2 + u4 in one task;
val_build parts ran each form as its own task: summed per seed), (3) tripcut_a (v29-candidate x2 step) for the rest.
p8 forms built in local parts have no farm time: their x2 time is doubled (stated in the output).
Prints: kernel part max_min source; then the request cost."""
import re, subprocess, collections
def show(p):
    r = subprocess.run(["git", "show", f"origin/claude/cluster:{p}"], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else ""
_st = {}
def elapsed(req, task):
    if req not in _st:
        d = {}
        for l in show(f"results/{req}/status.txt").splitlines():
            f = l.split()
            if len(f) >= 5 and f[0].isdigit() and f[-1].isdigit(): d[int(f[0])] = int(f[-1])
        _st[req] = d
    return _st[req].get(int(task))
T = collections.defaultdict(list)   # kernel -> [(minutes, source)]
# (1) ffm_ab2
fl = [l.split() for l in open("research/data/ffmem/tasks.txt") if l.strip() and not l.startswith("#")]
for i, (k, s, st, arm) in enumerate(fl, 1):
    e = elapsed("ffm_ab2", i)
    if e: T[k].append((e / 60, f"ffm_ab2/{i} ({arm} s{s})"))
# (2) shipped specs
for tsv in ("research/data/headline38/ours_v30.tsv", "research/data/validation/table/ours_val.tsv"):
    L = open(tsv).read().splitlines(); h = L[0].split("\t")
    for r in L[1:]:
        c = dict(zip(h, r.split("\t")))
        try: head = open(c["spec"]).readline()
        except Exception: continue
        m = re.search(r"farm results (\S+?)\)", head) or re.search(r"farm results (\S+)", head)
        if not m: continue
        ref = m.group(1).rstrip(":;,)")
        m2 = re.match(r"part_\w+/(.+)_(\d+)$", ref)
        if m2: ref = f"{m2.group(1)}/{m2.group(2)}"
        req, task = ref.rsplit("/", 1)
        e = elapsed(req, task)
        if e: T[c["kernel"]].append((e / 60, f"{ref} ({c['form']} s{c['seed']})"))
# val_build: the x2 part of a validation kernel whose shipped form is u4 / p8 (each form its own task): add it
rt = [l.split("\t") for l in open("research/data/validation/specs/routes.tsv").read().splitlines()[1:]]
vb = collections.defaultdict(dict)
for f in rt:
    if len(f) >= 5:
        e = elapsed(f[0], f[1])
        if e: vb[(f[3], f[4])][f[2]] = e / 60
for (k, s), d in vb.items():
    if len(d) > 1: T[k].append((sum(d.values()), f"val_build s{s} all forms {'+'.join(sorted(d))}"))
# (3) tripcut_a x2 for kernels with no farm step time yet (p8 locals): x2 x 2
tl = None
for l in show("research/data/tripfuse/tripcut_a.sh").splitlines() or open("research/data/tripfuse/tripfuse_a.sh").read().splitlines():
    if l.startswith("KS=("): tl = l
KS = re.findall(r"\w+", tl[4:]) if tl else []
for i, k in enumerate(KS, 1):
    e = elapsed("tripcut_a", i)
    if e: T[k + "#x2"].append((e / 60, f"tripcut_a/{i}"))
tasks = [l.split() for l in open("research/data/fofall/tasks.txt") if l.strip() and not l.startswith("#")]
ks = []
for k, s, st, arm in tasks:
    if k not in ks: ks.append(k)
tot = {"A": 0, "B": 0}; ntask = {"A": 0, "B": 0}; worst = {"A": 0, "B": 0}
p8local = {"branchloop", "collatz", "collatz64", "ipow", "iterative_division", "sqrtsub", "while_loop_3"}
hB = set("binary_search dot2 fill fir gather if_convert if_loop_1 if_loop_2 iir image_resize loop_path memsum mul_example nested_loop share_test_1 share_test_2 single_loop sumi3_mem vector_rescale video_filter while_loop_3 countnegative crc32buf edn_fir if_loop_3 ns_search test_memory_10 test_memory_12 test_memory_18".split())
print("kernel\tpart\tmax_min\tsource")
for k in ks:
    part = "B" if k in hB else "A"
    c = list(T.get(k, []))
    note = ""
    if k in p8local and not any("ffm_ab2" in s for _, s in c):
        x2 = max(T.get(k + "#x2", [(0, "")]))
        c.append((2 * x2[0], f"p8 local: 2 x tripcut_a x2 {x2[1]} {x2[0]:.0f} min"))
    mx = max(c) if c else (float("nan"), "none")
    print(f"{k}\t{part}\t{mx[0]:.0f}\t{mx[1]}")
    n = sum(1 for t in tasks if t[0] == k)
    if mx[0] == mx[0]:
        tot[part] += n * mx[0]; ntask[part] += n; worst[part] = max(worst[part], mx[0])
for p in "AB":
    print(f"part {p}: {ntask[p]} tasks x 2 cores; sum of per-kernel max {tot[p]/60:.0f} task-hours = {2*tot[p]/60:.0f} core-hours (upper: every task at its kernel's longest); longest {worst[p]:.0f} min")
