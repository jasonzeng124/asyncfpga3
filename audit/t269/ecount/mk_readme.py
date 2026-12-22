#!/usr/bin/env python3
"""T269 ecount: README.md = README_head.md + README_tail.md with the numbers and tables filled in from the outputs."""
import csv, subprocess, time
E = "/tmp/bot/t269/ecount/"
S = list(csv.DictReader(open(E + "b_sum.tsv"), delimiter="\t"))
R = list(csv.DictReader(open(E + "b_rows.tsv"), delimiter="\t"))
L = list(csv.DictReader(open(E + "b_lines_of.tsv"), delimiter="\t"))
routes = []
for s in S:
    if s["route"] not in routes:
        routes.append(s["route"])
full = [r for r in routes if len([s for s in S if s["route"] == r and s.get("neg_1/1")]) == 3]
neg = lambda c: sum(1 for r in full for s in S if s["route"] == r and s["corner"] == c
                    and not s["neg_0.772/1.155"].startswith("0/"))
kr = [r for r in R if r["kernel_row"] == "1" and r["route"] in full and r["ratio_S/R"] != "inf"]
q = max(kr, key=lambda r: float(r["ratio_S/R"]))
qq = float(q["ratio_S/R"])
nneg = [l for l in L if int(l["m_0.772/1.155"]) < 0]
non = [l for l in nneg if l["E_bound_lines_on_req_leg"] not in ("-", "?")]
xcr = sorted({l["route"] for l in L})
seed1 = []
for r in csv.DictReader(open(E + "census_routes.tsv"), delimiter="\t"):
    if r["seed"] == "1" and "NO SPEC" not in r["note"]:
        seed1.append((r["kernel"], r["form"], r["spec"]))
built = set()
for x in open(E + "routes_b.txt").read().split():
    n, k, s, f = x.split(":")
    if n in full:
        built.add((k, f))
notdone = ["%s %s" % (k, f) for (k, f, sp) in seed1 if (k, f) not in built]
h = open(E + "README_head.md").read()
t = open(E + "README_tail.md").read()
rep = {
    "@@TIME@@": time.strftime("%H:%M", time.gmtime()),
    "@@NB@@": str(len(full)), "@@NFM@@": str(neg("fastmin")), "@@NME@@": str(neg("meas")), "@@NSM@@": str(neg("slowmax")),
    "@@QMAX@@": "%.4f" % qq,
    "@@QWHERE@@": "%s, %s, %s; t_req %s, t_sel %s, t_c %s" % (q["route"], q["corner"], q["req_pin"].replace("$", "\\$"),
                                                         q["t_req"], q["t_sel"], q["t_c"]),
    "@@QRAW@@": q["m_1/1"], "@@Q90@@": ("+" if int(q["m_0.9/1.1"]) >= 0 else "") + q["m_0.9/1.1"],
    "@@QPCT@@": "%.1f" % ((1 / qq - 1) * 100), "@@QA@@": "%.3f" % (2 * qq / (1 + qq)), "@@QB@@": "%.3f" % (2 / (1 + qq)),
    "@@NONE@@": str(len(non)), "@@NNEG@@": "%d (on the %d routes whose walks were dumped: %s)" % (
        len(nneg), len(xcr), ", ".join(xcr)),
    "@@PROV@@": "```\n" + subprocess.run(["bash", E + "provenance.sh"], capture_output=True, text=True).stdout + "```",
    "@@BREP@@": open(E + "b_report.md").read(),
    "@@CMP@@": subprocess.run(["python3", "-I", E + "cmp_census.py", E + "census_routes.tsv", E + "b_sum.tsv",
                               E + "routes_b.txt"], capture_output=True, text=True).stdout,
    "@@NOTDONE@@": "%d of the %d seed-1 shipped routes (both tables, specs present) were rebuilt and measured; not "
                   "rebuilt (time): %s." % (len(full), len(seed1), ", ".join(notdone)),
}
for k, v in rep.items():
    h = h.replace(k, v)
    t = t.replace(k, v)
import sys
open(sys.argv[1] if len(sys.argv) > 1 else "/tmp/bot/repo/audit/t269/ecount/README.md", "w").write(h + t)
print("README: %d routes, fastmin %s meas %s slowmax %s, qmax %.4f, neg rows %d on E-bound %d" % (
    len(full), neg("fastmin"), neg("meas"), neg("slowmax"), qq, len(nneg), len(non)))
