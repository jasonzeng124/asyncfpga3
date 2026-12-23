#!/usr/bin/env python3
"""cpu.py -- per route and mode: post (part 3 in) vs qw (part 3 reversed) wall and user+sys CPU of the whole arm
(/usr/bin/time over rejudge_rule.sh / rj_size.sh / signoff_verdict.sh incl. children); ratio new/old. Contended node."""
import glob, os, re
V = "/tmp/bot/t273/v34/work"
def rd(p):
    m = re.match(r"([\d.]+) s wall ([\d.]+)\+([\d.]+) cpu", open(p).read())
    return (float(m.group(1)), float(m.group(2)) + float(m.group(3))) if m else None
for mode in sorted(os.listdir(V)):
    tw = tc = tw0 = tc0 = 0
    for a in sorted(glob.glob(os.path.join(V, mode, "*", "post.time"))):
        b = a[:-9] + "qw.time"
        if not os.path.exists(b): continue
        x, y = rd(a), rd(b)
        if not x or not y: continue
        r = a.split("/")[-2]
        print("%s %-9s wall %6.0f / %6.0f = %.2f   cpu %6.0f / %6.0f = %.2f" % (mode, r, x[0], y[0], x[0] / y[0], x[1], y[1], x[1] / y[1]))
        tw += x[0]; tw0 += y[0]; tc += x[1]; tc0 += y[1]
    if tw0: print("%s pooled    wall %.2f cpu %.2f" % (mode, tw / tw0, tc / tc0))
