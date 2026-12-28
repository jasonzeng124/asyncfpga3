#!/usr/bin/env python3
"""v341d_census.py TREE XRAY_SDF ROUTED_JSON CORNER WORKDIR -- rule F and rule F' rows of one route at one sign-off corner
(signoff_audit.install_twin: shortest walks and must-be-later reads on the corner's MIN arcs, longest on MAX; guards 0, as
the sign-off), t_back by four walks on the SAME graph (TREE = the v341d tree: tighten.shortest_to_pol is v341d's):
  H   HEAD: shortest_to (polarity-blind)
  P   polf: polf_rule_f_polarity.patch's walk (md5 b4472d82; elem_arc on chain-forced delay elements only; copied below)
  VL  v341d with elem_arc on LUT hops only (input A1-A6 -> O5 / O6) and forced elements (A124's literal wording)
  V   v341d: elem_arc on EVERY cell hop (the patch)
F rows (FASTFALL lines, tail FALL -> src RISE) and F' rows (FASTRISE lines, tail RISE -> src FALL).  Also: the rows with
find_chains' dict reversed (part (1): must be identical), and the SDF's count of escaped backslashes (part (3) can move a
row only where an SDF name holds one: the old and new unescape differ only on '\\\\').
Output (stdout), one TSV row per line:
  F  corner base links t_flush t_exit tbH tbP tbVL tbV mH mP mVL mV statusV
  F' corner base links t_fill t_exit tbH tbP tbVL tbV mH mP mVL mV statusV   (statusV: ok | VIOL | NA:<why> | NOPATH)
and '# meta' lines (unate arcs, escaped backslashes, chains-order check, seconds).  V341D_OLD_UNESCAPE=1: part (3)
off (tighten.unescape as at HEAD), so (3) alone = H here vs H without it."""
import sys, os, pathlib, heapq, time
t0 = time.time()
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
OLDU = os.environ.get("V341D_OLD_UNESCAPE") == "1"     # part (3) off: tighten's unescape as at HEAD (every backslash dropped)
if OLDU:
    T.unescape = lambda s: s.replace("\\", "")
T.req_guard = lambda p, t: 0 + T.SLACK          # the sign-off: guards 0 (corner_audit worker, a_frac = a_min = 0)
nbs = open(xsdf).read().count("\\\\")
edges, _, _, _ = T.parse_sdf(mx)
dead, jp = T.false_arcs(edges)
T.prune_dead(edges, dead)
back = T.back_map(edges)
stops = T.storage_nodes(edges)
timing = T.Timing(edges, stops)
chains = T.find_chains(edges)
unate = T.arc_unateness()
V = T.shortest_to_pol


def polf_walk(edges, back, start, start_rise, target, target_rise, unate, limit=400000, sides=None, lut_only=None):
    """polf's shortest_to_pol (polf_rule_f_polarity.patch, b4472d82), verbatim but for two switches: a limit raises
    T.WalkLimit (as v341d's), and lut_only=True charges elem_arc on LUT hops too (the VL variant)."""
    fall_only, rise_only = sides or (T.fastfall_side_arcs(edges), T.fastrise_side_arcs(edges))
    forced = {}
    for _, d in fall_only:
        forced[T.pin_split(d)[0]] = True
    for _, d in rise_only:
        forced[T.pin_split(d)[0]] = False
    emin = {}

    def elem_arc(inst, out):
        r = emin.get(out)
        if r is None:
            r = emin[out] = min(T.arc_later(p, out, w) for p in back.get(out, ()) if T.pin_split(p)[0] == inst
                                for x, w in edges.get(p, ()) if x == out)
        return r
    best, heap, n = {(start, start_rise): 0}, [(0, start, start_rise)], 0
    while heap:
        t, pin, r = heapq.heappop(heap)
        if pin == target and r == target_rise:
            return t
        if t > best.get((pin, r), t):
            continue
        n += 1
        if n > limit:
            raise T.WalkLimit(f"{limit} expansions")
        inst = T.pin_split(pin)[0]
        skip = fall_only if r else rise_only
        cell_in = not T.is_output(pin)
        for dst, d in edges.get(pin, ()):
            if (pin, dst) in skip:
                continue
            through = cell_in and T.is_output(dst) and T.pin_split(dst)[0] == inst
            if through:
                u = unate.get((pin, dst))
                outs = (r,) if u == 1 else (not r,) if u == -1 else (r, not r)
            else:
                outs = (r,)
            w = T.arc_later(pin, dst, d)
            lut = lut_only and through and T.pin_split(pin)[1][:1] == "A" and T.pin_split(dst)[1] in ("O5", "O6")
            for r2 in outs:
                v = t + (elem_arc(inst, dst) if through and (forced.get(inst) is r2 or lut) else w)
                k = (dst, r2)
                if k not in best or v < best[k]:
                    best[k] = v
                    heapq.heappush(heap, (v, dst, r2))
    return None


REC = {}


def rec_walk(edges_, back_, tail, sr, src, tr, unate_, limit=400000, sides=None):
    out = {}
    for name, fn in (("H", lambda: T.shortest_to(edges_, tail, src)),
                     ("P", lambda: polf_walk(edges_, back_, tail, sr, src, tr, unate_, limit, sides)),
                     ("VL", lambda: polf_walk(edges_, back_, tail, sr, src, tr, unate_, limit, sides, lut_only=True)),
                     ("V", lambda: V(edges_, back_, tail, sr, src, tr, unate_, limit, sides))):
        try:
            out[name] = fn()
        except T.WalkLimit:
            out[name] = "LIMIT"
    REC[(tail, src, sr)] = out
    if out["V"] == "LIMIT":
        raise T.WalkLimit("limit")
    return out["V"]


T.shortest_to_pol = rec_walk
rows = {"F": T.audit_fastfall(edges, back, chains, timing, unate), "F'": T.audit_fastrise(edges, back, chains, timing, unate)}
T.shortest_to_pol = V
rev = dict(reversed(list(chains.items())))
same = (T.audit_fastfall(edges, back, rev, timing, unate) == rows["F"]
        and T.audit_fastrise(edges, back, rev, timing, unate) == rows["F'"])
ff, fr = T.fastfall_side_arcs(edges), T.fastrise_side_arcs(edges)
f = lambda x: "NA" if x is None else str(x) if isinstance(x, str) else str(int(x))
print(f"# meta corner={corner} old_unescape={OLDU} unate_arcs={len(unate)} escaped_backslashes={nbs} chains_reversed_same={same} "
      f"pins={len(set(edges) | set(back))}")
for kind, rr in rows.items():
    rise = kind == "F'"
    side = fr if rise else ff
    for base, n, t_fill, t_reuse, guard, margin in rr:
        if margin is None:
            st = "NOPATH" if t_fill == T.NO_PATH_BACK else "NA:" + str(t_fill).replace(" ", "_")
            print("\t".join([kind, corner, base, str(n), "NA", "NA", "NA", "NA", "NA", "NA", "NA", "NA", "NA", "NA", st]))
            continue
        links = chains.get(base, [])
        head, tail = T.chain_endpoints(edges, back, links)
        src = next(s for s, d in side if T.RE_LINK.match(T.pin_split(d)[0]).group("base") == base)
        w = REC[(tail, src, rise)]
        t_exit = t_reuse - w["V"]
        m = {k: (None if not isinstance(v, int) else t_exit + v - t_fill - guard) for k, v in w.items()}
        st = "ok" if margin >= 0 else "VIOL"
        print("\t".join([kind, corner, base, str(n), str(t_fill), str(t_exit)] + [f(w[k]) for k in ("H", "P", "VL", "V")]
                        + [f(m[k]) for k in ("H", "P", "VL", "V")] + [st]))
print(f"# meta seconds={time.time() - t0:.0f}")
