#!/usr/bin/env python3
"""parallel_synth.py RES BIN OUT -- m12's parallel-arc case on research's own ackcut_checks_test.py design (c2d4f478bc3,
RES = a research tree at it), the POS case with one more arc from the joined pin's driver into the joined pin
(J/O6 -> uhold$LUT5/A2 twice):
  (1) the Python: corner_audit.ack_cut with ackcut_decisions' back (routed_graph's: a set per pin) and with
      install_ackcut's back (cut_graph's bk: one entry per arc) -- the two research paths part here;
  (2) the C++ (BIN = m12's ackcut_cli) on the design written as an SDF with the INTERCONNECT line twice (no hook): it
      must refuse the site (rc != 0, the m12 refusal), and on the plain POS design cut as before (the control);
  (3) the C++ on the plain design with RULEC_NEG_ACKCUT=P (the test hook plants the arc): the refusal.
Writes OUT/{dup,plain,hookP}/{max.sdf,routed.json,cxx.txt}."""
import collections
import json
import os
import subprocess
import sys

RES, BIN, OUT = sys.argv[1], sys.argv[2], sys.argv[3]
here = os.path.dirname(os.path.abspath(__file__))
sys.argv = [sys.argv[0], RES]
sys.path.insert(0, os.path.join(RES, "research/data/signoff/tests"))
import ackcut_checks_test as AT  # noqa: E402
sys.path.insert(0, os.path.join(here, "..", "dack"))
T, CA = AT.T, AT.CA

jdrv, jpin = AT.J + "/O6", AT.H5 + "/A2"


def py(edges, back):
    CA._CTYPES[0] = dict(AT.CTYPES, **{T.pin_split(p)[0]: "SLICE_LUTX" for p in back if T.pin_split(p)[0] != AT.U + ".ff"})
    return CA.ack_cut(T, edges, back, T.storage_nodes(edges), AT.L_, AT.C + "/O6", {AT.L_: 300}, AT.JCELLS,
                      arows={AT.U: 500})


edges, back, stops = AT.design(None)
dup = {s: list(l) for s, l in edges.items()}
w = [x for x in dup[jdrv] if x[0] == jpin][0][1]
dup[jdrv].append((jpin, w))
bset = collections.defaultdict(set)
blist = collections.defaultdict(list)
for s, lst in dup.items():
    for d, _ in lst:
        bset[d].add(s)
        blist[d].append(s)
n = sum(1 for d, _ in dup[jdrv] if d == jpin)
print("design: %d arc(s) %s -> %s" % (n, jdrv, jpin))
for name, b in (("ackcut_decisions' back (set)", bset), ("install_ackcut's back (list)", blist)):
    cut, why = py(dup, b)
    print("python %-30s %s: %s" % (name, "CUT" if cut else "REFUSED", why))

sys.path.insert(0, os.path.join(here, "..", "dack"))
sys.argv = [sys.argv[0], RES, BIN, OUT]
import ackcut_tests as ACT  # noqa: E402  (its write_sdf / JSON writer; importing it runs nothing)


def cxx(tag, e, env_extra=None):
    d = os.path.join(OUT, tag)
    os.makedirs(d, exist_ok=True)
    ACT.write_sdf(d + "/max.sdf", e, False)
    json.dump({"modules": {"top": {"attributes": {"top": 1}, "cells": AT.JCELLS}}}, open(d + "/routed.json", "w"))
    args = [BIN, "--sdf", d + "/max.sdf", "--json", d + "/routed.json", "--link", AT.L_, "--c", AT.C + "/O6",
            "--h", "%s=300" % AT.L_, "--a", "%s=500" % AT.U]
    env = dict(os.environ)
    env.pop("RULEC_NEG_ACKCUT", None)
    env.update(env_extra or {})
    p = subprocess.run(args, capture_output=True, text=True, env=env)
    open(d + "/cxx.txt", "w").write(p.stdout + p.stderr)
    nl = sum(1 for ln in open(d + "/max.sdf") if "INTERCONNECT" in ln and AT.J.replace("[", "\\[") in ln and "A2" in ln
             and "uhold$LUT5".replace("$", "\\$") in ln)
    print("c++ %-6s rc=%d (INTERCONNECT lines into the joined pin in its SDF: %d): %s" % (
        tag, p.returncode, nl, " | ".join(x for x in (p.stdout + p.stderr).splitlines() if x)[:600]))
    return p.returncode


cxx("plain", edges)
cxx("dup", dup)
cxx("hookP", edges, {"RULEC_NEG_ACKCUT": "P"})
