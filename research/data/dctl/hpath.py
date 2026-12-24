#!/usr/bin/env python3
"""hpath.py SOAK_SDF STAGE -- which path tighten.py's rule H prices for the latch controller of STAGE (a substring of
its controller node, e.g. ulink_n_trueResult_24_s1.ctl): tighten.py's own parse / false-arc pruning / Timing and a copy
of earliest_disturbance with predecessor tracking (same walk, same tables), printing the state nodes on the shortest
path from the controller's fall to the first of its latch data pins (formal A112: is B1's row priced through B0's ult?)."""
import sys, heapq, math
sdf, stage = sys.argv[1], sys.argv[2]
sys.argv = [sys.argv[0], sdf]
sys.path.insert(0, "/tmp/bot/tmp/dctl/wt/cells/verify")
import tighten as T   # noqa: E402
edges, celltype, n_io, n_ic = T.parse_sdf(T.SDF)
dead, jpath = T.false_arcs(edges)
if dead: T.prune_dead(edges, dead)
back = T.back_map(edges); stops = T.storage_nodes(edges); timing = T.Timing(edges, stops)
cands = [s for s in stops if stage in s and T.latch_enables(edges, s)]
if len(cands) != 1: sys.exit("hpath: %d controllers match %s: %s" % (len(cands), stage, cands[:5]))
ctl = cands[0]
enables = T.latch_enables(edges, ctl); en_pins = {p for p, _ in enables}; insts = {T.pin_split(p)[0] for p in en_pins}
d_pins = T.latch_data_pins(back, insts, en_pins)
own = lambda pin: T.pin_split(pin)[0] in insts
falls = T.dc_link_of(ctl) is None
best = {ctl: 0}; par = {}; heap = [(0, ctl)]; hit = None; hitpin = None
while heap:
    t, s = heapq.heappop(heap)
    if t > best.get(s, t): continue
    table = (timing.early_fall(s) if falls else timing.early(s)) if s == ctl else timing.early_any(s)
    for pin, d in table.items():
        at = t + d
        if pin in d_pins and (hit is None or at < hit): hit, hitpin, hitfrom = at, pin, s
        if pin in timing.stops and pin != s and not own(pin) and at < best.get(pin, math.inf):
            best[pin] = at; par[pin] = s; heapq.heappush(heap, (at, pin))
t_en = max(d + max((a for _, a in edges.get(p, ())), default=0) for p, d in enables)
print("controller %s (falls=%s); latch bits %d; t_en %d ps; earliest data at %s: %s ps" % (ctl, falls, len(insts), t_en, hitpin, hit))
path = [hitfrom]
while path[-1] in par: path.append(par[path[-1]])
for n in reversed(path): print("  via state node %-70s at %6d ps" % (n, best[n]))
print("  -> data pin %s at %d ps" % (hitpin, hit))
print("THROUGH B0's ult: %s" % any(".ctl.ult" in n for n in path))
# the combinational legs inside the first hop: every pin of B0's ult / its enable fanout in the controller's fall table
tab = timing.early_fall(ctl) if falls else timing.early(ctl)
leg = sorted((d, p) for p, d in tab.items() if ".ctl.ult" in p or ("dc0.lat.pair[%s]" % hitpin.split("pair[")[1].split("]")[0]) in p)
for d, p in leg[:12]: print("  first-hop table: %-75s %6d ps" % (p, d))
print("ult on the priced path: %s" % any(".ctl.ult" in p for d, p in leg))
