#!/usr/bin/env python3
"""timetab.py TAG... -- one markdown row per offline round of runs/m7b/rd/TAG (round_m7b.sh): process wall / cpu
(/usr/bin/time), the round's stages (rule, race), and per band the engine's cpu split (base, sensitivities, verify),
run counts, and the load average when it started."""
import os, re, sys

D = os.path.expanduser("~/dev2/proj/afpga-npnr/runs/m7b/rd")
print("| round | wall s (proc) | cpu s | stage rule wall / cpu | stage race wall | band 0.20: rule wall; base / sens / verify cpu; runs | band 0.31: the same | load |")
print("|---|---|---|---|---|---|---|---|")
for t in sys.argv[1:]:
    o = os.path.join(D, t)
    try:
        out = open(os.path.join(o, "out.txt")).read()
        tm = open(os.path.join(o, "time.txt")).read().split("\n")[-2]
    except FileNotFoundError:
        print("| %s | missing |" % t)
        continue
    w = re.search(r"wall ([0-9.]+) user ([0-9.]+) sys ([0-9.]+)", tm)
    wall, cpu = float(w.group(1)), float(w.group(2)) + float(w.group(3))
    st = {m.group(1): (float(m.group(2)), float(m.group(3))) for m in re.finditer(r"stage (\w+)\s+([0-9.]+) s wall\s+([0-9.]+) s cpu", out)}
    bands = []
    for m in re.finditer(r"band (0\.\d+): corner SDF ([0-9.]+)s wall; rule ([0-9.]+)s wall, engine cpu ([0-9.]+)s \(base ([0-9.]+), sensitivities ([0-9.]+), verify ([0-9.]+)\), (\d+) run\(s\), (\d+) verify", out):
        bands.append("%s; %s / %s / %s; %s (%s verify)" % (m.group(3), m.group(5), m.group(6), m.group(7), m.group(8), m.group(9)))
    info = open(os.path.join(o, "info.txt")).read()
    ld = re.search(r"load ([0-9. ]+)", info)
    r = st.get("rule", (0, 0))
    print("| %s | %.1f | %.1f | %.1f / %.1f | %.2f | %s | %s | %s |" % (t, wall, cpu, r[0], r[1], st.get("race", (0, 0))[0],
          bands[0] if bands else "-", bands[1] if len(bands) > 1 else "-", ld.group(1).strip() if ld else "?"))
