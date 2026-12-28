#!/usr/bin/env python3
"""a114_c_test.py TREE ROUTE_DIR OUT [--neg] -- formal A114 F1 on a real route (gather_s4: the route formal checked, X =
<umemN>.gplain.ubuf/O6 on every C row from every start). Runs TREE's research/tools/signoff_audit.py (both corners, the
shipped flow's environment) and reads every rule C row.

PASS iff every C row, at both corners, has (b) >= 0, is X-relative on EVERY start ("X-relative on N of N"), its best
start's X is the RAM's own <parent>.gplain.ubuf/O6, and (b) is above the bridge-only value (min over starts of d +
bridge credit, from the twin run's crpr_C). The base tree (stage B: the clock read from the ack's shortest table, A113
Q-S1) and a113 (bridge credit only: gather's umem_controller3 rows at -338 .. -468) FAIL.
--neg: the same route with one arc added from every C row's start straight to its ack pin (100 ns, in every corner
column), so that no node after the start lies on every path to the ack: X does not dominate, and each start must fall
back to its bridge credit (here 0: nothing on the prefix is a bridge any more). The test must FAIL, and the fallback
must equal the bridge-only value (printed)."""
import csv, json, os, pathlib, re, shutil, subprocess, sys
tree, rd, out = sys.argv[1], pathlib.Path(sys.argv[2]), pathlib.Path(sys.argv[3])
neg = "--neg" in sys.argv
out.mkdir(parents=True, exist_ok=True)
sys.path.insert(0, os.path.join(tree, "cells", "verify"))
ENV = {"BD_SKEW_MUXN": "1", "PYTHONHASHSEED": "1", "BD_RAM_GUARD_PS": "400", "BD_SKEW_STEER_SELF": "1",
       "CA_JOINAWARE": "1", "BD_SKEW_AND_JOIN": "1", "CA_SIZERULE": "1", "CA_BENCHCAP": "1", "CA_JOBS": "1",
       "PYTHONDONTWRITEBYTECODE": "1"}
PRJ = os.path.join(os.environ.get("SHARED", ""), "research_tc", "npnr_a18", "openxc7-src", "prjxray")


def signoff(route, so):
    r = subprocess.run([sys.executable, os.path.join(tree, "research", "tools", "signoff_audit.py"), str(route),
                        "--out", str(so), "--xray", str(route / "pnr" / "soak_xray.sdf"), "--jobs", "3",
                        "--prjxray", PRJ], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True,
                       env={**os.environ, **ENV})
    if r.returncode:
        sys.exit("a114_c_test: signoff_audit failed:\n" + r.stderr[-2000:])


route = rd / "seed1"
if neg:                     # the bypass: every C row's start -> its ack pin, from the patched tree's own positive run
    pos = out.parent / (out.name + "_pos")
    if not (pos / "fast" / "twin" / "result.json").exists():
        signoff(route, pos)
    pairs = set()
    for c in ("fast", "slow"):
        for base, lst in json.load(open(pos / c / "twin" / "result.json"))["r"]["crpr_C"].items():
            pairs |= {(x[0], x[10]) for x in lst}
    route = out / "route" / "seed1"
    (route / "pnr").mkdir(parents=True, exist_ok=True)
    for f in ("soak_routed.json", "sizes.vh"):
        if not (route / "pnr" / f).exists() and (rd / "seed1" / "pnr" / f).exists():
            (route / "pnr" / f).symlink_to((rd / "seed1" / "pnr" / f).resolve())
    sys.argv = [sys.argv[0], str(out / "none.sdf")]     # tighten reads its argv at import
    import tighten as T     # noqa: E402  (unescape / split_c_pin: the SDF's raw names of the start and ack pins)
    RE_IC = re.compile(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s")
    raw, lines = {}, open(rd / "seed1" / "pnr" / "soak_xray.sdf").read().split("\n")
    want = {p for pr in pairs for p in pr}
    at = None
    for i, ln in enumerate(lines):
        m = RE_IC.search(ln)
        if m:
            at = i if at is None else at
            for g in (m.group(1), m.group(2)):   # a source or a sink pin, as the rules name it (a bd_c2n_split pair:
                u = T.unescape(g)                # its O6 half <C>$LUT6/p is the rules' <C>/p; the O5 half is skipped)
                if T.split_c(T.pin_split(u)[0])[1] == "5":
                    continue
                u = T.split_c_pin(u)
                if u in want and u not in raw:
                    raw[u] = g
    miss = want - set(raw)
    if miss:
        sys.exit("a114_c_test: no raw SDF name for %s" % sorted(miss)[:3])
    ind = lines[at][:len(lines[at]) - len(lines[at].lstrip())]
    add = ["%s(INTERCONNECT %s %s (100000:100000:100000) (100000:100000:100000)) /* FAST_MAX 100000 */" % (
        ind, raw[s], raw[t]) for s, t in sorted(pairs)]
    (route / "pnr" / "soak_xray.sdf").write_text("\n".join(lines[:at] + add + lines[at:]))
    print("NEG: %d bypass arc(s) start -> ack added" % len(add))
so = out / "so"
signoff(route, so)
bad, rows = [], 0
for c in ("slow", "fast"):
    tw = json.load(open(so / c / "twin" / "result.json"))["r"]
    for r in csv.DictReader(open(so / (c + ".tsv")), delimiter="\t"):
        if r["rule"] != "C":
            continue
        rows += 1
        lab = r["key"].split(" ", 1)[1]
        b = int(r["b_crpr"])
        cs = (tw.get("crpr_C") or {}).get(lab)
        bridge = None
        if cs:
            d0 = min(x[1] for x in cs)
            bridge = int(r["a_nocrpr"]) + min(x[1] + x[2] for x in cs) - d0
        m = re.search(r"X-relative from (\S+) .*X-relative on (\d+) of (\d+) start", r["crpr_how"])
        parent = lab.rsplit(".", 1)[0].replace("bridge_i.udut.", "")
        ok = (b >= 0 and m is not None and m.group(2) == m.group(3) and m.group(1) == parent + ".gplain.ubuf/O6"
              and bridge is not None and b > bridge)
        print("%s %s %s: a %s, b %+d, bridge-only %s; %s" % ("ok " if ok else "BAD", c, lab.replace("bridge_i.udut.", ""),
              r["a_nocrpr"], b, "%+d" % bridge if bridge is not None else "-", r["crpr_how"][:150]))
        if not ok:
            bad.append((c, lab))
ok = rows > 0 and not bad
print("%s A114 F1 rule C X-relative: %d C row(s) at the two corners, %d not X-relative-and-passing" % (
    "PASS" if ok else "FAIL", rows, len(bad)))
sys.exit(0 if ok else 1)
