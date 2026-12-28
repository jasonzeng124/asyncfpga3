#!/usr/bin/env python3
"""table64.py -- perline64.log as a table: per judge LEN, META, verdict (first 3 words, or the crash), cycles, lat_sum,
fasm md5, call 2's latmin (n = 255: 63 main iterations + 3 remainder trips), and per-iteration ns vs the control
((latmin_81 - latmin_L) x 12 ns / 63: MEASURED on the bench's 12 ns grid, so +-0.19 ns), and the class of each wrong batch."""
import os, re, subprocess
WD = os.environ["SHARED"] + "/helpers/perline64"
rows = []
for l in open(WD + "/perline64.log"):
    m = re.search(r"^(\S+) fold64 s1 d4 UXORI7=(\d+) META (\d+): (.*)$", l.strip())
    if not m: continue
    t, L, M, rest = m.group(1), int(m.group(2)), int(m.group(3)), m.group(4)
    rd = "%s/perline/fold64_s1/d4_UXORI7_%d/g_m%d" % (WD, L, M)
    br = rd + "/benchres.txt"; lm2 = None
    if os.path.exists(br):
        for x in open(br):
            d = dict(re.findall(r"(\w+)=(\S+)", x))
            if x.startswith("BENCHRES") and d.get("batch") == "2": lm2 = int(d["latmin"])
    cyc = re.search(r" cycles (\d+)", rest); lat = re.search(r"lat_sum=(\S+)", rest); fa = re.search(r"fasm=(\S+)", rest)
    v = rest.split(" lat_sum=")[0]
    cls = ""
    if os.path.exists(br) and not v.startswith("PASS"):
        out = subprocess.run(["python3", WD + "/keep/classify64.py", rd], capture_output=True, text=True).stdout
        cls = " ".join(x for x in out.split()[1:] if not x.endswith(":ok"))
    rows.append((L, M, t, v, cyc.group(1) if cyc else "-", lat.group(1) if lat else "-", fa.group(1) if fa else "-", lm2, cls))
base = {r[1]: r[7] for r in rows if r[0] == 81}.get(0)
print("| UXORI7 | META | verdict | cycles | lat_sum ns | fasm | call 2 latmin | ns / main iteration vs 81 | wrong batches |")
print("|---|---|---|---|---|---|---|---|---|")
for L, M, t, v, c, la, fa, lm2, cls in sorted(rows, key=lambda r: (-r[0], r[1])):
    d = "%.2f" % ((base - lm2) * 12 / 63) if base is not None and lm2 is not None and v.startswith("PASS") else "-"
    print("| %d | %d | %s | %s | %s | %s | %s | %s | %s |" % (L, M, v.replace("|", "/")[:90], c, la, fa, lm2 if lm2 is not None else "-", d, cls or "-"))
