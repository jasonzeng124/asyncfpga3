#!/usr/bin/env python3
"""compare.py AN_DIR -- per constraint, margins under each scenario (rows that move between a and b, or that mention
mul / dsp, plus the A'j rows of every operator whose rows move). Sign-off (c): at corner X the capture / request from
the MIN column run and the data from the MAX column run, no guard: SLOW = c2 req - c3 data, FAST = c0 req - c1 data.
Prints a table; 'n' suffix = nextpnr's false DSP arcs deleted."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from parse_report import rows
A = sys.argv[1]
R = {}
for sc in os.listdir(A):
    for b in ("0.20", "0.31"):
        p = os.path.join(A, sc, "rule_" + b, "report.txt")
        if os.path.exists(p):
            R[(sc, b)] = rows(p)
base = R[("a", "0.31")]
keys = set()
for (sc, b), rr in R.items():
    if sc in ("b", "bn", "an", "l", "ln"):
        ref = R.get(("a", b), {})
        for k, v in rr.items():
            if k in ref and v["margin"] != ref[k]["margin"]:
                keys.add(k)
keys = sorted(keys, key=lambda k: base[k]["margin"] if k in base else 9e9)
def m(sc, b, k):
    v = R.get((sc, b), {}).get(k)
    return "%6d" % v["margin"] if v else "     -"
def find(sc, k):
    r = R.get((sc, "0.31"), {})
    if k in r: return r[k]
    v0 = base.get(k) or next((rr[k] for rr in R.values() if k in rr), None)
    if v0 and v0["rule"] in ("A", "a"):     # one A'j row ('A') per operator; 'a' rows: match by parent and kind
        kind = "joined" in v0["text"]
        c = [v for v in r.values() if v["rule"] == v0["rule"] and v["parent"] == v0["parent"]
             and ("joined" in v["text"]) == kind and (v["data"] is None) == (v0["data"] is None)]
        if len(c) == 1: return c[0]
    return None
def so(k, lo, hi):
    r1, r2 = find(lo, k), find(hi, k)
    if not r1 or not r2 or r1["cap"] is None or r2["data"] is None: return "     -"
    return "%6d" % (r1["cap"] - r2["data"])
print("constraints whose margin moves when the DSP arcs change (ps; rule margins include the rule's guard; sign-off "
      "columns are capture(MIN) - data(MAX), no guard)")
print("%-60s %6s %6s | %6s %6s | %6s %6s | %6s %6s | %6s %6s | %6s %6s || %6s %6s | %6s %6s" % (
    "constraint", "a.20", "a.31", "b.20", "b.31", "l.20", "l.31", "an.20", "an.31", "bn.20", "bn.31", "ln.20", "ln.31",
    "SLOW", "FAST", "SLOWn", "FASTn"))
for k in keys:
    print("%-60s %s %s | %s %s | %s %s | %s %s | %s %s | %s %s || %s %s | %s %s" % (
        k[:60], m("a", "0.20", k), m("a", "0.31", k), m("b", "0.20", k), m("b", "0.31", k), m("l", "0.20", k),
        m("l", "0.31", k), m("an", "0.20", k), m("an", "0.31", k), m("bn", "0.20", k), m("bn", "0.31", k),
        m("ln", "0.20", k), m("ln", "0.31", k), so(k, "c2", "c3"), so(k, "c0", "c1"), so(k, "c2n", "c3n"), so(k, "c0n", "c1n")))
print()
print("A'j / a rows in full at a 0.31:")
for k in keys:
    if k in base and base[k]["rule"] in ("A", "a"):
        print("  ", base[k]["rule"], base[k]["margin"], base[k]["text"][:300])
