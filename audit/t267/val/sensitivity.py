#!/usr/bin/env python3
"""sensitivity.py RECOMPUTED_TXT -- audit T267: robustness of the validation geomean, from recompute_val.py's output.
(a) as recomputed; (b) strict per-seed pairing (a seed lost on one side dropped on both); (c) geomean over kernels of
the per-seed-ratio geomean; (d) ours less the bench's fixed 36 ns per call (table38.py's diagnostic); (e) prime added at
assumed ratios (its Dynamatic side has not landed)."""
import math, re, statistics as st, sys
sec = None; ours = {}; dyn = {}
for l in open(sys.argv[1]):
    l = l.rstrip("\n")
    if l.startswith("## "):
        sec = l; continue
    f = l.split("\t")
    if not f[0].isdigit():
        continue
    if sec.startswith("## ours"):
        if f[5] in ("EDGE", "EDGE-AT-FLOOR"):
            ours[(f[3], f[4])] = (f[2], float(f[6]))
        else:
            ours[(f[3], f[4])] = (f[2], f[5])
    elif sec.startswith("## Dynamatic"):
        dyn[(f[1], f[2], f[3])] = (f[4], float(f[8]) if f[8] != "-" else None, f[7])
g = lambda v: math.exp(sum(map(math.log, v)) / len(v))
KC = {}
for (k, s_, f_), d in dyn.items():
    if d[2] not in ("-", ""):
        KC[k] = int(d[2])
kernels = sorted({k for k, s in ours})


def per_kernel(strict=False, offset=0.0, perseed=False):
    R = {}
    for k in kernels:
        O, D, P = [], [], []
        for (kk, s), (form, t) in ours.items():
            if kk != k:
                continue
            d = dyn.get((k, s, form))
            if d is None or d[0] in ("NOT-FILED", "NOT-LANDED"):
                continue                      # unpaired
            if isinstance(t, str):
                continue                      # our side not landed / lost
            calls = KC.get(k, 0)
            if d[1] is None:
                if strict:
                    continue
                O.append(t - offset * calls); continue
            O.append(t - offset * calls); D.append(d[1]); P.append((t - offset * calls) / d[1])
        if O and D:
            R[k] = g(P) if perseed else st.mean(O) / st.mean(D)
    return R


def show(name, R):
    v = sorted(R.values())
    print("%-48s n=%d geomean=%.3f median=%.3f faster/slower=%d/%d above1.5=%d w/o4=%.3f" % (
        name, len(v), g(v), st.median(v), sum(x < 1 for x in v), sum(x > 1 for x in v), sum(x > 1.5 for x in v), g(v[4:])))


base = per_kernel()
show("(a) as recomputed (form-matched)", base)
show("(b) strict per-seed pairing", per_kernel(strict=True))
show("(c) per-kernel geomean of per-seed ratios", per_kernel(perseed=True))
show("(d) ours less 36 ns per call (diagnostic)", per_kernel(offset=36.0))
for pr in (0.2, 0.35, 0.5, 0.75):
    R = dict(base); R["prime"] = pr
    show("(e) prime added at %.2f" % pr, R)
R = dict(base)
for k in ("test_memory_10", "test_memory_12", "test_memory_18", "if_loop_3"):
    R.pop(k)
show("(f) without if_loop_3 and the 3 test_memory", R)
