#!/usr/bin/env python3
"""pulse2.py HWDIR STADIR [--corners s020,s031,meas,min,max] -- pulse.py (check P) for the fix round's ring
(research/data/twophase/ring_2p5.v; README RESULT 2), where S2's close runs through a close delay (bd_tp_mlinkc).
The open pulse of a stage whose enable opens on a waiting token is
    W   = en -> uq.EN + uq EN->Q + (the shortest close path: done -> [the close delay] -> ux / uz -> en)
    P_j = GUARD_LO * W - GUARD_HI * (j.EN -> j.Q + j.Q -> j's feedback pin)        (cells/verify/skew.py's guards)
at the worst data bit j of the stage.  The close path is a shortest walk over every arc that does not cross a
storage cell, so it takes whichever of uz's done pin or the slow-reopen line's fast fall is first.  Prints W, the
worst bit and P for S0, S1 and S2 at each corner."""
import argparse, collections, pathlib, sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import sta  # noqa: E402

P = sta.P


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("hw")
    ap.add_argument("stadir")
    ap.add_argument("--corners", default="s020,s031,meas,min,max")
    ap.add_argument("--json", default="collatz_bench_gen_routed.json")
    a = ap.parse_args()
    route = sta.Route(pathlib.Path(a.hw) / a.json)
    names = list(route.cells)
    worst_all = None
    for cor in a.corners.split(","):
        E, ndiff = sta.parse(pathlib.Path(a.stadir) / ("%s.sdf" % cor))
        G, stor, back = sta.build(E, route)
        arcs = {e: {(x, z): d for x, lst in G[e].items() for z, d in lst} for e in G}
        amax = lambda x, z: max(arcs[e].get((x, z), -1) for e in arcs)
        amin = lambda x, z: min(arcs[e].get((x, z), 1e9) for e in arcs)
        R = G["rise"]
        pins_of = collections.defaultdict(set)
        for x, lst in R.items():
            pins_of[sta.cellpin(x)[0]].add(x)
            for z, _ in lst:
                pins_of[sta.cellpin(z)[0]].add(z)

        def pin(c, role):
            return [p for p in pins_of[c] if route.role(p) == role]

        def out(c):
            return sorted(p for p in pins_of[c] if sta.cellpin(p)[1].startswith("O") and p in R
                          and any(sta.cellpin(z)[0] != c for z, _ in R[p]))[0]
        line = []
        for s, nm in (("ulink_a", "S0"), ("ulink_b", "S1"), ("ulink_c", "S2")):
            uq = P + s + ".ctl.uq.odd.u"
            uq_en, uq_o = pin(uq, "EN")[0], out(uq)
            en = back[uq_en][0]
            close = min(sta.walk(G[e], stor, route, {uq_o: 0}, False, {}).get(en, 1e9) for e in G)
            W = amin(en, uq_en) + amin(uq_en, uq_o) + close
            worst = None
            for c in sorted(n for n in names if n.startswith(P + s + ".lat.")):
                if c not in pins_of:
                    continue
                e_, fb = pin(c, "EN"), pin(c, "Q")
                if not e_ or not fb:
                    continue
                q_ = out(c)
                need = amax(e_[0], q_) + amax(q_, fb[0])
                m = sta.GUARD_LO * W - sta.GUARD_HI * need
                if worst is None or m < worst[0]:
                    worst = (m, c.replace(P, ""), need)
            line.append("%s W %d need %d (%s) P %+d" % (nm, W, worst[2], worst[1], worst[0]))
            if worst_all is None or worst[0] < worst_all[0]:
                worst_all = (worst[0], cor, nm)
        print("%-5s %s   (rise != fall arcs: %d)" % (cor, " | ".join(line), ndiff))
    print("worst P %+d ps (%s %s)" % (int(worst_all[0]), worst_all[1], worst_all[2]))


if __name__ == "__main__":
    main()
