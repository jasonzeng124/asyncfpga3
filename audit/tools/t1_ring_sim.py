#!/usr/bin/env python3
"""t1_ring_sim.py (audit, board item 50): own event simulation of one toggle ring of toggle_ro_top, from the walk's arcs.

    python3 -I t1_ring_sim.py XRAY.sdf PREDICTED.tsv RING [--x X] [--mpw PS] [--passes N]

Model (one band point x for every arc: lo + x (hi - lo)):
  a = the stage input t[i]; clk = a(t - dA) XOR a(t - dD), dA = net + XOR arc through the direct input, dD = net + 8
  LUT1 + nets + XOR arc through the delayed input (the walk's dpath); transport delays (as research's GLS) unless --mpw:
  then a clk pulse (high or low) narrower than MPW ps is removed (inertial filter at the clock pin; Vivado's slice-FF
  minimum pulse width is 500 ps high / low, the RAMB18's larger).
  The flop / RAM toggles on every surviving clk rising edge; its output reaches the next stage's input (or, through the
  NAND and the 5 LUTs, the ring's first stage) after the rest of the loop (the walk's arcs). One edge circulates.
Reports the steady pass time (mean over the last half of the edges at fb) against the walk's loop (= period / 2), and
whether the ring died (an edge lost).
"""
import sys

sys.argv, argv = sys.argv[:3], sys.argv
ring = argv[3]
X = float(argv[argv.index("--x") + 1]) if "--x" in argv else 0.23
MPW = float(argv[argv.index("--mpw") + 1]) if "--mpw" in argv else 0.0
NP = int(argv[argv.index("--passes") + 1]) if "--passes" in argv else 400
src = open(__file__.replace("t1_ring_sim.py", "toggle_walk_own.py")).read().split('pred = {r["ring"]')[0]
G = {"__name__": "walkmod"}
exec(src, G)
g, b = int(ring.split(".")[0][1:]), int(ring.split(".")[1][1:])
k, arcs, st = G["walk"](g, b)
f = lambda t: t[0] + X * (t[2] - t[0])
loop = sum(f(t) for t, c in arcs)
if not st:
    raise SystemExit("%s is an L ring: no toggle stage" % ring)
# split the loop into: pre (fb -> first stage input), per stage (input -> clk direct, clk -> output edge at the next input)
# arcs order in walk(): chain (net, lut)*, then per stage [net to ux, ux arc, net to clk pin, cell arc, net to uy, uy arc],
# then [net to inv, inv arc].
nchain = len(arcs) - 6 * len(st) - 2
pre = sum(f(t) for t, c in arcs[:nchain]) + sum(f(t) for t, c in arcs[-2:])  # inv arcs closing + chain to stage 0
stages = []
for i, s in enumerate(st):
    a6 = arcs[nchain + 6 * i: nchain + 6 * i + 6]
    dA = f(a6[0][0]) + f(a6[1][0])
    dD = sum(f(t) for t in s["dpath"]) + f(s["xl"])
    out = sum(f(t) for t, c in a6[2:])      # clk net + cell arc + net to uy + uy arc
    stages.append((dA, dD, out))


def stage_response(in_edges, dA, dD, out, mpw):
    """in_edges: sorted times of edges at a. Returns output edge times (one per surviving clk rising edge)."""
    ev = sorted([(t + dA, 0) for t in in_edges] + [(t + dD, 1) for t in in_edges])
    lvl = [0, 0]
    clk = []        # (time, level) after each change
    cur = 0
    for t, w in ev:
        lvl[w] ^= 1
        v = lvl[0] ^ lvl[1]
        if v != cur:
            clk.append((t, v)); cur = v
    if mpw > 0:      # inertial filter: drop pulses narrower than mpw (iteratively)
        changed = True
        while changed:
            changed = False
            for j in range(len(clk) - 1):
                if clk[j + 1][0] - clk[j][0] < mpw:
                    del clk[j:j + 2]; changed = True; break
    return [t + out for t, v in clk if v == 1]


# iterate: one edge enters at t = 0 at fb; feed edges pass by pass (the ring has one edge; we simulate causally by
# generating edges one at a time through the chain of stages, carrying each stage's input history).
hist = [[] for _ in stages]
t = 0.0
fb_edges = [0.0]
for p in range(NP):
    tin = t + pre                    # this edge reaches stage 0's input (pre = NAND + 5 LUT1 + nets, both closing arcs)
    for i, (dA, dD, out) in enumerate(stages):
        hist[i].append(tin)
        outs = stage_response(hist[i], dA, dD, out, MPW)
        # the output edges produced so far; the new one is the first output edge later than every earlier one used
        used = getattr(stage_response, "used%d" % i, 0)
        if len(outs) <= used:
            # no new clock rising edge yet: could a LATER (delayed-copy) rise still come? it does in outs already
            print("%s %s x=%.2f mpw=%d: edge LOST at stage %d on pass %d (ring dead)" % (ring, k, X, MPW, i, p))
            raise SystemExit(0)
        setattr(stage_response, "used%d" % i, used + 1)
        tin = outs[used]
    t = tin                          # back at the NAND's input (z): the next pass starts (pre includes NAND + chain)
    fb_edges.append(t)
half = fb_edges[len(fb_edges) // 2:]
pass_t = (half[-1] - half[0]) / (len(half) - 1)
print("%s %s x=%.2f mpw=%d: steady pass %.0f ps, walk loop %.0f ps (period %.0f vs walk %.0f, %+.1f %%); stage dA/dD "
      "(pulse) %s" % (ring, k, X, MPW, pass_t, loop, 2 * pass_t, 2 * loop, 100 * (pass_t / loop - 1),
                      ", ".join("%.0f/%.0f (%.0f)" % (s[0], s[1], s[1] - s[0]) for s in stages)))
