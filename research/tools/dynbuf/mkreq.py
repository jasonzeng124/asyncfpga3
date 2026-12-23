#!/usr/bin/env python3
"""mkreq.py WAVE SCOPE PLACEMENTS OUTDIR REQDIR [PICKS] -- the routes file and the farm request files of dynbuf_all.
WAVE om:     on-merges seeds 1-5 of every kernel/front whose on-merges reproduced its staged front (front = that staged
             front, the circuit the static table routes) -> routes_om.tsv, requests dynbuf_om<a..>.
WAVE f20 / f22: seed 1 of every distinct fpga20 / fpl22 placement whose kind_rep is 'rep' (placements.tsv) ->
             routes_f20.tsv / routes_f22.tsv, requests dynbuf_f20<a..> / dynbuf_f22<a..>. GLS sample (fixed here, before
             any route): per kernel, its rep of this algorithm with the most FIFO_BREAK_NONE buffers (then most buffers,
             smallest CP), seed 1: tables column gets ',gls'.
WAVE alt:    seed 1 of every 'alt' placement (an equal-cost MILP optimum: the same algorithm, cycles and buffer census as
             a rep solved at a smaller CP) -> routes_alt.tsv, dynbuf_alt<a..> (optional).
WAVE pick:   seeds 2-5 of each kernel's seed-1 pick (PICKS: "kernel staged" lines, pick.py pick; on-merges picks need
             nothing), GLS on seed 2 of every pick -> routes_pick.tsv, dynbuf_pick<a..>.
Rows are ordered x8 (u8) first, then the rest; requests of at most 240 tasks; mem 32G for x8 rows, 16G otherwise."""
import os, sys

PASS, SCOPE, PLC, OUTD, REQD = sys.argv[1:6]
PICKS = sys.argv[6] if len(sys.argv) > 6 else None
TIME = int(os.environ.get("REQ_TIME", "45" if PASS == "om" else "60"))
scope = [l.rstrip("\n").split("\t") for l in open(SCOPE) if l.strip() and not l.startswith("#")]
plc = [l.rstrip("\n").split("\t") for l in open(PLC) if l.strip() and not l.startswith("#")]
refused = {tuple(l.split("\t")[:2]): l.rstrip("\n").split("\t")[3] for l in open(os.path.join(os.path.dirname(PLC), "refused.tsv"))
           if l.strip() and not l.startswith("#")}
rows = []   # (mclass, kernel, seed, form, front, manifest, env, tables)
MILP = lambda staged: ("front_milp/" + staged, "-")
if PASS == "om":
    for kf, k, form, front, fx, mf, env, st in scope:
        if refused.get((k, front), "").startswith("on-merges"):
            continue   # its on-merges did not reproduce the staged front: no row of this kernel/front
        for s in range(1, 6):
            rows.append((form == "u8", k, s, form, front, mf, env, "dynbuf_om"))
elif PASS in ("f20", "f22"):
    A = {"f20": "fpga20", "f22": "fpl22"}[PASS]
    best = {}
    for p in plc:
        k, front, form, env, mf, staged, name, alg, cp, arms, cyc, nbuf, census, kg, rep, h = p
        if rep != "rep" or alg != A:
            continue
        nfifo = sum(int(x.split(":")[1]) for x in census.split(",") if x.startswith("FIFO_BREAK_NONE:"))
        key = (-nfifo, -int(nbuf), float(cp), front)
        if k not in best or key < best[k][0]:
            best[k] = (key, staged)
    gls = {(k, v[1]) for k, v in best.items()}
    for p in plc:
        k, front, form, env, mf, staged, name, alg, cp, arms, cyc, nbuf, census, kg, rep, h = p
        if rep == "rep" and alg == A:
            rows.append((form == "u8", k, 1, form, "front_milp/" + staged, "-", env,
                         "dynbuf_%s:%s:%s" % (PASS, alg, cp) + (",gls" if (k, staged) in gls else "")))
elif PASS == "alt":
    for p in plc:
        k, front, form, env, mf, staged, name, alg, cp, arms, cyc, nbuf, census, kg, rep, h = p
        if rep == "alt":
            rows.append((form == "u8", k, 1, form, "front_milp/" + staged, "-", env, "dynbuf_alt:%s:%s" % (alg, cp)))
elif PASS == "pick":
    pk = {tuple(l.split()[:2]) for l in open(PICKS) if l.strip() and not l.startswith("#")}
    for p in plc:
        k, front, form, env, mf, staged, name, alg, cp, arms, cyc, nbuf, census, kg, rep, h = p
        if (k, staged) in pk and rep != "om":
            for s in range(2, 6):
                rows.append((form == "u8", k, s, form, "front_milp/" + staged, "-", env,
                             "dynbuf_pick:%s:%s" % (alg, cp) + (",gls" if s == 2 else "")))
else:
    sys.exit("unknown wave " + PASS)
rows.sort(key=lambda r: (not r[0], r[1], r[4] != r[4].split("/")[0], r[4], r[2]))
# ONE manifest for every front a row reads, paths relative to $SHARED/dyn38: the MILP placements' (stage2.py) and the
# on-merges fronts' lines copied from their own committed manifests (as dynsta_a21 checked them), so the request does not
# depend on those campaign folders staying unarchived; the body re-roots a row's lines at its front dir
import subprocess
FM = os.path.join(OUTD, "fronts_manifest.sha256")
if PASS == "pick":
    # pass 2 reads the committed manifest of pass 1 (the on-merges campaign manifests may be archived by then); every
    # pick row's front must have lines in it
    have = open(FM).read()
    miss = sorted({r[4] + "/" + r[1] for r in rows if "  ./%s/%s/" % (r[4], r[1]) not in have})
    if miss:
        sys.exit("mkreq: no lines in %s for %s" % (FM, " ".join(miss)))
    man = None
else:
    man = [l for l in open(os.path.join(OUTD, "front_milp_manifest.sha256"))]
for kf, k, form, front, fx, mf, env, st in (scope if man is not None else []):
    if refused.get((k, front), "").startswith("on-merges"):
        continue
    src = subprocess.run(["git", "-C", os.environ["R"], "show", "origin/claude/research:" + mf], capture_output=True, text=True, check=True).stdout
    got = [l for l in src.splitlines() if l.split("  ", 1)[-1].startswith("./%s/" % k)]
    if not got:
        sys.exit("mkreq: no lines for %s in %s" % (k, mf))
    man += ["%s  ./%s/%s\n" % (l.split("  ", 1)[0], front, l.split("  ", 1)[1][2:]) for l in got]
if man is not None:
    man = sorted(set(man), key=lambda l: l.split("  ", 1)[1])
    open(FM, "w").writelines(man)
rows = [r[:5] + ("research/data/dynbuf/m/%s.sha256" % r[4].replace("/", "__"),) + r[6:] for r in rows]
rf = os.path.join(OUTD, "routes_%s.tsv" % PASS)
with open(rf, "w") as fo:
    fo.write("# n\tkernel\tseed\tform\tfront\tmanifest\tenv\tref_sta_ps\tref_edge_ps\ttables (helper dynbuf2 mkreq.py wave %s; "
             "front_milp/* = a staged MILP placement; manifest = derived by the request body from "
             "research/data/dynbuf/fronts_manifest.sha256)\n" % PASS)
    for i, r in enumerate(rows, 1):
        fo.write("\t".join(map(str, (i, r[1], r[2], r[3], r[4], r[5], r[6], "-", "-", r[7]))) + "\n")
# requests: x8 rows, then chunks of <= 240
chunks, cur, cls = [], [], None
for i, r in enumerate(rows, 1):
    if cur and (r[0] != cls or len(cur) == 240):
        chunks.append((cls, cur))
        cur = []
    cls = r[0]
    cur.append(i)
if cur:
    chunks.append((cls, cur))
base = "dynbuf_" + PASS
HD = os.path.dirname(os.path.abspath(__file__))
RQ = os.path.join(HD, "req")   # the request headers and the route body (research/tools/dynbuf/req/)
hdr = open(os.path.join(RQ, "header_%s.txt" % {"f20": "milp", "f22": "milp"}.get(PASS, PASS))).read() \
    + open(os.path.join(RQ, "header_common.txt")).read()
# placeholders: the wave's own numbers, then OUTDIR/header_vars.txt (KEY<TAB>value: the start-test's result, the date of
# the manifest check); a placeholder left unfilled stops here (no request goes out with one)
import re, time
okf = [x for x in scope if not refused.get((x[1], x[3]), "").startswith("on-merges")]
hv = dict(DATE=time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()), NKF=str(len(okf)), NK=str(len({x[1] for x in okf})),
          NROWS=str(len(rows)), NGLS=str(sum(1 for r in rows if r[7].endswith(",gls"))), WAVE=PASS, TIME=str(TIME),
          ALG={"f20": "fpga20", "f22": "fpl22"}.get(PASS, "-"), PREDDATE="2026-12-23T07:17:18Z")
vf = os.path.join(OUTD, "header_vars.txt")
if os.path.exists(vf):
    hv.update((a, b.replace("\\n", "\n")) for a, b in (l.rstrip("\n").split("\t", 1) for l in open(vf) if "\t" in l and not l.startswith("#")))
for kk, vv in hv.items():
    hdr = hdr.replace("@%s@" % kk, vv)
left = sorted(set(re.findall(r"@[A-Z]+@", hdr)))
if left:
    sys.exit("mkreq: header placeholders not filled: " + " ".join(left) + " (OUTDIR/header_vars.txt)")
body = open(os.path.join(RQ, "route_body.sh")).read()
names = []
for j, (x8, ids) in enumerate(chunks):
    nm = base + "abcdefghijklmnopqrstuvwxyz"[j]
    names.append(nm)
    arr = "%d-%d" % (ids[0], ids[-1])
    txt = "#!/bin/bash\n#CLUSTER array=%s cores=2 mem=%s time=%d\n" % (arr, "32G" if x8 else "16G", TIME)
    txt += "# %s: tasks %s of %s (%d rows, %s); the other parts of this wave: @PARTS@\n" % (
        nm, arr, os.path.relpath(rf, os.path.dirname(os.path.dirname(OUTD))) if False else "research/data/dynbuf/routes_%s.tsv" % PASS,
        len(ids), "x8 forms, mem 32G" if x8 else "x2 / x4 / p8 forms, mem 16G")
    txt += hdr + body.replace("@NAME@", nm).replace("@ROUTES@", "research/data/dynbuf/routes_%s.tsv" % PASS)
    open(os.path.join(REQD, nm + ".sh"), "w").write(txt)
for nm in names:
    p = os.path.join(REQD, nm + ".sh")
    s = open(p).read().replace("@PARTS@", " ".join(n for n in names if n != nm) or "none")
    open(p, "w").write(s)
print("wave %s: %d rows (%d x8), requests %s" % (PASS, len(rows), sum(1 for r in rows if r[0]),
      ", ".join("%s=%d" % (n, len(c[1])) for n, c in zip(names, chunks))))
