#!/usr/bin/env python3
"""signoff_audit.py ROUTE_DIR --out DIR [--corners slow,fast] [--xray SDF] [--today DIR:BAND ...] -- the corner
sign-off of one route: every constraint corner_audit.py measures, at each prjxray corner, with each leg taken at the
side of the corner it is on (research/data/signoff/SIGNOFF.md; PROGRAM 2026-12-22 22:47 point 1, 23:16 item 4).

THE ASSIGNMENT (decided 2026-12-22 23:45Z): at each corner (SLOW, FAST) the path that must be LATER is taken at the
corner's MIN, the path that must be EARLIER at its MAX -- by SIDE, not by cell class. The audits already say which leg
is which: every must-be-later leg is a SHORTEST walk (a lower bound on the request, the close, the disturbance) and
every must-be-earlier leg a LONGEST walk (an upper bound on the data, the select). So this mode changes no rule: it
gives the shortest walks the MIN arcs and the longest walks the MAX arcs, in every walk implementation the audits use
(tighten.walk / shortest_to and the Timing tables, skew.walk and its compiled loop, corner_audit.walk_floor), with the
storage crossings' arcs (skew's binc) the same way. A delay line on the must-be-earlier side of a constraint (rule F's
flush, an E row's fork-out line on the select side) is therefore at MAX there and at MIN wherever it is a request.
The residual guards are 0 (GUARD_LO = GUARD_HI = 1, req_guard 0): the MIN / MAX spread of the corner is the derate.

Three numbers per constraint and corner (coordinator 2026-12-23, audit Q17; audit decides which is the rule):
  (a) no CRPR: the worst-case direction on every arc, shared ones included;
  (b) CRPR: a segment both legs share takes ONE value. Computed EXACTLY where the audit's own walks expose both
      measured paths: rule E (skew.py's divergence point X: the replayed predecessor chains of the two walks; credit =
      sum over the shared arcs of MAX - MIN), tighten.check() rows (rule A / B: both legs from one start, paths from a
      predecessor-tracking replay of the same walks), rule J (arb_fork's shared-route estimate c, taken at MIN on the
      early leg and MAX on the late: an ESTIMATE, arb_fork's own). Every other row gets credit 0 (pessimistic) and is
      marked "nocrpr". prjxray gives ONE arc per net sink, so a net's trunk shared by two sinks cannot be split: the
      pessimistic split (no credit) is taken at every net fanout, and rows whose legs diverge at a fanout say so.
  (c) CRPR + one value per element TYPE per corner (no across-instance range): every cell arc (IOPATH) of the die at
      one value in [MIN, MAX], every interconnect arc at one value; both legs see the same values, so a shared segment
      cancels. The margin is concave in each value (a minimum of sums against a maximum of sums), so its worst case
      is at a vertex: the four runs {cells MIN, MAX} x {wires MIN, MAX}, no guards; (c) is the worst of the four.
Rows the verdict marks superseded (corner_audit.SUPERSEDED) are reported, not gated.

Needs the prjxray SDF with all four values: cells/gls/fid/xray_delay.py writes FAST_MIN:SLOW_MIN:SLOW_MAX and, with
the FAST_MAX patch, "/* FAST_MAX n */" after each arc (--xray names it if it is not ROUTE_DIR/pnr/soak_xray.sdf).
Writes DIR/<corner>.tsv (one row per constraint: a, b, credit, c, the four vertices, today's margins if --today) and
DIR/summary.txt. The environment is the caller's (the shipped flow's BD_* / CA_* knobs, as corner_audit reads them);
CA_FAST is not used here (every run is a fresh process)."""
import argparse, collections, json, os, pathlib, re, subprocess, sys

HERE = pathlib.Path(__file__).resolve().parent
REPO = HERE.parent.parent
VERIFY = REPO / "cells" / "verify"
COLS = {"fmin": 0, "smin": 1, "smax": 2}          # positions in the xray triple; fmax is the comment
CORNERS = {"slow": ("smin", "smax"), "fast": ("fmin", "fmax")}
RE_ARC = re.compile(r"\((INTERCONNECT|IOPATH)\s")
RE_TRI = re.compile(r"\((-?\d+):(-?\d+):(-?\d+)\)")
RE_FMAX = re.compile(r"/\* FAST_MAX (-?\d+) \*/")


def write_corner(xsdf, out, io_col, ic_col):
    """xsdf -> out with every IOPATH triple at io_col and every INTERCONNECT triple at ic_col (v:v:v), the comment
    dropped; SETUPHOLD and anything else kept as written (the RAM windows are single-valued in xray_delay)."""
    n = collections.Counter()
    with open(out, "w") as f:
        for ln in open(xsdf):
            m = RE_ARC.search(ln)
            if m:
                col = io_col if m.group(1) == "IOPATH" else ic_col
                if col == "fmax":
                    mf = RE_FMAX.search(ln)
                    if mf:
                        v = int(mf.group(1))
                    else:       # an arc xray_delay kept at nextpnr's one number (v:v:v): FAST_MAX is that number too
                        tri = set(RE_TRI.search(ln).groups()) if RE_TRI.search(ln) else set()
                        if len(tri) != 1:
                            sys.exit("signoff_audit: %s has no FAST_MAX comment on: %s (xray_delay.py's FAST_MAX "
                                     "patch)" % (xsdf, ln.strip()[:120]))
                        v = int(tri.pop())
                        n["kept_" + m.group(1)] += 1
                    ln = RE_TRI.sub("(%d:%d:%d)" % (v, v, v), ln)
                else:
                    ln = RE_TRI.sub(lambda t: "(%s:%s:%s)" % ((t.group(COLS[col] + 1),) * 3), ln)
                ln = RE_FMAX.sub("", ln)
                n[m.group(1)] += 1
            f.write(ln)
    return n


RE_RAMCO = re.compile(r"\(IOPATH CLK(?:ARDCLK|BWRCLK) DO\w*\s+\((-?\d+):")


def ram_tco(sdf):
    """the RAMs' clock-to-out in a corner SDF written by write_corner (v:v:v): the largest CLK -> DO arc, or None
    (no RAMB18E1). Rule C compares the ack line with tighten.T_CO, a CONSTANT (2454 ps, SLOW_MAX); the sign-off reads
    it at the corner's side instead (FAST_MAX 1098 at the fast corner), as every walked arc is."""
    v = [int(m.group(1)) for m in map(RE_RAMCO.search, open(sdf)) if m]
    return max(v) if v else None


# ------------------------------------------------------------------ the child: one audit run in a fresh process
CR = {"E": {}, "check": [], "miss": 0, "twins": 0}


def install_twin(T, skew, CA, min_sdf, max_sdf, apply_check_crpr, net_credit=None):
    """Shortest walks on MIN arcs, longest on MAX arcs (see the docstring); CRPR captured for E and check() rows."""
    WMIN, WMAX = {}, {}
    for path, W in ((min_sdf, WMIN), (max_sdf, WMAX)):
        e, _, _, _ = T.parse_sdf(pathlib.Path(path))
        for s, lst in e.items():
            for d, w in lst:
                W[(s, d)] = min(w, W.get((s, d), w))
    twins, base_of = {}, {}

    def wmin(s, d, w):
        m = WMIN.get((s, d))
        if m is None:
            CR["miss"] += 1
            return w
        M = WMAX.get((s, d))
        return m if (M is None or M == w or M == 0) else int(round(w * m / M))

    def twin(obj, longest, incoming=False):
        if longest:
            return base_of.get(id(obj), obj)
        if id(obj) in base_of:
            return obj
        k = (id(obj), incoming)
        t = twins.get(k)
        if t is not None and t[0] is obj and t[2] == len(obj):
            return t[1]
        if incoming:     # binc {pin: [(src, w)]}
            new = {d: [(s, wmin(s, d, w)) for s, w in lst] for d, lst in obj.items()}
        else:
            new = {s: [(d, wmin(s, d, w)) for d, w in lst] for s, lst in obj.items()}
        twins[k] = (obj, new, len(obj))
        base_of[id(new)] = obj
        CR["twins"] += 1
        return new

    o_walk, o_short = T.walk, T.shortest_to
    T.walk = lambda edges, start, stops, longest, confine=None: o_walk(twin(edges, longest), start, stops, longest,
                                                                        confine)
    T.shortest_to = lambda edges, start, target, limit=200000: o_short(twin(edges, False), start, target, limit)
    o_skw = skew.walk

    def skw(walked_edges, stops, binc, feed, launch, longest, *a, **k):
        return o_skw(twin(walked_edges, longest), stops, twin(binc, longest, True), feed, launch, longest, *a, **k)
    skew.walk = skw
    C = getattr(skew, "_WALKC", None)
    if C is not None:
        class Proxy:
            def walk(self, *a):
                a = list(a)
                a[0] = twin(a[0], a[7])
                a[2] = twin(a[2], a[7], True)
                return C.walk(*a)
        skew._WALKC = Proxy()
    o_wf = CA.walk_floor

    def wf(skew_, walked_edges, stops, binc, feed, launch, longest, *a, **k):
        return o_wf(skew_, twin(walked_edges, longest), stops, twin(binc, longest, True), feed, launch, longest,
                    *a, **k)
    CA.walk_floor = wf

    def credit(path):       # [(level, node)...] of the shared prefix -> sum of MAX - MIN over its arcs
        c = 0
        for (_, a), (_, b) in zip(path, path[1:]):
            c += WMAX.get((a, b), 0) - WMIN.get((a, b), WMAX.get((a, b), 0))
        return c

    def tmin(path):
        return sum(WMIN.get((a, b), 0) for (_, a), (_, b) in zip(path, path[1:]))

    # rule E: divergence() replays both walks' predecessor chains (path_to twice) and reads X's arrival (level_item)
    last = []
    o_pt, o_li = skew.path_to, skew.level_item

    def pt(pred_out, level, node):
        r = o_pt(pred_out, level, node)
        last.append(r)
        del last[:-2]
        return r

    def li(levels, k, pin):
        r = o_li(levels, k, pin)
        if len(last) == 2 and last[0] and last[1]:
            pr, ps = last
            n = 0
            for x, y in zip(pr, ps):
                if x != y:
                    break
                n += 1
            if n and tuple(pr[n - 1]) == (k, pin):
                CR["E"][(pr[0][1], pr[-1][1], ps[-1][1])] = (credit(pr[:n]), n, tmin(pr[:n]), pin,
                                                             pr[n][1] if len(pr) > n else None,
                                                             ps[n][1] if len(ps) > n else None)
        return r
    skew.path_to, skew.level_item = pt, li

    # tighten.check(): both legs from one start s; replay the two walks with predecessors (same arcs, same rule)
    o_check = T.check

    def pwalk(edges, start, stops, longest, confine):
        prefixes = None if confine is None else ((confine,) if isinstance(confine, str) else confine)
        best, pred, frontier, passes = {start: 0}, {start: None}, [start], 0
        while frontier:
            passes += 1
            if passes > len(edges) + 1:
                raise RuntimeError("pwalk did not settle")
            nxt = []
            for pin in frontier:
                t = best[pin]
                for dst, d in edges.get(pin, ()):
                    if prefixes is not None:
                        i = T.pin_split(dst)[0]
                        if not any(i == p or i.startswith(p + ".") for p in prefixes):
                            continue
                    v = t + d
                    if dst not in best or (v > best[dst] if longest else v < best[dst]):
                        best[dst], pred[dst] = v, pin
                        if dst not in stops:
                            nxt.append(dst)
            frontier = nxt
        return best, pred

    def chain(pred, pin):
        out, seen = [], set()
        while pin is not None and pin not in seen:
            seen.add(pin)
            out.append((0, pin))
            pin = pred.get(pin)
        return out[::-1]

    def check(timing, srcs, late_pins, early_pin, guard_of, confine=None):
        res = o_check(timing, srcs, late_pins, early_pin, guard_of, confine)
        if res is None:
            return res
        margin, g, t_e, t_l, p, s = res
        try:
            _, pe = pwalk(twin(timing.early_edges, False), s, timing.stops, False, confine)
            _, pl = pwalk(timing.edges, s, timing.stops, True, confine)
            a, b = chain(pe, early_pin), chain(pl, p)
            n = 0
            for x, y in zip(a, b):
                if x != y:
                    break
                n += 1
            c = credit(a[:n]) if n > 1 else 0
            x_, nr, ns = (a[n - 1][1] if n else None, a[n][1] if len(a) > n else None,
                          b[n][1] if len(b) > n else None)
        except Exception as e:      # noqa: BLE001 -- a replay that fails gives no credit (pessimistic)
            c, n, x_, nr, ns = 0, -1, None, None, None
        cn = (net_credit or {}).get("%s|%s|%s" % (x_, nr, ns), 0)
        CR["check"].append((s, early_pin, p, int(margin), c, n, x_, nr, ns, cn))
        if apply_check_crpr and (c or cn):
            return (margin + c + cn,) + tuple(res[1:])
        return res
    T.check = check


def child(spec):
    sys.path.insert(0, str(VERIFY))
    sys.path.insert(0, str(HERE))
    sys.argv = [sys.argv[0], spec["sdf"]] + [x for o in spec.get("osc", []) for x in ("--osc", o)]
    os.environ.pop("CA_FAST", None)
    import skew                                   # noqa: F401  (imports tighten with this argv, as worker does)
    import tighten as T
    import corner_audit as CA
    # a plain run (one SDF) is corner_audit's own base run, CA_FAST's memo included (its outputs are byte-identical to
    # the plain path: research/tools/auto/ca_fast_e2e.sh); a twin run is NOT memoized: ca_fast keys walks by the
    # graph's topology and would hand a MAX table to a MIN walk of the same topology
    CA.FAST = not spec.get("twin")
    if "t_co" in spec:                  # rule C's clock-to-out at this run's side of the corner (ram_tco)
        T.T_CO = spec["t_co"]
    if "ram_guard" in spec:             # rule B's residual guard (BD_RAM_GUARD_PS): 0 in the sign-off, as every guard
        T.RAM_GUARD = spec["ram_guard"]
    if spec.get("twin"):
        install_twin(T, skew, CA, spec["min_sdf"], spec["sdf"], spec.get("apply_check_crpr", False),
                     spec.get("net_credit"))
    wspec = {"a_frac": spec["a_frac"], "a_min": spec["a_min"], "glo": spec["glo"], "ghi": spec["ghi"],
             "drop_const": True, "rule_a_link": True, "osc": spec.get("osc", []), "cut": [], "drop": [],
             "prefix": spec["prefix"], "keep_logs": True}
    out = CA.worker(pathlib.Path(spec["sdf"]), wspec)
    r = {"cons": out["constraints"], "rc": [out.get("tighten_rc"), out.get("skew_rc"), out.get("arb_rc")],
         "arb_log": out.get("arb_log", ""),
         "crpr_E": [[k[0], k[1], k[2], v[0], v[1], v[2], v[3], v[4], v[5]] for k, v in CR["E"].items()],
         "crpr_check": CR["check"], "miss": CR["miss"], "twins": CR["twins"],
         # without keep/gates.patch corner_audit has no SUPERSEDED / GATE_ONLY: the sets that patch defines
         "superseded": sorted(getattr(CA, "SUPERSEDED", {"D": 0, "a": 0, "j": 0})),
         "gate_rules": sorted(set(CA.SIZED_RULES) | set(getattr(CA, "GATE_ONLY", {"J", "Ch"})))}
    for k in ("tighten_log", "skew_log"):
        (pathlib.Path(spec["log"]) / (k + ".txt")).write_text(out.get(k, ""))
    (pathlib.Path(spec["log"]) / "arb_log.txt").write_text(out.get("arb_log", ""))
    return r


def run(spec):
    os.makedirs(spec["log"], exist_ok=True)
    cache = pathlib.Path(spec["log"]) / "result.json"
    if cache.exists():                  # the same spec, already run (a resumed or re-cut invocation)
        c = json.loads(cache.read_text())
        if c.get("spec") == spec and (c.get("code") == CODE or REUSE):
            return c["r"]
    r = subprocess.run([sys.executable, __file__, "--_run", json.dumps(spec)], stdout=subprocess.PIPE,
                       stderr=subprocess.PIPE, text=True, env={k: v for k, v in os.environ.items() if k != "CA_FAST"})
    if r.returncode != 0:
        sys.exit("signoff_audit: run %s failed:\n%s" % (spec["log"], r.stderr[-3000:]))
    out = json.loads(r.stdout.strip().splitlines()[-1])
    cache.write_text(json.dumps({"spec": spec, "code": CODE, "r": out}))
    return out


def _code_id():
    """the audits' code this result depends on (corner_audit, tighten, skew, arb_fork and this file), by content"""
    import hashlib
    h = hashlib.md5()
    for f in (HERE / "corner_audit.py", VERIFY / "tighten.py", VERIFY / "skew.py", VERIFY / "arb_fork.py",
              pathlib.Path(__file__).resolve()):
        h.update(f.read_bytes())
    return h.hexdigest()[:16]


CODE = _code_id()
REUSE = False       # --reuse-runs: a cached run is taken whatever code made it (the caller vouches for the audits)


RE_ARB = re.compile(r"^  (?:ok      |VIOLATED) (\S+) client (\d+): A0 late (-?\d+) ps, grant early (-?\d+) ps, "
                    r"shared (-?\d+) ps")


def arb_rows(log):
    return {"J %s c%s" % (m.group(1), m.group(2)): (int(m.group(3)), int(m.group(4)), int(m.group(5)))
            for m in map(RE_ARB.match, log.splitlines()) if m}


def main():
    if len(sys.argv) > 2 and sys.argv[1] == "--_run":
        r = child(json.loads(sys.argv[2]))
        sys.stdout.write("\n" + json.dumps(r) + "\n")
        return 0
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("route_dir", type=pathlib.Path)
    ap.add_argument("--out", type=pathlib.Path, required=True)
    ap.add_argument("--corners", default="slow,fast")
    ap.add_argument("--xray", type=pathlib.Path, help="the four-value prjxray SDF (default ROUTE_DIR/pnr/soak_xray.sdf)")
    ap.add_argument("--prefix", default="bridge_i.udut.")
    ap.add_argument("--osc", action="append", default=[])
    ap.add_argument("--today", action="append", default=[],
                    help="DIR:BAND -- a corner_audit --out DIR (its soak.sdf, today's rule) whose rows are re-read "
                         "with today's guards for the comparison column (repeatable)")
    ap.add_argument("--today-guards", default="0.90,1.10,0.03,50", help="glo,ghi,a_frac,a_min of today's rule")
    ap.add_argument("--jobs", type=int, default=1, help="audit runs at a time (each one process)")
    ap.add_argument("--ram-guard", type=int, default=0,
                    help="rule B's residual guard in the corner runs (BD_RAM_GUARD_PS; default 0, as every guard)")
    ap.add_argument("--reuse-runs", action="store_true",
                    help="take a cached run (DIR/<corner>/<run>/result.json, same spec) even if this file changed")
    ap.add_argument("--prjxray", default=os.path.join(os.environ.get("TC", os.path.expanduser(
        "~/dev2/lib/fpgatoolchain")), "openxc7-src", "prjxray"), help="prjxray's python package dir (net split)")
    a = ap.parse_args()
    global REUSE
    REUSE = a.reuse_runs
    rd = a.route_dir.resolve()
    pnr = rd / "pnr" if (rd / "pnr").is_dir() else rd
    xsdf = a.xray or pnr / "soak_xray.sdf"
    a.out.mkdir(parents=True, exist_ok=True)
    rj = pnr / "soak_routed.json"
    base = {"a_frac": 0.0, "a_min": 0, "glo": 1.0, "ghi": 1.0, "prefix": a.prefix, "osc": a.osc}
    summary = []
    today = {}
    glo, ghi, af, am = (float(x) for x in a.today_guards.split(","))
    jobs = {}
    for td in a.today:
        d, band = td.rsplit(":", 1)
        jobs[("today", band)] = {**base, "a_frac": af, "a_min": int(am), "glo": glo, "ghi": ghi,
                                 "sdf": str(pathlib.Path(d) / "soak.sdf"), "log": str(a.out / ("today_" + band))}
    for corner in a.corners.split(","):
        lo, hi = CORNERS[corner]
        cdir = a.out / corner
        sdfs = {}
        for name, io_c, ic_c in (("min", lo, lo), ("max", hi, hi), ("cmin_wmax", lo, hi), ("cmax_wmin", hi, lo)):
            dd = cdir / name
            dd.mkdir(parents=True, exist_ok=True)
            write_corner(xsdf, dd / "soak.sdf", io_c, ic_c)
            ln = dd / "soak_routed.json"
            if ln.is_symlink() or ln.exists():
                ln.unlink()
            ln.symlink_to(rj)
            sdfs[name] = dd / "soak.sdf"
        for name in ("min", "max", "cmin_wmax", "cmax_wmin"):
            jobs[(corner, name)] = {**base, "sdf": str(sdfs[name]), "log": str(cdir / name)}
        jobs[(corner, "twin")] = {**base, "sdf": str(sdfs["max"]), "min_sdf": str(sdfs["min"]), "twin": True,
                                  "log": str(cdir / "twin")}
        for name in ("min", "max", "cmin_wmax", "cmax_wmin", "twin"):
            t = ram_tco(jobs[(corner, name)]["sdf"])      # a route with RAMs: T_CO at the side, rule B unguarded
            if t is not None:
                jobs[(corner, name)].update(t_co=t, ram_guard=a.ram_guard)
    import concurrent.futures as cf
    order = sorted(jobs, key=lambda k: (k[1] != "twin", k))       # the twin runs (no memo) are the longest
    with cf.ThreadPoolExecutor(max_workers=max(1, a.jobs)) as ex:
        done = dict(zip(order, ex.map(run, [jobs[k] for k in order])))
    for (k0, band), r in done.items():
        if k0 == "today":
            today[band] = {k: v["margin"] for k, v in r["cons"].items()}
    # CRPR inside a net: every pair of legs that leave one output pin on two different sinks (research/tools/
    # signoff_netsplit.py, xray_delay's RC tree); E rows and check() rows of every corner's twin run
    allc = set()
    for corner in a.corners.split(","):
        tw = done[(corner, "twin")]
        for e in tw["crpr_E"]:              # [launch, req pin, sel pin, credit, n, t_min, X, X's next on req, on sel]
            if e[6] and e[7] and e[8] and e[7] != e[8]:
                allc.add((e[6], e[7], e[8]))
        for c in tw["crpr_check"]:          # [s, early pin, late pin, margin, credit, n, X, next early, next late, net]
            if c[6] and c[7] and c[8] and c[7] != c[8]:
                allc.add((c[6], c[7], c[8]))
    net = {}
    (a.out / "netsplit_cands.json").write_text(json.dumps(sorted(allc)))
    if allc:
        r = subprocess.run([sys.executable, str(HERE / "signoff_netsplit.py"), str(rj),
                            str(a.out / "netsplit_cands.json"), str(a.out / "netsplit.json")],
                           stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True,
                           env={**os.environ, "PYTHONPATH": a.prjxray})
        if r.returncode != 0:
            sys.exit("signoff_audit: signoff_netsplit failed:\n" + r.stderr[-2000:])
        net = json.loads((a.out / "netsplit.json").read_text())
        summary.append(r.stdout.strip().splitlines()[-1])
    for corner in a.corners.split(","):
        lo, hi = CORNERS[corner]
        cdir = a.out / corner
        sdfs = {n: cdir / n / "soak.sdf" for n in ("min", "max")}
        res = {n: done[(corner, n)] for n in ("min", "max", "cmin_wmax", "cmax_wmin")}
        tw = done[(corner, "twin")]
        ncr = {k: v[corner] for k, v in net.items() if v.get(corner)}
        # check() rows (tighten's A / B): the capture whose margin is the row's and whose early or late pin is under the
        # row's instance; credit = its shared arcs + the net split at its divergence; none or several match: no credit
        chk = collections.defaultdict(list)
        for c in tw["crpr_check"]:
            chk[c[3]].append(c)
        sup, gate_rules = set(tw["superseded"]), set(tw["gate_rules"])
        ecr = {(l, r_, s_): (c, n, t, x, nr, ns) for l, r_, s_, c, n, t, x, nr, ns in tw["crpr_E"]}
        arb_min, arb_max = arb_rows(res["min"]["arb_log"]), arb_rows(res["max"]["arb_log"])
        keys = sorted(set(tw["cons"]) | set().union(*(set(r["cons"]) for r in res.values())))
        rows = []
        for k in keys:
            c0 = tw["cons"].get(k) or next(r["cons"][k] for r in res.values() if k in r["cons"])
            rule = c0["rule"]
            va = tw["cons"][k]["margin"] if k in tw["cons"] else None
            vb, cred, how = va, 0, "nocrpr"
            if rule == "J":
                if k in arb_min and k in arb_max:
                    (lmn, emn, cmn), (lmx, emx, cmx) = arb_min[k], arb_max[k]
                    va = emn - lmx
                    cred = cmx - cmn
                    vb, how = va + cred, "arb_fork estimate c"
                else:
                    va = vb = None
            elif rule == "E" and va is not None:
                t = c0["text"]
                me = re.search(r"req (\S+) .* sel (\S+) .* launch (\S+) tc (-?\d+)", tw["cons"][k]["text"])
                if me:
                    hit = ecr.get((me.group(3), me.group(1), me.group(2)))
                    if hit is None:
                        how = "E: legs diverge at the launch's fanout (no shared arc)" if int(me.group(4)) == 0 \
                            else "E: divergence not captured (credit 0)"
                    elif hit[2] != int(me.group(4)):
                        how = "E: tc %s != captured prefix %d (e-join / floor case; credit 0)" % (me.group(4), hit[2])
                    else:
                        cn = ncr.get("%s|%s|%s" % (hit[3], hit[4], hit[5]), 0)
                        cred, how = hit[0] + cn, "E: %d shared node(s) + net split %d ps, exact" % (hit[1], cn)
                        vb = va + cred
            elif k.split(" ", 1)[0] in ("A", "B") and va is not None:
                lab = k.split(" ", 1)[1].split(" #")[0]
                m_ = [c for c in chk.get(va, []) if c[1].startswith(lab + ".") or c[2].startswith(lab + ".")
                      or c[1].startswith(lab + "/") or c[2].startswith(lab + "/")]
                if len(m_) == 1:
                    c = m_[0]
                    cn = ncr.get("%s|%s|%s" % (c[6], c[7], c[8]), 0)
                    cred = c[4] + cn
                    vb, how = va + cred, "check(): %d shared node(s) + net split %d ps, exact" % (c[5], cn)
                else:
                    how = "check(): %d capture(s) match the row (credit 0)" % len(m_)
            vert = {n: (r["cons"][k]["margin"] if k in r["cons"] else None) for n, r in res.items()}
            vv = [v for v in vert.values() if v is not None]
            vc = min(vv) if vv else None
            wv = min((n for n in vert if vert[n] is not None), key=lambda n: vert[n]) if vv else ""
            status = "superseded" if rule in sup else "gate" if rule in gate_rules else "other"
            rows.append((k, rule, status, va, vb, cred, how, vc, wv, vert, {b: today[b].get(k) for b in today},
                         (tw["cons"].get(k) or c0).get("knob")))
        with open(a.out / ("%s.tsv" % corner), "w") as f:
            f.write("key\trule\tstatus\ta_nocrpr\tb_crpr\tcrpr_credit\tcrpr_how\tc_onevalue\tc_worst_vertex\t"
                    "v_min\tv_max\tv_cmin_wmax\tv_cmax_wmin\t%sknob\ttext\n" % "".join("today_" + b + "\t" for b in today))
            for k, rule, status, va, vb, cred, how, vc, wv, vert, td, knob in rows:
                f.write("\t".join(str(x) for x in (k, rule, status, va, vb, cred, how, vc, wv, vert["min"],
                                                   vert["max"], vert["cmin_wmax"], vert["cmax_wmin"],
                                                   *[td[b] for b in today], knob,
                                                   (tw["cons"].get(k) or {}).get("text", "")[:200])) + "\n")
        g = [r for r in rows if r[2] == "gate"]

        def neg(i):
            xs = [r[i] for r in g if r[i] is not None]
            return sum(1 for x in xs if x < 0), min(xs, default=None), len(xs)
        line = ("%s: %d gating rows; below 0: (a) %d (worst %s) (b) %d (worst %s) (c) %d (worst %s)%s; CRPR credit > 0 "
                "on %d row(s) (max %d ps); twin arcs not in the MIN map: %d; audit exits min %s max %s twin %s"
                % (corner, len(g), neg(3)[0], neg(3)[1], neg(4)[0], neg(4)[1], neg(7)[0], neg(7)[1],
                   "".join("; today %s: %d below 0" % (b, sum(1 for r in g if (r[10].get(b) is not None
                                                                              and r[10][b] < 0))) for b in today),
                   sum(1 for r in rows if r[5] > 0), max((r[5] for r in rows), default=0), tw["miss"],
                   res["min"]["rc"], res["max"]["rc"], tw["rc"]))
        summary.append(line)
        by = collections.Counter((r[1], r[3] is not None and r[3] < 0, r[7] is not None and r[7] < 0) for r in g)
        summary.append("  by rule (rule, a<0, c<0): " + ", ".join("%s %s %s: %d" % (k[0], int(k[1]), int(k[2]), v)
                                                                   for k, v in sorted(by.items())))
    (a.out / "summary.txt").write_text("\n".join(summary) + "\n")
    print("\n".join(summary))
    return 0


if __name__ == "__main__":
    sys.exit(main())
