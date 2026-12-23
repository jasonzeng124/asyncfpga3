#!/usr/bin/env python3
"""lane_table.py LANE_DIR... -- M5: per round of an in-place lane (runs/m5/NAME): status, the sizer's seconds for the
round (summary.txt: nextpnr's write + xray + the round + the edits), the xray pass, and the in-process round by stage
(nextpnr's log lines in rounds.txt), or 'step' when the round ran the step command (a fallback / no INPROC)."""
import glob, os, re, sys

for L in sys.argv[1:]:
    summ = glob.glob(os.path.join(L, "lane/sizer/bq_*/summary.txt"))
    rows = {}
    if summ:
        for ln in open(summ[0]):
            m = re.match(r"round (\d+) (\w+ \d+) .* elements (\d+) seconds ([\d.]+)", ln)
            if m:
                rows[int(m.group(1))] = dict(st=m.group(2), el=m.group(3), sec=float(m.group(4)))
    rt = open(os.path.join(L, "rounds.txt")).read() if os.path.exists(os.path.join(L, "rounds.txt")) else ""
    for m in re.finditer(r"round (\d+): xray in-process .*? total ([\d.]+)s", rt):
        rows.setdefault(int(m.group(1)), {})["xray"] = float(m.group(2))
    for m in re.finditer(r"round (\d+): in-process round: [^;]*; (.*)", rt):
        st = dict((k, (float(w), float(c))) for k, w, c in re.findall(r"(\w+) ([\d.]+)s \(cpu ([\d.]+)s\)", m.group(2)))
        rows.setdefault(int(m.group(1)), {})["ip"] = st
    for m in re.finditer(r"round (\d+): \S+size_step.sh took ([\d.]+)s", rt):
        rows.setdefault(int(m.group(1)), {})["step"] = float(m.group(2))
    print("== %s" % L)
    for r in sorted(rows):
        x = rows[r]
        ip = x.get("ip")
        s = "r%d %-9s el %-4s round %7.1f s; xray %.1f s; " % (r, x.get("st", "?"), x.get("el", "?"), x.get("sec", 0), x.get("xray", 0))
        if ip:
            s += "in-process %.1f s (cpu %.1f): rule %.1f s (cpu %.1f), race %.1f s, rest %.1f s" % (
                ip["total"][0], ip["total"][1], ip["rule"][0], ip["rule"][1], ip["race"][0],
                ip["total"][0] - ip["rule"][0] - ip["race"][0])
        if "step" in x:
            s += "step command %.1f s" % x["step"]
        print(s)
