#!/usr/bin/env python3
"""normalize a generated PlainRouteRun.lean and a committed PlainRoutePassInst/<K>.lean to their Lean body
(from `def rulesIn` to the last theorem), namespace names unified, then diff. usage: normdiff.py GEN COMMITTED NS"""
import sys, difflib, re
gen, com, ns = sys.argv[1:4]
def body(path, nsname):
    s = open(path).read()
    i = s.index('def rulesIn')
    j = s.index('end ' + nsname)
    return s[i:j].replace(nsname, 'NS').splitlines()
a = body(gen, 'PlainRouteRun'); b = body(com, ns)
d = list(difflib.unified_diff(a, b, 'generated', 'committed', lineterm='', n=1))
print('\n'.join(d) if d else 'IDENTICAL bodies (%d lines; rulesIn, rulesOut, cX, P, Pi, T, Ti, all theorems)' % len(a))
# the parts outside the body
print('--- generated tail after end:', open(gen).read().split('end PlainRouteRun')[1].strip().replace('\n', ' | '))
