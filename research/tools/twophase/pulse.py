#!/usr/bin/env python3
"""pulse.py HWDIR STADIR [--corners min,meas,max] -- check P: the width of a Mousetrap stage's OPEN pulse against what
its latches need, per stage, from the route's SDF at each corner (the corner SDFs sta.py wrote into STADIR).

Why (research/data/twophase/README.md, hard part 1).  When a token reaches a stage that is still closed, the stage
opens (its enable rises on the successor's acknowledge) and shuts again one request-latch later: en rises at uz's output,
reaches the request latch uq's EN pin, uq passes the waiting request (EN -> Q), done reaches uz's done pin and uz falls.
That pulse is the narrowest legal pulse on an enable (the GLS runt monitor saw it on S2 every iteration, 859-3471 ps).
Every data latch of the stage sees the same pulse (both edges on the one enable wire), so it is wide enough iff, at every
bit j, EN -> Q plus the bit's own feedback wire fits inside it:
    W   = en -> uq.EN + uq EN->Q + done -> uz (its done pin; the close never waits for the slow-reopen line) + uz
    P_j = GUARD_LO * W - GUARD_HI * (j.EN -> j.Q + j.Q -> j's feedback pin)          (cells/verify/skew.py's guards)
W: shortest over rise / fall arcs; the bit's side: the longer.  Prints the worst bit per stage and corner."""
import argparse, collections, pathlib, re, sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import sta  # noqa: E402

P = sta.P


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("hw")
    ap.add_argument("stadir")
    ap.add_argument("--corners", default="min,meas,max")
    ap.add_argument("--json", default="collatz_bench_gen_routed.json")
    a = ap.parse_args()
    route = sta.Route(pathlib.Path(a.hw) / a.json)
    names = list(route.cells)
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
        for s in ("ulink_a", "ulink_b", "ulink_c"):
            uq = P + s + ".ctl.uq.odd.u"
            uz = P + s + ".ctl.slow_reopen.uz"
            if uz not in route.cells:
                uz = P + s + ".ctl.ux"
            uq_en, uq_o = pin(uq, "EN")[0], out(uq)
            en = back[uq_en][0]
            uz_done = [p for p in pins_of[uz] if route.logical.get(sta.cellpin(p)) == ("I1" if uz.endswith(".uz") else "I0")][0]
            W = amin(en, uq_en) + amin(uq_en, uq_o) + amin(uq_o, uz_done) + amin(uz_done, en)
            worst = None
            for c in sorted(n for n in names if n.startswith(P + s + ".lat.")):
                if c not in pins_of:
                    continue
                e_, q_, fb = pin(c, "EN"), out(c), pin(c, "Q")
                if not e_ or not fb:
                    continue
                need = amax(e_[0], q_) + amax(q_, fb[0])
                m = sta.GUARD_LO * W - sta.GUARD_HI * need
                if worst is None or m < worst[0]:
                    worst = (m, c.replace(P, ""), need)
            line.append("%s W %d need %d (%s) P %+d" % ({"ulink_a": "S0", "ulink_b": "S1", "ulink_c": "S2"}[s],
                                                       W, worst[2], worst[1], worst[0]))
        print("%-5s %s   (rise != fall arcs: %d)" % (cor, " | ".join(line), ndiff))


if __name__ == "__main__":
    main()
