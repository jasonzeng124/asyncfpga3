#!/usr/bin/env python3
"""mkroutes_kw.py [OUT] -- the re-time's routes (research/data/kwin/README.md): every (kernel, seed) of the headline's rows
(research/data/headline38/ours_v30.tsv, the 37 + digitsum) and of the validation set's (research/data/validation/table/
ours_val.tsv), each the route that SHIPS (its spec column), with the packed vvp reference research/data/speed/gen/suite/
routes.tsv names for that spec (ship's trims, the recorded ship_m0 run) and the recorded bench-inclusive lat_ship.
A row without a reference (ours_v30's digitsum s1: MISSING in the headline) is listed with ref '-' and not tasked.
Cost per task (est_min, wall at 2 cores) from the generator suite's own farm tasks of the same route (gensuite_a/b/c/v:
results/gensuite_P/N/cost.tsv on origin/claude/cluster, fetched first): rebuild + oracle + mkrung:ship + env:ship +
gen:ship + gcc:ship + run:ship_m0 (step 1, meas) + env:ship + gen:ship + 1.5 x run:ship_m0 (step 2, smax: same events,
longer simulated time) + 3 min copy-out. Columns: n set kernel seed form spec ref lat_ship_rec src est_min cost_src."""
import csv, subprocess, sys
OUT = sys.argv[1] if len(sys.argv) > 1 else "research/data/kwin/routes_kw.tsv"
RT = [l.rstrip("\n").split("\t") for l in open("research/data/speed/gen/suite/routes.tsv") if not l.startswith("#")]
bysp = {r[5]: r for r in RT}
X2 = {}   # spec -> [(req, task)] of the x2 parts (gensuite_x2a / x2c / x2r: the routes the first parts refused or cut)
for l in open("research/data/speed/gen/suite/routes_x2.tsv"):
    f = l.rstrip("\n").split("\t")
    if not l.startswith("#") and len(f) > 6 and f[0].startswith("gensuite_"):
        X2.setdefault(f[6], []).append((f[0], f[1]))


def cost(req, n):
    r = subprocess.run(["git", "show", "origin/claude/cluster:results/%s/%s/cost.tsv" % (req, n)], capture_output=True, text=True)
    if r.returncode:
        return None
    c = {}
    for l in r.stdout.splitlines():
        f = l.split("\t")
        if len(f) >= 2:
            try:
                c[f[0]] = c.get(f[0], 0.0) + float(f[1])
            except ValueError:
                pass
    need = ["rebuild", "mkrung:ship", "env:ship", "run:ship_m0"]
    if any(x not in c for x in need):
        return None
    g = c.get("gen:ship", 2) + c.get("gcc:ship", 60)
    s = c["rebuild"] + c.get("oracle", 0) + c["mkrung:ship"] + c["env:ship"] + g + c["run:ship_m0"] \
        + c["env:ship"] + c.get("gen:ship", 2) + 1.5 * c["run:ship_m0"] + 180
    return s / 60.0


rows = []
for st, f in (("h", "research/data/headline38/ours_v30.tsv"), ("v", "research/data/validation/table/ours_val.tsv")):
    for h in csv.DictReader(open(f), delimiter="\t"):
        r = bysp.get(h["spec"])
        ref = r[6] if r and r[6] != "-" else "-"
        e, cs = None, "-"
        if r and ref != "-":
            for q, t in [("gensuite_" + r[1], r[0])] + X2.get(h["spec"], []):
                e = cost(q, t)
                if e:
                    cs = "%s/%s" % (q, t); break
        rows.append([st, h["kernel"], h["seed"], h.get("form", "?"), h["spec"], ref, h["lat_ship"],
                     "%s/%s" % (h["part"], h["task"]), "%.0f" % e if e else "NA", cs])
# a route with no farm cost of its own: the largest of the same kernel's routes, else of every route (noted in cost_src)
kmax, gmax = {}, max(float(x[8]) for x in rows if x[8] != "NA")
for x in rows:
    if x[8] != "NA":
        kmax[x[1]] = max(kmax.get(x[1], 0), float(x[8]))
for x in rows:
    if x[8] == "NA" and x[5] != "-":
        x[8], x[9] = "%.0f" % kmax.get(x[1], gmax), "max-of-%s" % ("kernel" if x[1] in kmax else "all")
with open(OUT, "w") as o:
    o.write("# n\tset\tkernel\tseed\tform\tspec\tref\tlat_ship_rec\tsrc\test_min\tcost_src (mkroutes_kw.py; n = the task number in the "
            "re-time request; ref '-' = not tasked)\n")
    n = 0
    for x in rows:
        if x[5] == "-":
            o.write("-\t" + "\t".join(x) + "\n")
            continue
        n += 1
        o.write("%d\t%s\n" % (n, "\t".join(x)))
print("%d tasks, %d without a reference" % (n, sum(1 for x in rows if x[5] == "-")), file=sys.stderr)
