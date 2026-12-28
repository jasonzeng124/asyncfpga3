#!/usr/bin/env python3
"""rungfile.py LADDER_TXT RUNG SHIP_TRIMS|- > RUNG.txt -- one rung's trims file (MACRO=LEN per line, sorted, as
research/tools/ouredge/ladder.py writes rungs/RUNG.txt) rebuilt from an edge task's ladder.txt line for RUNG
("MACRO ship->new, ...", the changes against ship) and the spec's own trims (ship). For edge tasks whose rungs/ were
not kept (fold64 s1's local rerun, research/data/tripfuse/local_comp2_t1). A rung entry equal to the built length (SIZES)
would be dropped by ladder.py; that cannot happen for a shortening, and the fasm md5 check (mkedge.sh) is what proves
the file: a wrong file gives another fasm."""
import sys
lad, rung, shipf = sys.argv[1], sys.argv[2], sys.argv[3]
tr = {}
if shipf != "-":
    for t in open(shipf).read().split():
        k, v = t.split("="); tr[k] = int(v)
line = [l for l in open(lad) if l.split()[:1] == [rung]]
if len(line) != 1: sys.exit("rungfile: %d lines for rung %s in %s" % (len(line), rung, lad))
body = line[0].split(";", 1)[1].strip()
if body != "-":
    for ch in body.split(", "):
        m, a = ch.split(" "); old, new = a.split("->")
        tr["BD_SZ_BRIDGE_I_UDUT_" + m] = int(new)
for k in sorted(tr): print("%s=%d" % (k, tr[k]))
