#!/usr/bin/env python3
"""samecond_check.py FILE.mlir -- refuse a cf.cond_br whose two successors are the SAME block (formal A110).

Dynamatic's --lower-cf-to-handshake miscompiles such a branch when the two edges carry different block arguments: the
target block's muxes take each differing argument from the cond_br's TRUE outputs on both sides and sink the false ones,
so the false edge delivers the true edge's values (gy7, gx129, gv1: wrong values, then a hang; formal A110). --canonicalize
makes the shape when one successor only passes through to the other (step 4h's exit block X can do that). The check runs on
the exact file lowered. Exit 0: none (prints nothing). Exit 1: prints each offending line; the frontend then fails.
Exit 2: a cond_br whose successors this check cannot read (not exactly two ^bbN labels on its line), so it cannot vouch.
"""
import re
import sys

bad, unread = [], []
for n, line in enumerate(open(sys.argv[1]), 1):
    if not re.search(r"\bcf\.cond_br\b", line):
        continue
    succ = re.findall(r"\^(bb\d+)\b", line)
    if len(succ) != 2:
        unread.append((n, line.strip()))
    elif succ[0] == succ[1]:
        bad.append((n, succ[0], line.strip()))
for n, b, l in bad:
    print(f"samecond: {sys.argv[1]}:{n}: both successors are ^{b}: {l[:200]}")
for n, l in unread:
    print(f"samecond: {sys.argv[1]}:{n}: cannot read the successors: {l[:200]}")
sys.exit(1 if bad else 2 if unread else 0)
