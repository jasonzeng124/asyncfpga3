#!/usr/bin/env python3
"""stage_times.py SIZER_DIR... -- M5: each round's time by stage.
A Python-step round (no inproc.txt): from the files' modification times (ns), as size_step.sh writes them in order:
nextpnr.sdf (nextpnr, just before the step) -> xray.log (xray_delay.py) -> sizes.vh (size_io cur) -> ca/rule_<b>/soak.sdf
(corner_sdf, per band) -> the last file of ca/rule_<b>/ (the rule's sizing, per band; the two bands run in parallel) ->
race.txt / racek.txt / race_pad.txt (the race check) -> chains.tsv (size_io chains) -> status.txt.  Wall only.
An in-process round: its inproc.txt (wall and CPU per stage; xray is nextpnr's own line, not here)."""
import os, re, sys


def mt(p):
    try:
        return os.stat(p).st_mtime_ns / 1e9
    except FileNotFoundError:
        return None


for S in sys.argv[1:]:
    print("== %s" % S)
    for r in sorted((d for d in os.listdir(S) if re.fullmatch(r"r\d+", d)), key=lambda d: int(d[1:])):
        R = os.path.join(S, r)
        if os.path.exists(os.path.join(R, "inproc.txt")):
            st = {m.group(1): (float(m.group(2)), float(m.group(3))) for m in
                  re.finditer(r"stage (\S+)\s+([\d.]+) s wall\s+([\d.]+) s cpu", open(os.path.join(R, "inproc.txt")).read())}
            print("%s in-process: %s" % (r, "; ".join("%s %.1f s (cpu %.1f)" % (k, *v) for k, v in st.items())))
            continue
        t0 = mt(os.path.join(R, "nextpnr.sdf"))
        tx = mt(os.path.join(R, "xray.log"))
        tc = mt(os.path.join(R, "sizes.vh"))
        band = {}
        for b in ("0.20", "0.31"):
            d = os.path.join(R, "ca", "rule_" + b)
            if not os.path.isdir(d):
                continue
            ts = mt(os.path.join(d, "soak.sdf"))
            te = max(mt(os.path.join(d, f)) for f in os.listdir(d) if not os.path.islink(os.path.join(d, f)))
            band[b] = (ts, te)
        tr = max(v[1] for v in band.values()) if band else None
        trace = [mt(os.path.join(R, f)) for f in ("race.txt", "racek.txt", "race_pad.txt")]
        trace = [t for t in trace if t]
        tch = mt(os.path.join(R, "chains.tsv"))
        tst = mt(os.path.join(R, "status.txt"))
        if None in (t0, tx, tc, tr, tch, tst):
            print("%s: incomplete" % r)
            continue
        f = lambda a, b: b - a
        rule = "; ".join("rule %s %.1f s (corner_sdf %.1f s)" % (b, f(tc, te), f(tc, ts)) for b, (ts, te) in sorted(band.items()))
        print("%s python step: xray %.1f s; size_io cur %.1f s; %s; races %s; chains+status %.1f s; step total %.1f s"
              % (r, f(t0, tx), f(tx, tc), rule, ("%.1f s" % f(tr, max(trace))) if trace else "not run",
                 f(max([tr] + trace), tst), f(t0, tst)))
