#!/usr/bin/env python3
"""Per-seed arm/control ratio noise in an A/B judged by ab_judge.py (rebuilt arm vs pinned v30 record), and what it
means for the rule "no sampled kernel's 4-seed geomean above 1.03".
Input: ab_judge output (TSV rows). Kernels listed in --exclude are left out of the null estimate (real effects)."""
import sys, math, statistics as st, collections, random
p = sys.argv[1]; excl = set(sys.argv[2].split(",")) if len(sys.argv) > 2 else set()
by = collections.defaultdict(list)
for l in open(p):
    f = l.rstrip("\n").split("\t")
    if len(f) < 15 or f[0] == "task" or f[4] == "ctl" or not f[14]:
        continue
    by[f[1]].append(float(f[14]))
logs = []
for k, v in sorted(by.items()):
    g = math.exp(st.mean(map(math.log, v)))
    flag = " (excluded)" if k in excl else ""
    print("%-16s n=%d geomean %.3f sd(log) %.3f%s" % (k, len(v), g, st.stdev(map(math.log, v)) if len(v) > 1 else float("nan"), flag))
    if k not in excl and len(v) > 1:
        m = st.mean(map(math.log, v)); logs += [math.log(x) - m for x in v]
        # pooled within-kernel deviations (kernel effect removed)
n = len(logs)
# pooled sd, corrected for the d.o.f. lost to each kernel's mean (approx: n - kernels)
nk = sum(1 for k in by if k not in excl and len(by[k]) > 1)
sd_within = math.sqrt(sum(x * x for x in logs) / (n - nk))
allnull = [math.log(x) for k, v in by.items() if k not in excl for x in v]
sd_raw = st.stdev(allnull)
print("pooled within-kernel sd of log(arm/ctl) per seed: %.4f (n=%d, kernels %d); raw sd incl. kernel means %.4f; mean %.4f" % (
    sd_within, n, nk, sd_raw, st.mean(allnull)))
for sd in (sd_within, sd_raw):
    se4 = sd / 2.0
    pk = 0.5 * math.erfc(math.log(1.03) / se4 / math.sqrt(2))
    print("sd %.4f: SE of a 4-seed geomean %.4f; P(null kernel > 1.03) %.3f; P(any of 16 null kernels > 1.03) %.3f;"
          " true regression with 50%% chance to pass: 1.030; with 90%% chance to be caught: %.3f" % (
          sd, se4, pk, 1 - (1 - pk) ** 16, math.exp(math.log(1.03) + 1.2816 * se4)))
