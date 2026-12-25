#!/usr/bin/env python3
"""chk1_table.py -- check 1's table from land.sh's rows.log (only the runs with c082ee83's drivers): per round the
reference status, cmp RESULT SAME count, F / F' / W eq counts per corner, and the round file's SAME / DIFFER with any
DIFFER outside the known in-net candidate list (netsplit_cands.json, netsplit.json, signoff.txt)."""
import re, sys
L = open(sys.argv[1]).read().splitlines()
on = False; rows = {}; rnd = {}
for ln in L:
    if "## rows at" in ln:
        on = "(c082ee83)" in ln; continue
    if not on: continue
    m = re.match(r"\S+ (\w+) ref (.*?): cmp (\d)/2 RESULT SAME, (\d+) DIFFER lines; (.*)", ln)
    if m:
        fam = re.findall(r"(F'?|W) (\d+)/(\d+) eq, (\d+) one-run", m.group(5))
        rows[m.group(1)] = (m.group(2), m.group(3), m.group(4), fam)
    m = re.match(r"\S+\s+round: == (\w+) land round rc=(\d+).*?; (\d+) SAME / (\d+) DIFFER: (.*)", ln)
    if m:
        extra = [f for f in m.group(5).split() if not re.search(r"(netsplit_cands\.json|netsplit\.json|signoff\.txt)$", f)]
        rnd[m.group(1)] = (m.group(2), m.group(3), m.group(4), extra)
order = "tm_r1 tm_r2 tm_r3 tm_r4 pr_r1 pr_r2 pr_r3 pr_r4 pr_r5 pr_r6 cl_r1 cl_r4 if3_r1 a1_r1 lf_r1".split()
print("| round | ref status | cmp RESULT SAME | F slow / fast | F' slow / fast | W slow / fast | round file (rulec_round_compat) |")
print("|---|---|---|---|---|---|---|")
n = 0
for r in order:
    if r not in rows:
        print(f"| {r} | not run | | | | | |"); continue
    st, same, dif, fam = rows[r]
    d = {}
    for f, a, b, one in fam: d.setdefault(f, []).append(f"{a}/{b}" + (f" ({one} one-run)" if one != "0" else ""))
    rr = rnd.get(r)
    rs = ("not compared (land.sh skips if3_r1's round, as m15pre)" if r == "if3_r1" else "no round") if not rr else f"rc {rr[0]}, {rr[1]} SAME / {rr[2]} DIFFER" + (" = the in-net candidate list only" if not rr[3] else f", OTHER: {' '.join(rr[3])}")
    ok = same == "2" and dif == "0" and ((rr and rr[0] == "0" and not rr[3]) or (not rr and r == "if3_r1")) and all(x.split("/")[0] == x.split("/")[1].split()[0] for v in d.values() for x in v)
    n += bool(ok)
    print(f"| {r} | {st} | {same}/2, {dif} DIFFER lines | {' / '.join(d.get('F', []))} | {' / '.join(d.get(chr(70)+chr(39), []))} | {' / '.join(d.get('W', []))} | {rs} |")
print(f"\nrounds all SAME (rows both corners, round file = the known list only): {n} of {sum(r in rows for r in order)} run")
