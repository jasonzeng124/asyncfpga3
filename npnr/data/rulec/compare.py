#!/usr/bin/env python3
"""compare.py SRC REF CPP_TSV -- tighten's base-audit rows (rules A H I F B C D, L K) of the Python against rulec's.

REF is either a kept round's band dir (ca/rule_B: tighten.log, parsed the way corner_audit.parse_logs parses it, plus
the F rows from report.txt's every-constraint list, since tighten.log prints only F's worst three) or a JSON written
by ref_run.py ({key: [rule, margin, knob]}).  SRC is a checkout of research 664229dd5e (tighten.ack_knob /
stage_delay_knob name the knobs, as parse_logs does).  Only rulec rows with status "ok" are compared; its "gap" /
"vacuous" / "new" rows are counted.  Prints one summary line (SAME / DIFFERS) and the differences.  Exit 0 if SAME.
"""
import json, os, re, sys

SRC, REF, TSV = sys.argv[1:4]
sys.path.insert(0, os.path.join(SRC, "cells/verify"))
_argv = sys.argv
sys.argv = ["tighten"]
import tighten as T  # noqa: E402  (module import only: argv carries no SDF)
sys.argv = _argv


def ref_from_dir(d):
    cons = {}

    def put(key, v):
        k, i = key, 2
        while k in cons:
            k, i = "%s #%d" % (key, i), i + 1
        cons[k] = v
    sec = None
    lines = open(os.path.join(d, "tighten.log")).read().splitlines()
    for i, ln in enumerate(lines):           # corner_audit.parse_logs, CA:941-970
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
    # F: every row is in report.txt's every-constraint list ("  F   +1004  <base> <n> links flushed ...")
    on = False
    for ln in open(os.path.join(d, "report.txt")):
        if ln.startswith("every constraint"):
            on = True
            continue
        if on and not ln.startswith("  "):
            if ln.strip():
                on = False
            continue
        m = re.match(r"^  F\s+([+-]?\d+)  (\S+) \d+ links flushed", ln) if on else None
        if m:
            put("F %s" % m.group(2), ["F", int(m.group(1)), None])
    return cons


ref = json.load(open(REF)) if REF.endswith(".json") else ref_from_dir(REF)
cpp, extra = {}, {}
for ln in open(TSV):
    f = ln.rstrip("\n").split("\t")
    key, rule, status, margin, knob = f[:5]
    if status == "ok":
        cpp[key] = [rule, float(margin), None if knob == "-" else knob]
    else:
        extra[status] = extra.get(status, 0) + 1

only_ref = sorted(set(ref) - set(cpp))
only_cpp = sorted(set(cpp) - set(ref))
both = sorted(set(ref) & set(cpp))
diffs = [(k, ref[k][1], cpp[k][1]) for k in both if ref[k][1] != cpp[k][1]]
knobs = [(k, ref[k][2], cpp[k][2]) for k in both if ref[k][2] != cpp[k][2]]
rules = [(k, ref[k][0], cpp[k][0]) for k in both if ref[k][0] != cpp[k][0]]
maxd = max((abs(a - b) for _, a, b in diffs), default=0)
n05 = sum(1 for _, a, b in diffs if abs(a - b) > 0.5)
n1 = sum(1 for _, a, b in diffs if abs(a - b) > 1)
by_rule = {}
for k in ref:
    by_rule[ref[k][0]] = by_rule.get(ref[k][0], 0) + 1
same = not (only_ref or only_cpp or n1 or knobs or rules)
dlo = min((b - a for _, a, b in diffs), default=0)
dhi = max((b - a for _, a, b in diffs), default=0)
print("%s rows ref %d cpp %d common %d | only_ref %d only_cpp %d | max|d| %s, >0.5ps %d, >1ps %d, d in [%s, %s] | knob %d | %s | "
      "cpp extra %s" % ("SAME" if same else "DIFFERS", len(ref), len(cpp), len(both), len(only_ref), len(only_cpp),
                        "%g" % round(maxd, 3), n05, n1, "%g" % round(dlo, 3), "%g" % round(dhi, 3), len(knobs),
                        " ".join("%s:%d" % kv for kv in sorted(by_rule.items())),
                        " ".join("%s:%d" % kv for kv in sorted(extra.items()))))
for k in only_ref[:20]:
    print("  only in ref: %s %s" % (k, ref[k]))
for k in only_cpp[:20]:
    print("  only in cpp: %s %s" % (k, cpp[k]))
for k, a, b in sorted(diffs, key=lambda x: -abs(x[1] - x[2]))[:20]:
    print("  margin %s: ref %g cpp %g (%+g)" % (k, a, b, round(b - a, 3)))
for k, a, b in knobs[:20]:
    print("  knob %s: ref %s cpp %s" % (k, a, b))
for k, a, b in rules[:20]:
    print("  rule %s: ref %s cpp %s" % (k, a, b))
sys.exit(0 if same else 1)
