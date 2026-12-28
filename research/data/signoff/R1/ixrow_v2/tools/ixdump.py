#!/usr/bin/env python3
"""ixdump.py TREE CORNER_SDF LABEL [--guard-frac 0.03 --guard-floor 50]

Dump rule_i_cross's legs for one controller LABEL (e.g. bridge_i.udut.ulink_n73_folink.ctl.u.u) on a corner SDF
(corner_audit's rule_<band>/soak.sdf): for every upstream stage `up` it reports the three request legs as
earliest_disturbance() takes them (every storage node crossed, every arc, with its class: chain arc, FASTFALL side
tap, FASTRISE side tap, other) and the data leg (rule I's longest walk: up -> its latch -> this latch's D), and the
same legs with polarity-consistent tables (rise: Timing.early at every node; fall: Timing.early_fall at every node),
and with those tables crossing no other link controller and no latch ("fwd": the patched rule_i_cross's walk).
Read-only: imports TREE/cells/verify/tighten.py and TREE/research/tools/corner_audit.py, changes nothing.
"""
import argparse, heapq, math, os, sys, collections


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("tree"); ap.add_argument("sdf"); ap.add_argument("label")
    ap.add_argument("--guard-frac", type=float, default=0.03)
    ap.add_argument("--guard-floor", type=int, default=50)
    ap.add_argument("--quiet-paths", action="store_true")
    a = ap.parse_args()
    sys.path.insert(0, os.path.join(a.tree, "cells/verify"))
    sys.path.insert(0, os.path.join(a.tree, "research/tools"))
    sys.argv = [sys.argv[0], a.sdf]
    import tighten as T
    import corner_audit as CA
    edges, back, stops = T.routed_graph(__import__("pathlib").Path(a.sdf))
    timing = T.Timing(edges, stops)
    ff = T.fastfall_side_arcs(edges)
    fr = T.fastrise_side_arcs(edges)

    def cls(s, d):
        if (s, d) in ff: return "FASTFALL-TAP"
        if (s, d) in fr: return "FASTRISE-TAP"
        si, di = T.pin_split(s)[0], T.pin_split(d)[0]
        if T.RE_LINK.match(di) and si == di: return "chain-lut"
        if T.RE_LINK.match(di): return "chain-in"
        return ""

    def guard(t):
        return max(int(a.guard_frac * t), a.guard_floor)

    lat_ctl = {}
    for c in stops:
        for p, _ in T.latch_enables(edges, c):
            lat_ctl.setdefault(T.pin_split(p)[0], c)
    r = CA._latch_starts(T, edges, back, stops, a.label, "bridge_i.udut.")
    if r is None:
        sys.exit("no single controller / incomplete starts for %s" % a.label)
    insts, ks, ctl, d_pins = r
    print("controller %s ; %d latch inst(s), %d D pin(s); kernel starts %d" % (ctl, len(insts), len(d_pins),
                                                                              len(ks.get("kernel", ()))))

    def table_with_pred(eds, s, longest):
        """walk() with predecessors (same semantics: stops are recorded, not expanded)."""
        best, pred = {s: 0}, {}
        if not longest:
            heap = [(0, s)]
            while heap:
                t, p = heapq.heappop(heap)
                if t > best.get(p, math.inf): continue
                if p in stops and p != s: continue
                for dst, d in eds.get(p, ()):
                    v = t + d
                    if v < best.get(dst, math.inf):
                        best[dst] = v; pred[dst] = p; heapq.heappush(heap, (v, dst))
            return best, pred
        frontier = [s]; done = {}
        while frontier:
            nxt = []
            for p in frontier:
                t = best[p]
                if done.get(p) == t: continue
                done[p] = t
                if p in stops and p != s: continue
                for dst, d in eds.get(p, ()):
                    v = t + d
                    if dst not in best or v > best[dst]:
                        best[dst] = v; pred[dst] = p; nxt.append(dst)
            frontier = nxt
        return best, pred

    def seg_path(pred, s, t):
        out = [t]
        while out[-1] != s:
            out.append(pred[out[-1]])
        return out[::-1]

    def arc_w(eds, s, d):
        return min(w for x, w in eds.get(s, ()) if x == d)

    def ed_walk(start, target, falls, mode):
        """earliest_disturbance with storage-node predecessors. mode 'any' = the shipped function (start table by
        polarity, then early_any); 'same' = polarity-consistent (start's table at every node)."""
        e_start = timing.fall_edges if falls else timing.early_edges
        e_rest = e_start if mode in ("same", "fwd") else timing.edges
        t_start = timing.early_fall if falls else timing.early
        t_rest = t_start if mode in ("same", "fwd") else timing.early_any
        best, via = {start: 0}, {}
        heap = [(0, start)]
        while heap:
            t, s = heapq.heappop(heap)
            if t > best.get(s, t): continue
            if s == target: break
            tab = (t_start if s == start else t_rest)(s)
            for pin, d in tab.items():
                at = t + d
                if pin in stops and pin != s and at < best.get(pin, math.inf) and not (
                        mode == "fwd" and pin != target and pin in fwd_skip):
                    best[pin] = at; via[pin] = s; heapq.heappush(heap, (at, pin))
        if target not in best:
            return None, []
        chain = [target]
        while chain[-1] != start:
            chain.append(via[chain[-1]])
        chain = chain[::-1]
        segs = []
        for i in range(len(chain) - 1):
            s, t_ = chain[i], chain[i + 1]
            eds = e_start if s == start else e_rest
            tab, pred = table_with_pred(eds, s, False)
            pth = seg_path(pred, s, t_)
            segs.append((s, t_, best[t_] - best[s], [(pth[j], pth[j + 1], arc_w(eds, pth[j], pth[j + 1]),
                                                       cls(pth[j], pth[j + 1])) for j in range(len(pth) - 1)]))
        return best[target], segs

    def show(title, val, segs):
        print("  %s = %s ps, %d storage crossing(s)" % (title, val, max(0, len(segs) - 1)))
        for s, t_, dt, arcs in segs:
            print("    [%s] -> [%s]  %d ps, %d arcs" % (s, t_, dt, len(arcs)))
            if a.quiet_paths:
                taps = [x for x in arcs if x[3].endswith("TAP")]
                for x in taps:
                    print("        %-70s -> %-60s %5d %s" % x)
                continue
            for x in arcs:
                print("        %-70s -> %-60s %5d %s" % x)

    fwd_skip = set(lat_ctl.values()) | {p for p in stops if T.pin_split(p)[0] in lat_ctl}   # = rule_i_cross's skip
    enables = T.latch_enables(edges, ctl)
    t_close_rel = min(d + min((w for _, w in edges.get(p, ())), default=0) for p, d in enables)
    ups = collections.defaultdict(set)
    for f in ks.get("kernel", ()):
        c = lat_ctl.get(T.pin_split(f)[0])
        if c is not None and c != ctl:
            ups[c].add(f)
    dc = T.dc_link_of(ctl)
    print("t_close_rel %d ps; dc %s; %d upstream stage(s): %s" % (t_close_rel, dc, len(ups),
                                                                  ", ".join(T.pin_split(u)[0] for u in sorted(ups))))
    for up, feeders in sorted(ups.items()):
        print("\n=== up %s (feeders %d)" % (up, len(feeders)))
        res = {}
        for mode in ("any", "same", "fwd"):
            b1, s1 = ed_walk(up, ctl, False, mode)
            if dc is None:
                b2, s2 = ed_walk(ctl, up, False, mode)
                b3, s3 = ed_walk(up, ctl, True, mode)
            else:
                b2 = b3 = 0; s2 = s3 = []
            res[mode] = (b1, b2, b3)
            if mode == "any":
                f1 = T.earliest_disturbance(timing, up, set(), lambda p: False, falls=False)[1].get(ctl)
                f2 = T.earliest_disturbance(timing, ctl, set(), lambda p: False, falls=False)[1].get(up) if dc is None else 0
                f3 = T.earliest_disturbance(timing, up, set(), lambda p: False, falls=True)[1].get(ctl) if dc is None else 0
                print(" -- check: tighten.earliest_disturbance gives %s / %s / %s (%s)" % (
                    f1, f2, f3, "same" if (f1, f2, f3) == (b1, b2, b3) else "DIFFERENT"))
            else:
                sk = fwd_skip if mode == "fwd" else frozenset()
                g1 = CA._reach_one_edge(timing, up, False, ctl, sk) if hasattr(CA, "_reach_one_edge") else None
                g3 = CA._reach_one_edge(timing, up, True, ctl, sk) if hasattr(CA, "_reach_one_edge") and dc is None else None
                print(" -- check: patched corner_audit._reach_one_edge(skip=%s) gives rise %s / fall %s" % (
                    "rule_i_cross's" if sk else "none", g1, g3))
            print(" -- mode %s (%s)" % (mode, {"any": "shipped earliest_disturbance", "same": "polarity-consistent tables",
                                              "fwd": "polarity-consistent, no latch / link controller crossed"}[mode]))
            show("rise leg up->ctl", b1, s1)
            if dc is None:
                show("ack leg ctl->up", b2, s2)
                show("fall leg up->ctl", b3, s3)
        # data leg
        l_up = timing.late(up)
        best = None
        for f in feeders:
            if f not in l_up: continue
            l_f = timing.late(f)
            for dp in d_pins:
                if dp not in l_f: continue
                arcw = max((w for _, w in edges.get(dp, ())), default=0)
                lw = T.loop_wire(edges, T.pin_split(dp)[0])
                v = l_up[f] + l_f[dp] + arcw + lw
                if best is None or v > best[0]:
                    best = (v, f, dp, arcw, lw, l_up[f], l_f[dp])
        if best is None:
            print("  no data arrival"); continue
        v, f, dp, arcw, lw, la, lb = best
        def back_path(tab, s, t):
            out = [t]
            while out[-1] != s:
                x = out[-1]
                cand = [q for q in back.get(x, ()) if q in tab and (q == s or q not in stops)
                        and any(d == x and tab[q] + w == tab[x] for d, w in edges.get(q, ()))]
                if not cand:
                    out.append("?"); break
                out.append(cand[0])
            return out[::-1]
        pa, pb = back_path(l_up, up, f), back_path(timing.late(f), f, dp)
        print("  data leg = %d ps: up->%s %d ps (%d arcs), latch Q->%s %d ps (%d arcs), D-pin arc %d, loop wire %d"
              % (v, f, la, len(pa) - 1, dp, lb, len(pb) - 1, arcw, lw))
        if not a.quiet_paths:
            for pth in (pa, pb):
                for j in range(len(pth) - 1):
                    if "?" in (pth[j], pth[j + 1]):
                        print("        (path not reconstructed)"); break
                    print("        %-70s -> %-60s %5d" % (pth[j], pth[j + 1], arc_w(timing.edges, pth[j], pth[j + 1])))
        g = guard(v)
        for mode, (b1, b2, b3) in res.items():
            if b1 is None or b2 is None or b3 is None:
                print("  margin [%s]: a leg has no path" % mode); continue
            tc = b1 + (b2 + b3 if dc is None else 0) + t_close_rel
            print("  margin [%s]: close %d = rise %d + ack %d + fall %d + close_rel %d ; data %d ; guard %d ; margin %d"
                  % (mode, tc, b1, b2, b3, t_close_rel, v, g, tc - v - g))


if __name__ == "__main__":
    main()
