#!/usr/bin/env python3
"""cyc_check.py TABLE_ALL DYN38 [--neg KERNEL] -- weekly review 2026-12-24 1k (iii): is every 4.2 pick's cycle count
(table_all.tsv pick_cycles = placements.tsv cycles = the MILP body's "cycles_sum", stage2.py) the sum of the staged
placement's est.txt per-call cycles (the file judge38.py checks every route's zero-delay RTL run against, call by call,
in build38.sh step 3: a route with a call whose RTL cycles differ is not status OK)? Also the on-merges cycles
(om_cycles) against the on-merges front's est.txt. Prints one row per kernel; exit 1 if any differ or any est.txt is
missing. --neg KERNEL adds 1 to that kernel's pick_cycles before comparing (the negative control: must exit 1)."""
import os
import re
import sys

a = sys.argv[1:]
neg = None
if "--neg" in a:
    i = a.index("--neg"); neg = a[i + 1]; del a[i:i + 2]
TAB, D = a
CALL = re.compile(r"^\s*call\s+.*?\s+cycles\s+(\d+)\s+result\s+\S+\s+C\s+\S+\s+ok\s*$", re.M)   # judge38.py's own regex


def est_sum(front, k):
    # "+portb": the same staged placement under the port-B wrapper (pick.py: the wrapper is not the circuit)
    f = os.path.join(D, front.split("+", 1)[0], k, "est.txt")
    if not os.path.exists(f):
        return None, 0, f
    c = [int(x) for x in CALL.findall(open(f).read())]
    return sum(c), len(c), f


H = None
bad = 0
n = 0
print("kernel\tpick\tpick_cycles\test_sum\tcalls\tpick_eq\tom_front\tom_cycles\tom_est_sum\tom_eq")
for l in open(TAB):
    r = l.rstrip("\n").split("\t")
    if H is None:
        H = {x: i for i, x in enumerate(r)}
        continue
    if r[H["row"]] != "pick" or r[H["status"]] not in ("OK",):
        continue
    k, pk = r[H["kernel"]], r[H["pick"]]
    pc = int(r[H["pick_cycles"]]) + (1 if k == neg else 0)
    s, nc, f = est_sum(pk, k)
    eq = "MISSING" if s is None else ("EQ" if s == pc else "DIFF")
    omf = r[H["om_used"]]
    oc = r[H["om_cycles"]]
    os_, _, _ = est_sum(omf, k) if omf not in ("-", "") else (None, 0, "")
    oeq = "-" if oc in ("-", "") else ("MISSING" if os_ is None else ("EQ" if os_ == int(oc) else "DIFF"))
    bad += eq != "EQ" or oeq in ("MISSING", "DIFF")
    n += 1
    print("\t".join(map(str, (k, pk, pc, s, nc, eq, omf, oc, os_, oeq))))
print("# %d picks, %d with a difference or a missing est.txt" % (n, bad))
sys.exit(1 if bad else 0)
