#!/usr/bin/env python3
"""callat.py (audit T217): mean per-call latency (latmin and latmax x FCLK ns) over every BENCHRES of a log.
    callat.py LOG [FCLK_NS=12]"""
import re, sys
f = float(sys.argv[2]) if len(sys.argv) > 2 else 12.0
r = [(int(a), int(b)) for a, b in re.findall(r"^BENCHRES .*?latmin=(\d+) latmax=(\d+)", open(sys.argv[1]).read(), re.M)]
print("calls %d, latmin ns %s, mean latmin %.1f ns, mean latmax %.1f ns" % (len(r), [x[0] * f for x in r],
      sum(x[0] for x in r) * f / len(r), sum(x[1] for x in r) * f / len(r)))
