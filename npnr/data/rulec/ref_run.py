#!/usr/bin/env python3
"""ref_run.py SRC RULE_DIR OUT_JSON -- the reference for rulec M2: tighten.main as corner_audit's worker() runs it in a
base audit (CA:223-340: req_guard patched to max(int(0.03 t), 50) + SLACK, constant launches dropped from
cell_boundary, line_links' zero division caught, audit_fastfall's rows kept), CA_FAST off, on RULE_DIR/soak.sdf (+
soak_routed.json beside it).  Writes {key: [rule, margin, knob]} (corner_audit.parse_logs' tighten part), the log
(OUT_JSON + ".log") and the CPU / wall time of tighten.main (stderr).  Run with PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400
(size_step.sh's environment)."""
import contextlib, io, json, os, re, resource, sys, time

SRC, RDIR, OUT = sys.argv[1:4]
sys.path.insert(0, os.path.join(SRC, "cells/verify"))
sdf = os.path.join(RDIR, "soak.sdf")
sys.argv = [sys.argv[0], sdf]
import tighten as T  # noqa: E402

ocb, oll, off = T.cell_boundary, T.line_links, T.audit_fastfall
T.req_guard = lambda p, t: max(int(0.03 * t), 50) + T.SLACK
T.cell_boundary = lambda *a, **k: {s for s in ocb(*a, **k) if not T.is_const(s)}


def ll(n, *a, **k):
    try:
        return oll(n, *a, **k)
    except ZeroDivisionError:
        return n, 1, "line zeroed by corner_audit"


T.line_links = ll
f_rows = []


def ff(*a, **k):
    r = off(*a, **k)
    f_rows.extend(r)
    return r


T.audit_fastfall = ff
buf = io.StringIO()
c0, w0 = time.process_time(), time.time()
with contextlib.redirect_stdout(buf), contextlib.redirect_stderr(buf):
    try:
        rc = T.main()
    except SystemExit as e:
        rc = e.code
c1, w1 = time.process_time(), time.time()
log = buf.getvalue()
cons = {}


def put(key, v):
    k, i = key, 2
    while k in cons:
        k, i = "%s #%d" % (key, i), i + 1
    cons[k] = v


sec = None
lines = log.splitlines()
for i, ln in enumerate(lines):
    m = re.match(r"^([A-Z])\. ", ln)
    if m:
        sec = m.group(1)
        continue
    if sec is None or sec == "F" or not ln.startswith("  "):
        continue
    mm = re.search(r"margin\s+(-?\d+)", ln)
    if not mm:
        continue
    label = ln.split()[0].rstrip(":")
    knob = None
    if sec == "A":
        knob = label
    elif sec == "H":
        knob = T.ack_knob(None, label)
    elif sec == "I" and i + 1 < len(lines):
        mf = re.search(r"from (\S+), latest bit", lines[i + 1])
        if mf:
            k = T.stage_delay_knob(mf.group(1) + "/O6", label + "/O6")
            knob = k[0] if k else None
    put("%s %s" % (sec, label), [sec, int(mm.group(1)), knob])
for base, n, t_flush, t_reuse, guard, margin in f_rows:
    if margin is not None:
        put("F %s" % base, ["F", int(margin), None])
json.dump(cons, open(OUT, "w"), indent=0)
open(OUT + ".log", "w").write(log)
print("ref_run rc %s rows %d tighten.main cpu %.2f s wall %.2f s maxrss %d MB" % (
    rc, len(cons), c1 - c0, w1 - w0, resource.getrusage(resource.RUSAGE_SELF).ru_maxrss // 1024), file=sys.stderr)
