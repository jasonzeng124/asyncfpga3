#!/usr/bin/env python3
"""tally.py RESULTS_DIR -- auditor: recompute the kwin_hr tallies from the raw result.txt / task.txt / halfread.txt."""
import os, re, sys
D = sys.argv[1]
print("task route kernel seed form NEG status verdict_meas verdict_smax kwin_smax_ps tail_status_smax ctl halfread_smax(late->cells) old_run")
old = {"12": "kwin_ship_x8/12", "41": "kwin_ship/41", "148": "kwin_ship/148", "149": "kwin_ship/149", "5": "kwin_ship_cpl/5"}
cnt = {}
for t in sorted((x for x in os.listdir(D) if x.isdigit()), key=int):
    r = dict(re.findall(r"(\w+)=(\S+)", open(os.path.join(D, t, "result.txt")).read()))
    task = open(os.path.join(D, t, "task.txt")).read()
    neg = re.search(r"NEG: (\S+)", task); neg = neg.group(1) if neg else "-"
    hr = [l for l in open(os.path.join(D, t, "halfread.txt")) if "/smax/env/" in l and "half-period read" in l]
    m = re.search(r"\): (\d+) interior.*?-> (\d+) cells", hr[0]) if hr else None
    o = old.get(r.get("route"), "?")
    print(t, r.get("route"), r["kernel"], r["seed"], r.get("form"), neg, r["status"], r["verdict_meas"], r["verdict_smax"],
          r["kwin_smax_ps"], r["tail_status_smax"], "%s/%s" % (r.get("ctl_fail"), r.get("ctl_flip")),
          ("%s->%s" % m.groups()) if m else ("NOT-CHECKED" if hr and "NOT CHECKED" in hr[0] else "?"), o)
    key = (neg != "-", r["status"]); cnt[key] = cnt.get(key, 0) + 1
print("tally:", {("NEG" if k[0] else "fix") + ":" + k[1]: v for k, v in sorted(cnt.items())})
