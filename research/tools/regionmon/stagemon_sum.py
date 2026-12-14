#!/usr/bin/env python3
"""stagemon_sum.py RUN_LOG COL VERDICT -- gen_stage_mon.py's lines in one bench_gate.sh run, one line per stage:
<COL> <stage> <kind> min=<ps>@<rise> enmin=<ps> rises=<n> late=<n> open=<n> openmax=<ps> [first-late=<ps>] [first-open=<ps>]
(min / enmin: the least time the stage's bits had been stable at a request rise at the controller pin / at an enable
rise at the latch pin, over the run; late / open: bit changes while the request / the enable was high), then
  <COL> stages: <n> REGION <n> PLAIN; late>0 on <n> (<stages>); open>0 on <n> (<stages>); least min <ps>@<rise> at <stage>
  <COL> controls: either LATE on <k>/<K>; half-line least min <ps>, late on <k>/<K>     (when STAGEMON_CTRL=1 ran)
  <COL> verdict: <the bench's verdict>
No STAGEMON line at all is an error: a monitor that did not run says nothing."""
import re, sys
log, col, verdict = sys.argv[1:4]
mins, enmins, kinds, rises, late, opn, omax, fl, fo, minrise = {}, {}, {}, {}, {}, {}, {}, {}, {}, {}
for l in open(log, errors="replace"):
    m = re.match(r"STAGEMON (MIN|ENMIN|LATE|OPEN) (\S+) (\d+) (\d+)", l)
    if m:
        t, s, v = m.group(1), m.group(2), int(m.group(3))
        if t == "MIN":
            if v < mins.get(s, 10 ** 18):
                minrise[s] = int(m.group(4))
            mins[s] = min(mins.get(s, 10 ** 18), v)
        elif t == "ENMIN":
            enmins[s] = min(enmins.get(s, 10 ** 18), v)
        elif t == "LATE":
            fl.setdefault(s, v)
        else:
            fo.setdefault(s, v)
        continue
    m = re.match(r"STAGEMON SUM (\S+) (\S+) rises=(\d+) min=\S+ late=(\d+) enmin=\S+ open=(\d+) openmax=(\d+)", l)
    if m:
        s = m.group(1); kinds[s] = m.group(2)
        rises[s] = rises.get(s, 0) + int(m.group(3)); late[s] = late.get(s, 0) + int(m.group(4))
        opn[s] = opn.get(s, 0) + int(m.group(5)); omax[s] = max(omax.get(s, 0), int(m.group(6)))
st = sorted(set(mins) | set(kinds))
if not st:
    sys.exit("stagemon_sum: no STAGEMON line in %s" % log)
for s in st:
    print("%s %s %s min=%s enmin=%s rises=%d late=%d open=%d openmax=%d%s%s" % (
        col, s, kinds.get(s, "?"), ("%d@%d" % (mins[s], minrise[s])) if s in mins else "-", enmins.get(s, "-") if kinds.get(s) != "CTRL" else "-",
        rises.get(s, 0), late.get(s, 0), opn.get(s, 0), omax.get(s, 0),
        (" first-late=%d" % fl[s]) if s in fl else "", (" first-open=%d" % fo[s]) if s in fo else ""))
real = [s for s in st if kinds.get(s) in ("REGION", "PLAIN")]
lt = [s for s in real if late.get(s, 0) or s in fl]
op = [s for s in real if opn.get(s, 0) or s in fo]
lm = min(real, key=lambda s: mins.get(s, 10 ** 18)) if real else None
print("%s stages: %d REGION %d PLAIN; late>0 on %d (%s); open>0 on %d (%s); least min %s at %s" % (
    col, sum(kinds.get(s) == "REGION" for s in real), sum(kinds.get(s) == "PLAIN" for s in real),
    len(lt), " ".join(lt) or "-", len(op), " ".join(op) or "-", ("%d@%d" % (mins[lm], minrise[lm])) if lm in mins else "-", lm))
ei = [s for s in st if s.startswith("CTRL_either_")]
hf = [s for s in st if s.startswith("CTRL_half")]
if ei or hf:
    print("%s controls: either LATE on %d/%d; half-line least min %s, late on %d/%d" % (
        col, sum(1 for s in ei if late.get(s, 0) or s in fl), len(ei), min([mins.get(s, 10 ** 18) for s in hf] or ["-"]),
        sum(1 for s in hf if late.get(s, 0) or s in fl), len(hf)))
print("%s verdict: %s" % (col, verdict))
