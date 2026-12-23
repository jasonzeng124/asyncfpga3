#!/usr/bin/env python3
"""compare3.py SRC REF CPP_TSV [CPP_ERR] -- the whole base audit of the Python against rulec's (M3).

REF: a kept round's band dir (ca/rule_B) -- tighten.log (rules A H I B C D, parsed as corner_audit.parse_logs does),
skew.log (rule E's verbose blocks, parse_logs' parser), arb_fork.log (rule J), report.txt's every-constraint list
(F rows; A' / A'm / A'j rows, which no log holds; every row's final rule letter, after corner_audit's relabelling) --
or a JSON from ref3_run.py ({key: [rule, margin, knob, extra]}).  SRC: a checkout of research 664229dd5e.
CPP_ERR (rulec_cli's stderr) adds the price checks: the element cost (skew.log's "element cost") and the link cost
range (tighten.log's "link cost"); rule A's `want` is checked against tighten.log's verdicts.
Only rulec rows with status "ok" are compared.  Prints a summary line (SAME / DIFFERS), per-rule counts, then the
differences.  Exit 0 if SAME (same keys, margins within 1 ps, same knobs, same rule letters).
"""
import json, os, re, sys

SRC, REF, TSV = sys.argv[1:4]
ERR = sys.argv[4] if len(sys.argv) > 4 else None
sys.path.insert(0, os.path.join(SRC, "cells/verify"))
_argv = sys.argv
sys.argv = ["tighten"]
import tighten as T  # noqa: E402
sys.argv = _argv

M3 = ("E", "J", "A'", "A'm", "A'j")


def family(key):
    return key.split(" ", 1)[0]


def ref_from_dir(d):
    cons, extra = {}, {}

    def put(key, v):
        k, i = key, 2
        while k in cons:
            k, i = "%s #%d" % (key, i), i + 1
        cons[k] = v
        return k
    sec = None
    lines = open(os.path.join(d, "tighten.log")).read().splitlines()
    want = {}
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
            mv = re.match(r"^\s+(\S+)\s+(\d+) links .*margin\s+-?\d+\s+(.*)$", ln)
            if mv:
                n, v = int(mv.group(2)), mv.group(3)
                w = (int(re.search(r"PAD to (\d+)", v).group(1)) if v.startswith("PAD to") else
                     int(re.search(r"tighten to (\d+)", v).group(1)) if v.startswith("tighten to") else
                     0 if v.startswith("0 links") else n if v.startswith("already exact") else None)
                want[label] = w
        elif sec == "H":
            knob = T.ack_knob(None, label)
        elif sec == "I" and i + 1 < len(lines):
            mf = re.search(r"from (\S+), latest bit", lines[i + 1])
            if mf:
                k = T.stage_delay_knob(mf.group(1) + "/O6", label + "/O6")
                knob = k[0] if k else None
        put("%s %s" % (sec, label), [sec, int(mm.group(1)), knob, None])
    # rule E: skew.log's verbose blocks (parse_logs, CA:975-1007)
    blk = None
    for ln in open(os.path.join(d, "skew.log")).read().splitlines() + [""]:
        m = re.match(r"^  (VIOLATED|SLACK   |ok      ) (\S+) (\S+)$", ln)
        if m or (blk and not ln.strip()):
            if blk and "rp" in blk and "g" in blk:
                put("E %s" % blk["rp"], ["E", blk["g"], blk.get("knob"),
                                         "%s %s %s %s %s" % (blk["launch"], blk["tc"], blk["tr"], blk["ts"], blk["raw"])])
            blk = {"kind": m.group(2), "parent": m.group(3)} if m else None
            continue
        if blk is None:
            continue
        s = ln.strip()
        if s.startswith("launch "):
            blk["launch"] = s.split()[1]
        elif s.startswith("divergence point"):
            blk["tc"] = int(s.split()[2])
        elif s.startswith("req "):
            blk["rp"] = s.split()[1]
        elif s.startswith("sel "):
            blk["sp"] = s.split()[1]
        elif s.startswith("earliest"):
            blk["tr"] = int(s.split()[1])
        elif s.startswith("latest"):
            blk["ts"] = int(s.split()[1])
        elif s.startswith("margin "):
            mm = re.match(r"margin ([+-]\d+) ps raw, ([+-]\d+) ps guarded", s)
            blk["raw"], blk["g"] = int(mm.group(1)), int(mm.group(2))
        elif s.startswith("fix:"):
            blk["knob"] = re.search(r" on (\S+) \(", s).group(1)
    # rule J
    for ln in open(os.path.join(d, "arb_fork.log")):
        m = re.match(r"^  (?:ok      |VIOLATED) (\S+) client (\d+):.*guarded ([+-]\d+)", ln)
        if m:
            put("J %s c%s" % (m.group(1), m.group(2)), ["J", int(m.group(3)), None, None])
    # report.txt's every-constraint list: F rows, A' / A'm / A'j rows, and every row's final rule letter
    letters = {}
    on = False
    for ln in open(os.path.join(d, "report.txt")):
        if ln.startswith("every constraint"):
            on = True
            continue
        if not on:
            continue
        m = re.match(r"^  (\S+)\s+([+-]?\d+)  (.*)$", ln)
        if not m:
            if ln.strip() and not ln.startswith("  "):
                on = False
            continue
        rule, margin, text = m.group(1), int(m.group(2)), m.group(3)
        mf = re.match(r"^(\S+) \d+ links flushed", text)
        if rule == "F" and mf:
            put("F %s" % mf.group(1), ["F", margin, None, None])
            continue
        mam = re.match(r"^(\S+) \[peers no common source reaches: \d+\] \d+ links  from ", text)
        ma = re.match(r"^(\S+) \d+ links  from ", text)
        mj = re.match(r"^(\S+) \d+ links joined: ", text)
        mjn = re.match(r"^(\S+) joined: not applied", text)
        mt = re.match(r"^(\S+)\s+\d+ links\s+(\S+ ps|-)\s+req", text)
        if mam:
            put("A'm %s" % mam.group(1), [rule, margin, mam.group(1), None])
        elif ma:
            put("A' %s" % ma.group(1), [rule, margin, ma.group(1), None])
        elif mj:
            p = mj.group(1)
            mo = re.search(r"  margin (-?\d+)  \(own-request bound (-?\d+)\)", text)
            knob = p if ("  [join " not in text or (mo and mo.group(1) == mo.group(2))) else None
            put("A'j %s" % p, [rule, margin, knob, None])
        elif mjn:
            put("A'j %s" % mjn.group(1), [rule, margin, None, None])
        elif mt and rule in ("A", "a"):
            letters["A %s" % mt.group(1)] = rule
    for k, r in letters.items():
        if k in cons:
            cons[k][0] = r
    extra["want"] = want
    for ln in open(os.path.join(d, "skew.log")):
        me = re.search(r"element cost: (\d+) ps per bd_delay link", ln)
        if me:
            extra["t_elem"] = int(me.group(1))
        elif "element cost:" in ln and "falling" in ln:
            extra["t_elem"] = "fallback"
    for ln in lines:
        ml = re.match(r"^link cost\s+one more link costs (\d+)-(\d+) ps .* (\d+) chains of 2\+ links", ln)
        if ml:
            extra["link"] = (int(ml.group(1)), int(ml.group(2)), int(ml.group(3)))
    return cons, extra


if REF.endswith(".json"):
    ref, rx = {k: (v + [None] * 4)[:4] for k, v in json.load(open(REF)).items()}, {}
else:
    ref, rx = ref_from_dir(REF)
cpp, extra, cwant, ctext = {}, {}, {}, {}
for ln in open(TSV):
    f = ln.rstrip("\n").split("\t")
    key, rule, status, margin, knob = f[:5]
    text = f[5] if len(f) > 5 else ""
    if status == "ok":
        cpp[key] = [rule, float(margin), None if knob == "-" else knob]
        ctext[key] = text
        mw = re.search(r"  want (\d+) \(", text)
        if key.startswith("A ") and mw:
            cwant[key[2:]] = int(mw.group(1))
    else:
        fam = family(key).rstrip("?")
        extra["%s:%s" % (fam, status)] = extra.get("%s:%s" % (fam, status), 0) + 1

only_ref = sorted(set(ref) - set(cpp))
only_cpp = sorted(set(cpp) - set(ref))
both = sorted(set(ref) & set(cpp))
diffs = [(k, ref[k][1], cpp[k][1]) for k in both if ref[k][1] != cpp[k][1]]
knobs = [(k, ref[k][2], cpp[k][2]) for k in both if ref[k][2] != cpp[k][2]]
rules = [(k, ref[k][0], cpp[k][0]) for k in both if ref[k][0] != cpp[k][0]]
# tolerance: 1 ps (the reference prints int() of a margin the C++ keeps whole).  Rule J truncates twice -- the shared
# part c = int(min(...)) inside, then int(margin) -- so its full-precision margin may sit up to 1 + (GUARD_HI -
# GUARD_LO) x frac(c) < 1.2 ps above the reference's (d/dc of GL (early - c) - GH (late - c) is GH - GL = 0.2).
def tol(k):
    return 1.2 if k.startswith("J ") else 1.0


n1 = [d for d in diffs if abs(d[1] - d[2]) > tol(d[0])]
nj = sum(1 for d in diffs if d[0].startswith("J ") and 1 < abs(d[1] - d[2]) <= 1.2)
fam_n, fam_bad = {}, {}
for k in set(ref) | set(cpp):
    fam_n[family(k)] = fam_n.get(family(k), 0) + 1
for k in set(only_ref + only_cpp + [d[0] for d in n1] + [x[0] for x in knobs] + [x[0] for x in rules]):
    fam_bad[family(k)] = fam_bad.get(family(k), 0) + 1
# prices
pr = []
if ERR and os.path.exists(ERR):
    es = open(ERR).read()
    me = re.search(r"prices: element (\S+) ps \((\w+)\)", es)
    if me and "t_elem" in rx:
        ok = (rx["t_elem"] == "fallback") == (me.group(2) == "fallback") and (
            rx["t_elem"] == "fallback" or float(me.group(1)) == rx["t_elem"])
        pr.append("t_elem %s" % ("ok" if ok else "DIFF ref %s cpp %s" % (rx["t_elem"], me.group(1))))
    ml = re.search(r"one more link costs (\d+)-(\d+) ps \((\d+) chains", es)
    if "link" in rx:
        got = tuple(int(x) for x in ml.groups()) if ml else None
        pr.append("link cost %s" % ("ok" if got == rx["link"] else "DIFF ref %s cpp %s" % (rx["link"], got)))
wbad = []
if rx.get("want"):
    for lab, w in sorted(rx["want"].items()):
        if lab in cwant and cwant[lab] != w:
            wbad.append((lab, w, cwant[lab]))
    pr.append("want %d/%d%s" % (sum(1 for l in rx["want"] if l in cwant) - len(wbad), len(rx["want"]),
                                " (%d differ)" % len(wbad) if wbad else ""))
price_ok = all(" DIFF " not in x and "DIFF" not in x for x in pr)
same = not (only_ref or only_cpp or n1 or knobs or rules)
maxd = max((abs(a - b) for _, a, b in diffs), default=0)
m3 = " ".join("%s:%d/%d" % (f, fam_n.get(f, 0) - fam_bad.get(f, 0), fam_n.get(f, 0)) for f in M3)
print("%s rows ref %d cpp %d | only_ref %d only_cpp %d | max|d| %g >tol %d (J in (1,1.2]: %d) | knob %d rule %d | %s | "
      "prices %s | cpp extra %s" % ("SAME" if same else "DIFFERS", len(ref), len(cpp), len(only_ref), len(only_cpp),
                        round(maxd, 3), len(n1), nj, len(knobs), len(rules), m3, "; ".join(pr) or "-",
                        " ".join("%s=%d" % kv for kv in sorted(extra.items()))))
for k in only_ref[:25]:
    print("  only in ref: %s %s" % (k, ref[k]))
for k in only_cpp[:25]:
    print("  only in cpp: %s %s  | %s" % (k, cpp[k], ctext.get(k, "")[:300]))
for k, a, b in sorted(n1, key=lambda x: -abs(x[1] - x[2]))[:25]:
    print("  margin %s: ref %g cpp %g (%+g)  ref[%s] | cpp %s" % (k, a, b, round(b - a, 3), ref[k][3],
                                                                ctext.get(k, "")[:300]))
for k, a, b in knobs[:25]:
    print("  knob %s: ref %s cpp %s" % (k, a, b))
for k, a, b in rules[:25]:
    print("  rule %s: ref %s cpp %s" % (k, a, b))
for lab, a, b in wbad[:25]:
    print("  want %s: ref %s cpp %s" % (lab, a, b))
sys.exit(0 if same and price_ok else 1)
