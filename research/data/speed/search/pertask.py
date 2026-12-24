import sys; sys.path.insert(0, "/tmp/bot/speed/search")
from replay import *
dyn = load_dyn()
out = []
for t in dyn:
    for J in (4, 8):
        res = dyn_policy(t, J, "today", "today")
        if not res["unknown"] and set(res["r"].tested) == set(t["rec"]) and res["E"] == t["E"]: break
    else: continue
    b = res["r"]; s = dyn_policy(t, J, "today", "scan", kill=True)
    assert not s["unknown"] and s["E"] == t["E"] and s["FF"] == t["FF"]
    c0, l0 = b.cost(); c1, l1 = s["r"].cost()
    n = len(range(res["fA"] + 25, res["eA"], 25))
    out.append((t["req"], t["tid"], t["kernel"], t["seed"], t["flow"], float(t["mb"]), n, b.runs(), s["r"].runs(), c0, c1, l0, l1))
import statistics
with open("dyn_scan_pertask.tsv", "w") as f:
    f.write("req\ttask\tkernel\tseed\tflow\tsta_gls_ps\twindow_steps\truns_today\truns_scan\tcore_s_today\tcore_s_scan\tlat_s_today\tlat_s_scan\n")
    for o in out: f.write("\t".join(str(int(x)) if isinstance(x, float) else str(x) for x in o) + "\n")
fr = [1 - o[10] / o[9] for o in out]
print("scan+kill core saving per task: median %.0f%%, p90 %.0f%%, max %.0f%%, min %.0f%%" % (100*statistics.median(fr), 100*sorted(fr)[int(0.9*len(fr))], 100*max(fr), 100*min(fr)))
big = sorted(out, key=lambda o: -(o[9]))[:12]
for o in big:
    print("%s/%s %s s%s %s STA %.0f window %d: runs %d->%d core-h %.1f->%.1f latency h %.2f->%.2f" % (o[0], o[1], o[2], o[3], o[4], o[5], o[6], o[7], o[8], o[9]/3600, o[10]/3600, o[11]/3600, o[12]/3600))
