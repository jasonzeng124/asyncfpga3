#!/usr/bin/env python3
"""frdiag.py TREE XRAY_SDF ROUTED_JSON CORNER WORKDIR -- premise P3 of the polarity-aware walk (ARGUMENT.md): every
FASTRISE line is FILLED (every element high) before its input can fall again.  The mirror of rule F, per FASTRISE line:
  t_fill  = every element's latest rise (OR: min over its candidates, LATE arcs; the head from late(src)), and the
            ripple-in-flight term max(ripple_in) - min(tap_in) (an element whose chain input is still low when the tap's
            fall arrives passes the fall in one hop)
  t_reuse = t_exit_R (timing.early(src)[tail]: the tail's earliest rise, by its tap) + t_back_RF (shortest_to_pol from the
            tail's RISE to the input's next FALL)
  margin  = t_reuse - t_fill (guard 0, the sign-off).  Also the polarity-BLIND t_back (shortest_to) for comparison.
Same graph and twin as fdiag.py (sign-off: shortest walks MIN, longest MAX).  Diagnostic only: not a rule of the patch."""
import sys, os, pathlib
from collections import defaultdict
tree, xsdf, rjson, corner, wd = sys.argv[1:6]
tree = pathlib.Path(tree).resolve(); wd = pathlib.Path(wd); wd.mkdir(parents=True, exist_ok=True)
sys.path.insert(0, str(tree / "research/tools")); sys.path.insert(0, str(tree / "cells/verify"))
import signoff_audit as SA
lo, hi = SA.CORNERS[corner]
mn, mx = wd / f"{corner}_min.sdf", wd / f"{corner}_max.sdf"
if not mx.exists():
    SA.write_corner(xsdf, mn, lo, lo); SA.write_corner(xsdf, mx, hi, hi)
j = wd / f"{corner}_max_routed.json"
if not j.exists():
    os.symlink(os.path.abspath(rjson), j)
sys.argv = [sys.argv[0], str(mx)]
os.environ.pop("CA_FAST", None)
import skew
import tighten as T
import corner_audit as CA
SA.install_twin(T, skew, CA, str(mn), str(mx), False)
edges, _, _, _ = T.parse_sdf(mx)
dead, jp = T.false_arcs(edges)
T.prune_dead(edges, dead)
back = T.back_map(edges)
stops = T.storage_nodes(edges)
timing = T.Timing(edges, stops)
chains = T.find_chains(edges)
unate = T.arc_unateness()
ff, fr = T.fastfall_side_arcs(edges), T.fastrise_side_arcs(edges)
side_by_base = defaultdict(list)
for (s, d) in fr:
    side_by_base[T.RE_LINK.match(T.pin_split(d)[0]).group("base")].append((s, d))
arc_of = lambda a, b: max((d for x, d in edges.get(a, ()) if x == b), default=None)
inputs_of, output_of = T.link_pins(edges, back)
print("#corner\tbase\tlinks\tt_fill\tt_exit_R\tt_back_RF_pol\tt_back_blind\tmargin_pol\tmargin_blind")
for base in sorted(side_by_base):
    links = chains.get(base, [])
    head, tail = T.chain_endpoints(edges, back, links)
    srcs = {s for s, _ in side_by_base[base]}
    if len(srcs) != 1 or head is None or tail is None:
        print(f"{corner}\t{base}\t{len(links)}\tNA_taps_from_{len(srcs)}_nets"); continue
    src = next(iter(srcs)); late = timing.late(src)
    rise = prev = None; t_fill = 0
    for i, inst in enumerate(links):
        ins = inputs_of.get(inst, ()); out = output_of.get(inst)
        if out is None or not ins:
            rise = None; break
        cand, ripple_in, tap_in = [], [], []
        for ip in ins:
            arc = arc_of(ip, out)
            if arc is None: continue
            for sp in back.get(ip, ()):
                if i > 0 and sp == prev:
                    ripple_in.append(rise + (arc_of(sp, ip) or 0)); cand.append(ripple_in[-1] + arc)
                elif sp == src:
                    d_tap = arc_of(sp, ip) or 0
                    tap_in.append(T.arc_later(sp, ip, d_tap)); cand.append(d_tap + arc)
                elif i == 0 and ip in late:
                    cand.append(late[ip] + arc)
        if not cand:
            rise = None; break
        if ripple_in and tap_in:
            t_fill = max(t_fill, max(ripple_in) - min(tap_in))
        rise, prev = min(cand), out
        t_fill = max(t_fill, rise)
    t_exit = timing.early(src).get(tail)
    if rise is None or t_exit is None:
        print(f"{corner}\t{base}\t{len(links)}\tNA_not_traceable"); continue
    tb = T.shortest_to_pol(edges, back, tail, True, src, False, unate, sides=(ff, fr))
    tbb = T.shortest_to(edges, tail, src)
    f = lambda x: "NA" if x is None else str(int(x))
    print("\t".join([corner, base, str(len(links)), f(t_fill), f(t_exit), f(tb), f(tbb),
                     f(None if tb is None else t_exit + tb - t_fill), f(None if tbb is None else t_exit + tbb - t_fill)]))
