#!/usr/bin/env bash
# test_portb_readfirst.sh [TREE] -- land341b's check of dyntool_portb_readfirst.patch (v34.1b B1) in TREE (default: this
# script's checkout), no route needed:
#   X-RF   xray_delay.py ram_checks_b(BRAM_L, "READ_FIRST") gives DIB's window from prjxray's _RF entry: hold 405 ps;
#   X-WF   ram_checks_b(BRAM_L) (no mode, as every caller of HEAD) and ("WRITE_FIRST") both give HEAD's _WF window: hold 667 ps,
#          and the same ADDRB / WEB / ENB windows as READ_FIRST (those do not depend on the mode);
#   X-NC   mode NO_CHANGE exits (not modelled), never falls back;
#   G-RFA  gen.py ram_config refuses WRITE_MODE_B=READ_FIRST on a RAM whose port B is off (WIDTH_B 0);
#   G-NC   gen.py ram_config refuses WRITE_MODE_B=NO_CHANGE;
#   G-WF   gen.py ram_config does not refuse WRITE_MODE_B=WRITE_FIRST on that RAM (the cell our bd_mem / bd_mem2p write).
# HEAD has no mode argument: X-RF fails there with a TypeError (the check can fail), G-RFA passes on HEAD too (RAM_PARAMS
# refused anything but WRITE_FIRST).
set -uo pipefail
R=${1:-$(cd "$(dirname "$0")/../../.." && pwd)}
T=${TC:-$HOME/dev2/lib/fpgatoolchain}; export PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=${PYTHONPATH:-$T/openxc7-src/prjxray}
python3 - "$R" "${XRAY_DB:?XRAY_DB unset}" <<'PY'
import sys, os, types, io, contextlib
R, DB = sys.argv[1], sys.argv[2]
sys.path.insert(0, os.path.join(R, "cells/gls/fid"))
import xray_delay as X
ok = True
def rep(name, good, msg):
    global ok
    ok = ok and good
    print("%-6s %s: %s" % (name, "ok" if good else "FAIL", msg))
ca = X.CellArcs(types.SimpleNamespace(timing_dir=os.path.join(DB, "timings")))
try:
    rf = ca.ram_checks_b("BRAM_L", "READ_FIRST")
    rep("X-RF", rf["DIB"][1] == 405, "READ_FIRST DIB (setup, hold) = %s (want hold 405)" % (rf["DIB"],))
except BaseException as e:
    rf = None
    rep("X-RF", False, "%s: %s" % (type(e).__name__, e))
wf0 = ca.ram_checks_b("BRAM_L")
try:
    wf = ca.ram_checks_b("BRAM_L", "WRITE_FIRST")
except TypeError as e:
    wf = wf0
same = rf is not None and all(rf[k] == wf[k] for k in ("ADDRB", "WEB", "ENB"))
rep("X-WF", wf0 == wf and wf["DIB"][1] == 667 and same,
    "default %s, WRITE_FIRST %s; ADDRB/WEB/ENB equal to READ_FIRST's: %s" % (wf0["DIB"], wf["DIB"], same))
try:
    with contextlib.redirect_stderr(io.StringIO()):
        ca.ram_checks_b("BRAM_L", "NO_CHANGE")
    rep("X-NC", False, "NO_CHANGE accepted")
except SystemExit as e:
    rep("X-NC", True, "NO_CHANGE refused (%s)" % str(e)[:70])
except TypeError as e:
    rep("X-NC", False, "no mode argument (%s)" % e)
sys.path.insert(0, os.path.join(R, "cells/gls"))
import gen as G
def cell(wmb, wb):
    p = {"RAM_MODE": "TDP", "READ_WIDTH_A": format(18, "032b"), "WRITE_WIDTH_A": format(18, "032b"),
         "READ_WIDTH_B": format(wb, "032b"), "WRITE_WIDTH_B": format(wb, "032b"), "DOA_REG": format(0, "032b"),
         "DOB_REG": format(0, "032b"), "WRITE_MODE_A": "WRITE_FIRST", "WRITE_MODE_B": wmb}
    return {"type": "RAMB18E1_RAMB18E1", "parameters": p, "connections": {}, "attributes": {}}
def refused(wmb, wb):
    import inspect
    try:
        with contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(io.StringIO()):
            G.ram_config("c_test", cell(wmb, wb), {}, {}, {}, {}, {})
    except SystemExit as e:
        return "WRITE_MODE_B" in str(e) or "WRITE_MODE_B" in repr(e.code), str(e)[:110]
    except Exception as e:
        return None, "%s: %s" % (type(e).__name__, str(e)[:110])
    return False, "accepted"
r, m = refused("READ_FIRST", 0); rep("G-RFA", r is True, m)
r, m = refused("NO_CHANGE", 0); rep("G-NC", r is True, m)
r, m = refused("WRITE_FIRST", 0); rep("G-WF", r is not True, "not refused for WRITE_MODE_B (%s)" % m)
print("TEST PASS" if ok else "TEST FAIL")
sys.exit(0 if ok else 1)
PY
