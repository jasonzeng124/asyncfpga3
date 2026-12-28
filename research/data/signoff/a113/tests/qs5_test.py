#!/usr/bin/env python3
"""qs5_test.py TREE OUT [--neg] -- formal A113 Q-S5 (Lean join_breaks_interior / join_dip_bound): an A'j row whose
capture waits on a join with inputs 1500 -> 3600 and 1700 -> 3400 ps (FAST -> SLOW) against data 1690 -> 3590 ps is +10
at both corners and -90 at t = 1/2. The sign-off must not pass it: research/tools/signoff_joindip.py must report dip
|2100 - 1700| / 4 = 100 and the row FAIL (+10 - 100 = -90). Synthetic signoff_audit result dirs (the TSVs and the min
runs' aj_joins). HEAD (no join bound: the row passes at +10 / +10): FAIL. --neg: the patched tool with the dip forced to
0: FAIL. Also checks the dip against a brute force over t in [0, 1] (the true minimum, -90)."""
import csv, json, os, pathlib, subprocess, sys
tree, out = sys.argv[1], pathlib.Path(sys.argv[2])
neg = "--neg" in sys.argv
so = out / "so"
for corner, (t1, t2, td) in (("fast", (1500, 1700, 1690)), ("slow", (3600, 3400, 3590))):
    (so / corner / "min").mkdir(parents=True, exist_ok=True)
    (so / corner / "min" / "result.json").write_text(json.dumps({"r": {"aj_joins": {"P": [["J/O6", [["J/I0", t1],
                                                                                              ["J/I1", t2]]]]}}}))
    m = max(t1, t2) - td
    with open(so / (corner + ".tsv"), "w") as f:
        f.write("key\trule\tstatus\ta_nocrpr\tb_crpr\n")
        f.write("A'j P\tA\tgate\t%d\t%d\n" % (m, m))
true_min = min(max(1500 + (3600 - 1500) * t, 1700 + (3400 - 1700) * t) - (1690 + (3590 - 1690) * t)
               for t in [i / 1000 for i in range(1001)])
tool = os.path.join(tree, "research", "tools", "signoff_joindip.py")
if not os.path.exists(tool):
    print("FAIL Q-S5 join dip: no join bound in this tree (the row passes at +10 / +10; true minimum %+.0f)" % true_min)
    sys.exit(1)
code = "import runpy, sys; sys.argv = [%r, %r]; " % (tool, str(so))
if neg:
    code += "sys.path.insert(0, %r); import signoff_joindip as J; J.dip_of = lambda a, b: (0.0, 0.0, []); J.main()" % \
        os.path.dirname(tool)
else:
    code += "runpy.run_path(%r, run_name='__main__')" % tool
r = subprocess.run([sys.executable, "-c", code], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
rows = list(csv.DictReader(open(so / "joindip.tsv"), delimiter="\t")) if (so / "joindip.tsv").exists() else []
row = rows[0] if rows else {}
ok = row.get("verdict_b") == "FAIL" and row.get("dip") == "100" and float(row.get("b_dip") or 0) <= true_min
print("%s Q-S5 join dip: corners +10 / +10, tool dip %s, b - dip %s, verdict %s (true minimum over t %+.0f)%s" % (
    "PASS" if ok else "FAIL", row.get("dip"), row.get("b_dip"), row.get("verdict_b"), true_min,
    "" if r.returncode == 0 else "; tool exit %d: %s" % (r.returncode, r.stderr[-200:])))
sys.exit(0 if ok else 1)
