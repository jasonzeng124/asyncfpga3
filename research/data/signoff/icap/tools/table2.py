#!/usr/bin/env python3
"""table.py RUNS_DIR: the margins table (today per band: binding term + all terms; sign-off a / b / c per corner) and the
verdicts before / after, from final/ca, final/so and ca/*_base_*."""
import csv, pathlib, re, sys
R = pathlib.Path(sys.argv[1])
routes = ["gather_s4", "mul_s1", "memsum_s1", "binary_search_s1"]
RE_S = re.compile(r"^  S\s+(-?\+?\d+)\s+(\S+) from (\S+) \((\S+)\): (.*?) >= .*\[(.*)\]")
print("| route | S row (L controller) | station / uco line | today 0.20 | today 0.31 | SLOW a / b / c | FAST a / b / c |")
print("|---|---|---|---|---|---|---|")
for r in routes:
    rows = {}
    for b in ("0.20", "0.31"):
        for ln in open(R / "final2/ca" / ("%s_pat_%s" % (r, b)) / "report.txt"):
            m = RE_S.match(ln)
            if m:
                k = m.group(2).replace("bridge_i.udut.", "")
                d = rows.setdefault(k, {"st": "%s / %s" % (m.group(3).replace("bridge_i.udut.", ""),
                                                            m.group(4).replace("bridge_i.udut.", ""))})
                terms = dict((t.split()[0], int(t.split()[1])) for t in m.group(6).split(", "))
                bind = min(terms, key=terms.get)
                d[b] = "%+d (%s; %s)" % (int(m.group(1)), bind, ", ".join("%s %+d" % (t, v) for t, v in sorted(terms.items()) if t != bind))
    for c in ("slow", "fast"):
        for row in csv.DictReader(open(R / "final2/so" / r / ("%s.tsv" % c)), delimiter="\t"):
            if row["rule"] == "S":
                k = row["key"][2:].replace("bridge_i.udut.", "")
                rows.setdefault(k, {})[c] = "%s / %s / %s" % (row["a_nocrpr"], row["b_crpr"], row["c_onevalue"])
    for k, d in sorted(rows.items()):
        print("| %s | %s | %s | %s | %s | %s | %s |" % (r, k, d.get("st", "-"), d.get("0.20", "-"), d.get("0.31", "-"),
                                                        d.get("slow", "-"), d.get("fast", "-")))
print()
print("| route | band | base (fe346cfc81 + xray_fastmax + a113v2) verdict | patched verdict | wall base / patched (s) |")
print("|---|---|---|---|---|")
for r in routes:
    for b in ("0.20", "0.31"):
        def v(p):
            ln = open(p / "verdict.tsv").readline()
            m = re.search(r"verdict ([A-Z ]+): (\d+) sized row\(s\) below slack, \d+ other gating row\(s\) \(([^)]*)\)", ln)
            return "%s (sized below slack %s; gating %s)" % (m.group(1), m.group(2), m.group(3))
        def t(p):
            m = re.search(r"^time (\S+) s", open(str(p) + ".txt").read(), re.M)
            return m.group(1) if m else "?"
        pb, pp = R / "final2/ca" / ("%s_base_%s" % (r, b)), R / "final2/ca" / ("%s_pat_%s" % (r, b))
        print("| %s | %s | %s | %s | %s / %s |" % (r, b, v(pb), v(pp), t(pb), t(pp)))
