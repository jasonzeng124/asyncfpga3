#!/usr/bin/env python3
"""split_same.py IN.mlir OUT.mlir -- formal A110 diagnosis tool. Untrusted; a scratch experiment, NOT a proposed fix.

Splits the false edge of every `cf.cond_br %c, ^bbA(X), ^bbA(Y)` (one successor twice, as Dynamatic's --canonicalize
leaves step 4h's X in gy7) into a new block `^bbsplitN: cf.br ^bbA(Y)`. The new block is placed right after the block
that holds the cond_br. Values stay as they were: every operand of Y dominates the new block. Run between
--mark-memory-interfaces and --lower-cf-to-handshake. If gy7's RTL then passes, the doubled edge is the cause.
Prints the number of edges split.
"""
import re
import sys

src = open(sys.argv[1]).read().split("\n")
out, pend, n = [], [], 0
pat = re.compile(r"^(\s*)cf\.cond_br (%[-\w$.]+), \^(bb\d+)(\([^)]*\))?, \^(bb\d+)(\([^)]*\))?( \{.*\})?$")
for l in src:
    if pend and (re.match(r"^\s*\^bb\d+", l) or re.match(r"^\s*\}\s*$", l)):
        out.extend(pend)
        pend = []
    m = pat.match(l)
    if m and m.group(3) == m.group(5):
        ind, c, a, x, y, attrs = m.group(1), m.group(2), m.group(3), m.group(4) or "", m.group(6) or "", m.group(7) or ""
        nb = "bbsplit%d" % n
        out.append("%scf.cond_br %s, ^%s%s, ^%s%s" % (ind, c, a, x, nb, attrs))
        pend = ["  ^%s:" % nb, '%scf.br ^%s%s {handshake.name = "br_split%d"}' % (ind, a, y, n)]
        n += 1
        continue
    out.append(l)
out.extend(pend)
open(sys.argv[2], "w").write("\n".join(out))
print("split_same: %d edge(s) split" % n)
