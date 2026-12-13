#!/usr/bin/env python3
"""regmon_sum.py RUN_LOG COL VERDICT -- gen_region_mon.py's lines in one bench_gate.sh run, one line per link:
<COL> <link> min=<ps> (the least time its bits had been stable at a request rise, over the run) rises=<n> late=<n>
(bit changes while the request was high) [first late <ps>], then the bench's verdict.  No REGMON line at all is an error:
a monitor that did not run says nothing."""
import re, sys
log, col, verdict = sys.argv[1:4]
mins, rises, late, first = {}, {}, {}, {}
for l in open(log, errors="replace"):
    m = re.match(r"REGMON MIN (\S+) (\d+) (\d+)", l)
    if m:
        mins[m.group(1)] = min(mins.get(m.group(1), 1e18), int(m.group(2)))
    m = re.match(r"REGMON LATE (\S+) (\d+) (\d+)", l)
    if m:
        first.setdefault(m.group(1), int(m.group(2)))
    m = re.match(r"REGMON SUM (\S+) rises=(\d+) min=\S+ late=(\d+)", l)
    if m:
        rises[m.group(1)] = rises.get(m.group(1), 0) + int(m.group(2))
        late[m.group(1)] = late.get(m.group(1), 0) + int(m.group(3))
links = sorted(set(mins) | set(rises))
if not links:
    sys.exit("regmon_sum: no REGMON line in %s" % log)
for k in links:
    print("%s %s min=%s rises=%d late=%d%s" % (col, k, mins.get(k, "-"), rises.get(k, 0), late.get(k, 0),
                                               (" first-late=%d" % first[k]) if k in first else ""))
print("%s verdict: %s" % (col, verdict))
