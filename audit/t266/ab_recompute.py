#!/usr/bin/env python3
"""T266: research's v30 A/B table (research/data/pred8v29/README.md "The A/B") recomputed from its raw lines:
K = 8 = results_local.txt (pred8c128 for the kernels it ran, else pred8_v29 p8 tasks), control = each control_v29.txt row's
farm result (claude/cluster results/tripcut_a/T/result.txt, read here, not the copied row).  Per (kernel, seed): K8 / ctl - 1
on lat_call_sum_ns, nvec on both, rule / status; per kernel the mean and range; and suite_x4.sh's rule (PASS, clean where
the control is, strictly smaller) per seed.  usage: ab_recompute.py  (run in the repo; reads git objects)"""
import re, subprocess, collections, statistics
C = "ca6b90703a"
def show(p, ref=C): return subprocess.run(["git", "show", f"{ref}:{p}"], capture_output=True, text=True).stdout
kv = lambda line, k: (re.search(r" %s=(\S+)" % k, line) or [None, None])[1]
K8 = {}
for line in show("research/data/pred8v29/results_local.txt").splitlines():
    m = re.match(r"(pred8_v29|pred8c128) (\d+) :: (\S+) (\d) (.*)", line)
    if not m: continue
    part, task, k, s, rest = m.groups()
    if part == "pred8_v29" and int(task) > 32: continue        # isprime's K = 4 control
    key = (k, int(s))
    if part == "pred8c128" or key not in K8: K8[key] = (part, " " + rest)
ctl = {}
for line in show("research/data/pred8v29/control_v29.txt").splitlines():
    m = re.match(r"(\S+) (\d) tripcut_a/(\d+) :: (.*)", line)
    if not m: continue
    k, s, t, row = m.groups()
    farm = show(f"results/tripcut_a/{t}/result.txt", "origin/claude/cluster").strip()
    same = all(kv(" " + row, f) == kv(" " + farm, f) for f in ("status", "sdf", "lat_call_sum_ns", "rule"))
    ctl[(k, int(s))] = (" " + farm, same, t)
by = collections.defaultdict(list)
print("kernel s | K8 part lat nvec rule | ctl lat nvec rule (row = farm?) | K8/ctl-1 | rule ships")
for key in sorted(K8):
    part, r = K8[key]; c = ctl.get(key)
    if not c: print(key, "no control"); continue
    cr, same, t = c
    st = kv(r, "status")
    if st != "PASS":
        print(f"{key[0]} {key[1]} | {part} {st} | ctl {kv(cr,'lat_call_sum_ns')} | -- | x2"); continue
    a, b = float(kv(r, "lat_call_sum_ns")), float(kv(cr, "lat_call_sum_ns"))
    d = a / b - 1; by[key[0]].append(d)
    ships = st == "PASS" and (kv(cr, "rule") != "clean" or kv(r, "rule") == "clean") and a < b
    print(f"{key[0]} {key[1]} | {part} {a:.0f} {kv(r,'nvec')} {kv(r,'rule')} | {b:.0f} {kv(cr,'nvec')} {kv(cr,'rule')} ({'=' if same else 'ROW DIFFERS'} t{t}) | {100*d:+.1f} % | {'p8' if ships else 'x2'}")
print("per kernel: mean, range (K8 / v29 - 1, %)")
for k, v in by.items():
    print(f"  {k:20s} n={len(v)} mean {100*statistics.mean(v):+.1f}  range {100*max(v):+.1f} .. {100*min(v):+.1f}")
