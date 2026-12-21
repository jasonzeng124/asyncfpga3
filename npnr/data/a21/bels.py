import collections, re
names = [str(b) for b in ctx.getBels() if ctx.getBelType(b) == "DSP48E1_DSP48E1"]
print("DSPN", len(names), names[:4])
cols = collections.defaultdict(list)
for n in names:
    m = re.search(r"DSP48_X(\d+)Y(\d+)", n)
    if m: cols[int(m.group(1))].append(int(m.group(2)))
for x in sorted(cols):
    ys = sorted(cols[x]); gaps = [(a, b) for a, b in zip(ys, ys[1:]) if b != a + 1]
    print("DSPCOL site X%d n=%d Y%d..%d gaps %s" % (x, len(ys), ys[0], ys[-1], gaps))
import os, sys; sys.stdout.flush(); os._exit(0)
