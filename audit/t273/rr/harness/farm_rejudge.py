"""farm_rejudge.py: old (26ab27ce75^) vs new (HEAD) judge38.py on every real ctl sweep log in the cluster results.
The memory dumps were deleted on the farm (dyn_ctl.sh rm -rf mem_p*) and the vec dirs kept no mem/, so arrays cannot be
re-judged: both judges get a copy of the route's vec dir with memgeo EMPTIED (results, cycles, HANG, echo, X parsing and the
new backdoor-message refusal are compared; arrays and COLLISION are not). Prints one line per log whose verdict line differs."""
import glob, os, re, shutil, subprocess, sys
OLD, NEW = "/tmp/bot/t273/rr/old/research/tools/dyn38/judge38.py", "/tmp/bot/t273/rr/rs/research/tools/dyn38/judge38.py"
tmp = "/tmp/bot/t273/rr/farm/vd"
logs = sorted(glob.glob("/tmp/bot/t273/cl/results/*/*/ctl/sweep/p*_m0.log"))
n = same = 0; diff = []; vstat = {}
for lg in logs:
    task = lg.split("/ctl/")[0]
    vds = [d for d in glob.glob(task + "/dyn38/*_s*") if os.path.exists(d + "/vec.exp")]
    if len(vds) != 1 or not os.path.exists(vds[0] + "/est.txt"):
        diff.append("SKIP no-vecdir %s" % lg); continue
    vd = vds[0]
    shutil.rmtree(tmp, ignore_errors=True); os.makedirs(tmp)
    shutil.copy(vd + "/vec.exp", tmp); open(tmp + "/memgeo", "w").write("")
    est = vd + "/est.txt"
    o = subprocess.run([sys.executable, OLD, lg, tmp, est], capture_output=True, text=True).stdout.splitlines()
    w = subprocess.run([sys.executable, NEW, lg, tmp, est], capture_output=True, text=True).stdout.splitlines()
    n += 1
    ho, hn = (o[0] if o else ""), (w[0] if w else "")
    vo = re.search(r"VERDICT (\S+)", ho); vn = re.search(r"VERDICT (\S+)", hn)
    k = ((vo.group(1) if vo else "?"), (vn.group(1) if vn else "?")); vstat[k] = vstat.get(k, 0) + 1
    if ho == hn and o == w: same += 1
    else: diff.append("%s\n   old: %s\n   new: %s" % (lg.replace("/tmp/bot/t273/cl/results/", ""), ho[:220], hn[:220]))
print("logs judged: %d; identical output (old == new, all lines): %d; differing: %d" % (n, same, n - same))
print("verdict pairs (old, new): %s" % sorted(vstat.items(), key=lambda x: -x[1]))
for d in diff: print(d)
