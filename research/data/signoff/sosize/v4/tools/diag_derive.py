#!/usr/bin/env python3
"""diag_derive.py TREE RESULT_JSON OUTDIR -- re-run one sign-off twin run (signoff_audit.py's child, the spec stored in
RESULT_JSON = <so>/<corner>/twin/result.json) in this process with TREE's code, with corner_audit.walk_floor and
walk_derive wrapped: every walk records the req_only it was made with (by the id of its levels list); every derivation
reports the req_only it was given, the caller's line, and, when it raises, the failing pin's in-edges (each input's
arrival at the level before, its arc, the sum; which input the walk's predecessor names) and the same derivation re-run
with the walk's own req_only. Prints a summary; writes OUTDIR/diag.txt."""
import collections, json, os, pathlib, re, sys, traceback

PIN0 = sys.argv[4] if len(sys.argv) > 4 else None
LAUNCH0 = sys.argv[5] if len(sys.argv) > 5 else None
tree, res, outd = pathlib.Path(sys.argv[1]).resolve(), pathlib.Path(sys.argv[2]), pathlib.Path(sys.argv[3])
outd.mkdir(parents=True, exist_ok=True)
spec = json.loads(res.read_text())["spec"]
spec["log"] = str(outd / "log")
os.makedirs(spec["log"], exist_ok=True)
HERE, VERIFY = tree / "research" / "tools", tree / "cells" / "verify"
sys.path.insert(0, str(VERIFY))
sys.path.insert(0, str(HERE))
sys.argv = [sys.argv[0], spec["sdf"]] + [x for o in spec.get("osc", []) for x in ("--osc", o)]
os.environ.pop("CA_FAST", None)
import skew                                       # noqa: E402
import tighten as T                               # noqa: E402,F401
import corner_audit as CA                         # noqa: E402
import signoff_audit as SO                        # noqa: E402

made = {}                                         # id(levels) -> (levels, req_only, floor, launch, longest)
o_wf, o_wd = CA.walk_floor, CA.walk_derive
stats = collections.Counter()
lines = []


CA_STOPS = []


def wf(skew_, we, stops, binc, feed, launch, longest, and_nodes, floor=None, req_only=None, _resume=None):
    CA_STOPS[:] = [stops]
    r = o_wf(skew_, we, stops, binc, feed, launch, longest, and_nodes, floor, req_only, _resume)
    made[id(r[0])] = (r[0], req_only, floor, launch, longest, r[1])
    return r


def wd(skew_, we, stops, binc, feed, launch, and_nodes, levels, preds, floor=None, req_only=None, targets=()):
    w = made.get(id(levels))
    w_ro = w[1] if w and w[0] is levels else "?"
    caller = traceback.extract_stack(limit=3)[-2]
    same = (w_ro == req_only) or (not w_ro and not req_only)
    tag = "line %d %s" % (caller.lineno, caller.line.strip()[:70])
    stats["derive %s walk_ro=%s derive_ro=%s" % (tag, "set" if w_ro else ("?" if w_ro == "?" else "none"),
                                                 "set" if req_only else "none")] += 1
    try:
        return o_wd(skew_, we, stops, binc, feed, launch, and_nodes, levels, preds, floor, req_only, targets)
    except ValueError as ex:
        stats["RAISED at " + tag] += 1
        m = re.match(r"walk_derive: (\S+) at level (\d+) is (\S+), its inputs give (\S+) \((\w)\)", str(ex))
        lines.append("FAIL %s | launch %s | targets %s | walk req_only %s, derivation req_only %s" % (
            str(ex), launch, list(targets)[:4], "set (%d nodes)" % len(w_ro) if isinstance(w_ro, dict) else w_ro,
            "set" if req_only else "None"))
        if m:
            pin, lvl = m.group(1), int(m.group(2))
            pr = preds[lvl].get(pin)
            lines.append("  pin %s level %d: recorded %s; walk predecessor %s; in stops %s; in and_nodes %s; "
                         "walk req_only[pin] = %s" % (pin, lvl, levels[lvl][pin], pr, pin in stops, pin in and_nodes,
                                                     (w_ro or {}).get(pin) if isinstance(w_ro, dict) else "-"))
            if pr is not None and pr[0] == lvl - 1:   # seeded from the level before: its storage in-edges
                prev = levels[lvl - 1]
                for ip, arc in binc.get(pin, ()):
                    lines.append("    in-edge %-70s arc %5s  input@L%d %6s  sum %6s%s%s%s" % (
                        ip, arc, lvl - 1, prev.get(ip), (prev[ip] + arc) if ip in prev else "-",
                        "  <- walk predecessor" if ip == pr[1] else "",
                        "  [req_only pin]" if isinstance(w_ro, dict) and w_ro.get(pin) == ip else "",
                        "  [feed]" if (pin, ip) in feed else ""))
            else:
                tab = levels[lvl]
                rev = [(s_, w_) for s_, l_ in we.items() for d_, w_ in l_ if d_ == pin]
                for pn, w_ in rev:
                    lines.append("    in-level edge %-60s w %5s  @L%d %6s" % (pn, w_, lvl, tab.get(pn)))
        if isinstance(w_ro, dict) and not req_only:
            try:
                o_wd(skew_, we, stops, binc, feed, launch, and_nodes, levels, preds, floor, w_ro, targets)
                lines.append("  the same derivation with the walk's own req_only: OK (no raise)")
                stats["re-run with the walk's req_only: OK"] += 1
            except ValueError as ex2:
                lines.append("  the same derivation with the walk's own req_only: STILL RAISES: %s" % ex2)
                stats["re-run with the walk's req_only: still raises"] += 1
        raise


CA.walk_floor, CA.walk_derive = wf, wd
r = SO.child(spec)
PIN = PIN0                                              # optional: report this pin in every shortest walk that seeds it
focus = []
if PIN:
    inst = PIN.rsplit("/", 1)[0]
    jp = [x for x in pathlib.Path(spec["sdf"]).parent.glob("*_routed.json")] + [pathlib.Path(spec["sdf"]).with_name(
        pathlib.Path(spec["sdf"]).stem + "_routed.json")]
    jp = [x for x in jp if x.exists()]
    if jp:
        cells = CA._routed_cells(jp[0])
        focus.append("cell %s logical ports -> physical pins %s (bd_c2n: I0 req_in, I1 c_next)" % (
            inst, T.orig_ports(cells[inst]) if inst in cells else "?"))
    seen = set()
    focus.append("focus: %d walks recorded, %d shortest, %d holding the pin" % (len(made), sum(1 for v in made.values() if not v[4]), sum(1 for v in made.values() if any(PIN in tb for tb in v[0]))))
    for k, (levels, ro, fl, launch, lng, preds) in made.items():
        if lng or not hasattr(levels, "__getitem__") or (LAUNCH0 and launch != LAUNCH0):
            continue
        for lvl in range(1, len(levels)):
            if PIN not in levels[lvl]:
                continue
            sig = (launch, lvl, levels[lvl][PIN], bool(ro), tuple(sorted((fl or {}).items())))
            if sig in seen:
                continue
            seen.add(sig)
            prev = levels[lvl - 1]
            focus.append("walk from %s (req_only %s, floor %s): %s at level %d = %s, predecessor %s" % (
                launch, "set" if ro else "none", "set" if fl else "none", PIN, lvl, levels[lvl][PIN],
                preds[lvl].get(PIN)))
            for q in sorted(prev):
                if q.startswith(inst + "/") and q.rsplit("/", 1)[1].startswith("A"):
                    pth = [n for _, n in (skew.path_to(preds, lvl - 1, q) or [])]
                    st = [n for n in pth if n in CA_STOPS[0]] if CA_STOPS else []
                    focus.append("    input %s at level %d: %s ps; its path's storage nodes: %s" % (
                        q.rsplit("/", 1)[1], lvl - 1, prev[q], " > ".join(x.split(".udut.", 1)[-1] for x in st) or "-"))
            if not LAUNCH0:
                break
dip = r.get("aj_dip", {})
nfail = sum(1 for v in dip.values() if isinstance(v, dict) and v.get("fail"))
out = ["diag_derive %s on %s (corner %s)" % (tree, spec["sdf"], res.parent.parent.name)]
out += ["  %5d  %s" % (n, k) for k, n in sorted(stats.items())]
out += ["  A'j rows with a dip record: %d, with a derivation failure: %d" % (len(dip), nfail)]
out += lines
out += focus
(outd / "diag.txt").write_text("\n".join(out) + "\n")
print("\n".join(out))
