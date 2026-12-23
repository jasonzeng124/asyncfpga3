#!/usr/bin/env python3
"""vdiff.py CTL.v SEL.v -- normalised diff of two bdc emissions (line 1 dropped):
 * wire declarations compared as multisets (order ignored), reported as added / removed
 * the kernel module's parameter list compared as a dict name -> default (added / removed / changed)
 * the rest: a unified diff of the remaining lines (with wire lines and the param line taken out)"""
import re, sys, difflib, collections
def load(p):
    L = open(p).read().splitlines()[1:]
    wires = collections.Counter(l.strip() for l in L if re.match(r"\s*wire\b", l))
    params = {}
    rest = []
    for l in L:
        if re.match(r"\s*wire\b", l):
            continue
        m = re.match(r"module bdc_\w+ #\((parameter .*)\) \($", l)
        if m and "DELAY_" in l:
            for nm, v in re.findall(r"parameter (\w+) = ([^,]+)", m.group(1)):
                params[nm] = v.strip()
            rest.append("<KERNEL MODULE HEADER>")
            continue
        rest.append(l)
    return wires, params, rest
wa, pa, ra = load(sys.argv[1]); wb, pb, rb = load(sys.argv[2])
print("WIRES removed:", sum((wa - wb).values()), "added:", sum((wb - wa).values()))
for w in sorted((wa - wb).elements()): print("  - " + w)
for w in sorted((wb - wa).elements()): print("  + " + w)
print("PARAMS removed:", sorted(set(pa) - set(pb)))
print("PARAMS added:", sorted(set(pb) - set(pa)))
print("PARAMS changed:", {k: (pa[k], pb[k]) for k in pa if k in pb and pa[k] != pb[k]})
print("BODY diff:")
for l in difflib.unified_diff(ra, rb, lineterm="", n=0):
    if l.startswith(("---", "+++")): continue
    print(l[:400])
