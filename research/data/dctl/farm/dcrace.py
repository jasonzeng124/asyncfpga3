#!/usr/bin/env python3
"""dcrace.py WORK -- dynamic margins (one GLS dump, fid transport delays, net driver times: enable wires to each bit are
not in them) of the dc stage ulink_n_trueResult_24_dc0 (B0) and the Muller stage behind it (B1 = ..._s1), for the
orderings formal A112 names:
  LTA (measured by NO static rule): after each b rise, lt's fall precedes a's next fall. margin = t(a fall) - t(lt fall).
  H at B1 (formal's new path): B1's C falls (s1.ctl.u.h, the C's hold-loop output) -> B1's ack a1 falls -> B0's ult ->
     lt rises -> B0's latch reopens -> B1's D (= d1) moves. Prints h fall -> lt rise and h fall -> first d1 move
     (B1's bits must have closed before that move; rule H prices it statically).
  K / L at B0 are capture.py's margin_q (close - last Q move)."""
import os, sys, statistics as st, bisect
sys.path.insert(0, os.path.join(os.environ["DCTL_R"], "research/tools/itercost"))
from trace import load_vcd   # noqa: E402
W = sys.argv[1]; P = "bridge_i.udut.ulink_n_trueResult_24_"
want = {P + "dc0.b": "b", P + "dc0.a": "a", P + "dc0.lt": "lt", P + "a1": "a1", P + "s1.ctl.u.h": "h"}
ids, dq = {}, set()
for l in open(W + "/nets.map"):
    p = l.split()
    if len(p) < 2: continue
    if p[1] in want: ids[want[p[1]]] = p[0]
    if p[1].startswith(P + "d1["): dq.add(p[0])
if len(ids) < 5 or not dq: sys.exit("dcrace: nets missing: %s" % sorted(set(want.values()) - set(ids)))
ev = load_vcd(W + "/dump.vcd", keep=lambda n: n in set(ids.values()) | dq)
E = lambda k, v: sorted(t for t, x in ev.get(ids[k], []) if x == v)
nxt = lambda L, t: L[bisect.bisect_right(L, t)] if bisect.bisect_right(L, t) < len(L) else None
br, ltf, af, ltr, hf, a1f = E("b", "1"), E("lt", "0"), E("a", "0"), E("lt", "1"), E("h", "0"), E("a1", "0")
dmv = sorted(t for n in dq for t, x in ev.get(n, []))
lta = [nxt(af, t) - nxt(ltf, t - 1) for t in br if nxt(af, t) is not None and nxt(ltf, t - 1) is not None]
h_lt = [nxt(ltr, t) - t for t in hf if nxt(ltr, t) is not None]
h_d = [nxt(dmv, t) - t for t in hf if nxt(dmv, t) is not None]
h_a1 = [nxt(a1f, t) - t for t in hf if nxt(a1f, t) is not None]
f = lambda x: "min %d med %d ps (n %d)" % (min(x), st.median(x), len(x)) if x else "none"
print("LTA  (a fall - lt fall, after each b rise): %s" % f(lta))
print("H@B1 B1 C fall -> a1 fall: %s" % f(h_a1))
print("H@B1 B1 C fall -> B0 lt rise: %s" % f(h_lt))
print("H@B1 B1 C fall -> first move of B1's D (d1): %s" % f(h_d))
