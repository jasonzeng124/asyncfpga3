#!/usr/bin/env python3
"""fill.py -- put check 2's table, the flow-build lines and the band lines into scratch/rw/README.md (placeholders
CHECK2_TABLE, FLOW_LINES, BAND_LINES), from runs/rw/chk2.log, runs/rw/cmp_ID.txt, runs/rw/round_ID.txt, runs/rw/band.log."""
import os, re
N = os.path.expanduser("~/dev2/proj/afpga-npnr"); O = N + "/runs/rw"
ids = "tm_r1 tm_r2 tm_r3 tm_r4 pr_r1 pr_r2 pr_r3 pr_r4 pr_r5 pr_r6 cl_r1 cl_r4".split()
log = open(O + "/chk2.log").read().splitlines()
rows = ["| round | status (Python = C++ round = v341b) | runs matched slow / fast | W rows equal slow / fast (per run) | families E,A,B,J,C,Ch,S,W | verdict / signoff / sizes / negative_sized | merge, dip gate | round files vs Python | vs m11's files |",
        "|---|---|---|---|---|---|---|---|---|"]
for i in ids:
    L = [l for l in log if (" %s: ref " % i) in l]
    if not L:
        rows.append("| %s | not run | | | | | | | |" % i); continue
    l = L[0]
    st = re.search(r"ref (\S+ \d+) \(v341b (\S+ \d+)\)", l)
    rs = re.search(r"round: status.txt (\S+): (\S+ \d+)", l)
    m11 = re.search(r"cmp (\S+), round (\S+)$", l)
    c = open(O + "/cmp_%s.txt" % i).read()
    runs = re.findall(r"runs: python (\d+), c\+\+ (\d+), matched (\d+), only python (\d+), only c\+\+ (\d+); matched runs with a checked row differing (\d+)", c)
    W = re.findall(r"^W +checked rows +(\d+) +\(b\) equal +(\d+) .*in one run only (\d+) +how differs (\d+)", c, re.M)
    res = re.findall(r"RESULT (\S+)", c)
    files = [("verdict.tsv SAME" in x) for x in c.split("== ")[1:3]]
    so = c.count("signoff.txt SAME"); sz = c.count("sizes.vh SAME") ; ns = c.count("negative_sized SAME")
    vd = c.count("verdict.tsv SAME")
    merge = "SAME" if re.search(r"merged a1: sizes.vh SAME", c) and "merged negative_sized (before the dip gate) SAME" in c else "DIFFER"
    gate = "SAME" if c.count("SAME (cols 1-4)") >= 1 and "joindip.tsv SAME" in c and "dip.tsv SAME" in c else "DIFFER"
    r = open(O + "/round_%s.txt" % i).read()
    rd = [x.strip() for x in r.splitlines() if "DIFFER" in x and not x.strip().startswith("corner")]
    rdn = sorted(set(re.sub(r" \(.*", "", re.sub(r"^ *", "", x)).replace(" DIFFER:", "").replace(" DIFFER", "") for x in rd))
    per = "/".join(str(int(w[0]) // int(ru[2])) for w, ru in zip(W, runs)) if W and runs else "?"
    rows.append("| %s | %s = %s = %s | %s | %s (%s) | %s | %d / %d / %d / %d of 2 SAME | %s, %s | DIFFER only: %s | cmp %s, round %s |" % (
        i, st.group(1), rs.group(2) if rs else "?", st.group(2),
        " / ".join("%s of %s/%s" % (ru[2], ru[0], ru[1]) + ("" if ru[3] == ru[4] == ru[5] == "0" else " (!)") for ru in runs),
        " / ".join("%s of %s" % (w[1], w[0]) + ("" if w[2] == w[3] == "0" else " (!)") for w in W), per,
        " / ".join(res), vd, so, sz, ns, merge, gate, ", ".join(rdn) if rdn else "none",
        m11.group(1) if m11 else "?", m11.group(2) if m11 else "?"))
flow = [l.split(" ", 1)[1] for l in log if " flow: " in l or l.startswith(tuple("0123456789")) and ("verdict.tsv flow" in l or "residue:" in l)]
band = open(O + "/band.log").read().strip().splitlines()
band = ["- " + re.sub(r"Command exited.*?;", "", b) if b.startswith("==") else "  - " + b for b in band]
p = N + "/scratch/rw/README.md"; t = open(p).read()
t = t.replace("CHECK2_TABLE", "\n".join(rows)).replace("FLOW_LINES", "\n".join("- " + f for f in flow) or "- (not run)").replace("BAND_LINES", "\n".join(band))
open(p, "w").write(t)
print("\n".join(rows)); print("\n".join(flow)); print("\n".join(band))
