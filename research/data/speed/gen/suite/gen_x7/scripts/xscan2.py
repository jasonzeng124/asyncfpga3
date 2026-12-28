# xscan2.py REPO: from xlines.tsv (xscan.py), per run: was its benchres compared with vvp's (the reference's benchres_md5),
# and which x values it printed
import re, sys, collections
R = sys.argv[1]
routes = {}
for l in open(R + "/research/data/speed/gen/suite/routes.tsv"):
    if l.startswith("#"): continue
    f = l.rstrip("\n").split("\t")
    if len(f) > 6 and f[0].isdigit(): routes[("gensuite_" + f[1], int(f[0]))] = (f[2], f[3], f[4], f[6])
runs = collections.OrderedDict()
for l in open("xlines.tsv"):
    part, task, run, b, xf, st, row, vals = l.rstrip("\n").split("\t")
    runs.setdefault((part, int(task), run), []).append((int(b), xf, st, row, vals))
print("# part/task kernel seed form run status_in_rows benchres_vs_vvp n_x_lines x_values(batch:field=value ...)")
for (part, task, run), L in runs.items():
    k, s, form, ref = routes.get((part, task), ("?", "?", "?", ""))
    bm = "?"
    try:
        for l in open(R + "/" + ref):
            m = re.match(r"run %s verdict_md5 (\S+) benchres_md5 (\S+)" % re.escape(run), l)
            if m: bm = "md5-compared" if m.group(2) != "NONE" else "NOT-compared(verdict-line-only)"
    except OSError: pass
    vals = " ".join("b%d:%s" % (b, v.replace(" ", ",")) for b, xf, st, row, v in L)
    print("%s/%d\t%s\ts%s\t%s\t%s\t%s\t%s\t%d\t%s" % (part, task, k, s, form, run, L[0][3], bm, len(L), vals))
