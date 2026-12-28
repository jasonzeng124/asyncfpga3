#!/usr/bin/env python3
"""stagemon_sum.py RUN_LOG COL VERDICT -- gen_stage_mon.py's lines in one bench_gate.sh run, one line per stage:
<COL> <stage> <kind> min=<ps>@<rise> enmin=<ps> clmin=<ps> holdmin=<ps> rises=<n> late=<n> latemax=<ps> open=<n>
  openmax=<ps> [first-late=<ps>] [first-open=<ps>]
(min / enmin: the least time the stage's bits had been stable at a request rise at the controller pin / at an enable
rise at the latch pin; clmin / holdmin: at the latch's close, and from its close to the bit's next change -- the latch's
own setup and hold; late / open: bit changes while the request / the enable was high, latemax / openmax the latest),
then
  <COL> stages: <n> REGION <n> PLAIN; late>0 on <n> (<stages>); open>0 on <n> (<stages>); least min <ps>@<rise> at <stage>
  <COL> latch: least clmin <ps> at <stage>; least holdmin <ps> at <stage>; latest late <ps> at <stage>; latest open <ps> at <stage>
  <COL> controls: either LATE on <k>/<K>; half-line least min <ps>, late on <k>/<K>     (when STAGEMON_CTRL=1 ran)
  <COL> verdict: <the bench's verdict>
No STAGEMON line at all is an error: a monitor that did not run says nothing."""
import re, sys
log, col, verdict = sys.argv[1:4]
BIG = 10 ** 18
mins, minrise, enmins, clmins, holdmins = {}, {}, {}, {}, {}
kinds, rises, late, latemax, opn, omax, fl, fo = {}, {}, {}, {}, {}, {}, {}, {}
for l in open(log, errors="replace"):
    m = re.match(r"STAGEMON (MIN|ENMIN|LATE|OPEN|CLMIN|HOLDMIN) (\S+) (\d+) (\d+)", l)
    if m:
        t, s, v = m.group(1), m.group(2), int(m.group(3))
        if t == "MIN":
            if v < mins.get(s, BIG):
                minrise[s] = int(m.group(4))
            mins[s] = min(mins.get(s, BIG), v)
        elif t == "ENMIN":
            enmins[s] = min(enmins.get(s, BIG), v)
        elif t == "CLMIN":
            clmins[s] = min(clmins.get(s, BIG), v)
        elif t == "HOLDMIN":
            holdmins[s] = min(holdmins.get(s, BIG), v)
        elif t == "LATE":
            fl.setdefault(s, v)
        else:
            fo.setdefault(s, v)
        continue
    m = re.match(r"STAGEMON SUM (\S+) (\S+) rises=(\d+) min=\S+ late=(\d+) latemax=(\d+) enmin=\S+ open=(\d+) openmax=(\d+)", l)
    if m:
        s = m.group(1); kinds[s] = m.group(2)
        rises[s] = rises.get(s, 0) + int(m.group(3)); late[s] = late.get(s, 0) + int(m.group(4))
        latemax[s] = max(latemax.get(s, 0), int(m.group(5)))
        opn[s] = opn.get(s, 0) + int(m.group(6)); omax[s] = max(omax.get(s, 0), int(m.group(7)))
st = sorted(set(mins) | set(kinds))
if not st:
    sys.exit("stagemon_sum: no STAGEMON line in %s" % log)
g = lambda d, s: d.get(s, "-") if d.get(s, BIG) < BIG else "-"
for s in st:
    real = kinds.get(s) != "CTRL"
    print("%s %s %s min=%s enmin=%s clmin=%s holdmin=%s rises=%d late=%d latemax=%d open=%d openmax=%d%s%s" % (
        col, s, kinds.get(s, "?"), ("%d@%d" % (mins[s], minrise[s])) if s in mins else "-",
        g(enmins, s) if real else "-", g(clmins, s) if real else "-", g(holdmins, s) if real else "-",
        rises.get(s, 0), late.get(s, 0), latemax.get(s, 0), opn.get(s, 0), omax.get(s, 0),
        (" first-late=%d" % fl[s]) if s in fl else "", (" first-open=%d" % fo[s]) if s in fo else ""))
real = [s for s in st if kinds.get(s) in ("REGION", "PLAIN")]
lt = [s for s in real if late.get(s, 0) or s in fl]
op = [s for s in real if opn.get(s, 0) or s in fo]
lm = min(real, key=lambda s: mins.get(s, BIG)) if real else None
print("%s stages: %d REGION %d PLAIN; late>0 on %d (%s); open>0 on %d (%s); least min %s at %s" % (
    col, sum(kinds.get(s) == "REGION" for s in real), sum(kinds.get(s) == "PLAIN" for s in real),
    len(lt), " ".join(lt) or "-", len(op), " ".join(op) or "-", ("%d@%d" % (mins[lm], minrise[lm])) if lm in mins else "-", lm))
def least(d):
    c = [s for s in real if s in d]
    return ("%d at %s" % (d[min(c, key=d.get)], min(c, key=d.get))) if c else "- at -"
def most(d):
    c = [s for s in real if d.get(s, 0) > 0]
    return ("%d at %s" % (d[max(c, key=d.get)], max(c, key=d.get))) if c else "0 at -"
print("%s latch: least clmin %s; least holdmin %s; latest late %s; latest open %s" % (
    col, least(clmins), least(holdmins), most(latemax), most(omax)))
ei = [s for s in st if s.startswith("CTRL_either_")]
hf = [s for s in st if s.startswith("CTRL_half")]
if ei or hf:
    print("%s controls: either LATE on %d/%d; half-line least min %s, late on %d/%d" % (
        col, sum(1 for s in ei if late.get(s, 0) or s in fl), len(ei), min([mins.get(s, BIG) for s in hf] or ["-"]),
        sum(1 for s in hf if late.get(s, 0) or s in fl), len(hf)))
print("%s verdict: %s" % (col, verdict))
