#!/usr/bin/env python3
"""latsum.py LATMON_LOG... -- the run minimum of each (link, kind) in latmon_gen.py's latmon.log (the last LATMIN line of
each), with the LUT, time and window; also the minimum over windows >= 1 is not separable (running minima), so the
window of the minimum is printed: win=0 means before the first close (the first token after reset)."""
import re, sys
for p in sys.argv[1:]:
    last, cnt = {}, {}
    for l in open(p):
        m = re.match(r"LATMIN link=(\S+) lut=(\S+) kind=(\w+) slack=(-?\d+) t=(\d+) win=(\d+)", l)
        if m:
            last[(m.group(1), m.group(3))] = (int(m.group(4)), m.group(2), int(m.group(5)), int(m.group(6)))
    print("==", p)
    for (lk, kind), (s, lut, t, w) in sorted(last.items()):
        print("  %-62s %-5s min %7d ps  (%s, t=%d, win=%d)" % (lk[-62:], kind, s, lut, t, w))
