#!/usr/bin/env python3
"""pass2.py [--results DIR] [--requests DIR] [--patches DIR] [--collect FILE] [--stage p1|pb|p2]... OUTDIR -- the
Dynamatic pass-2 collect (research/data/dynbuf/README_all.md "Pass 2"; helper dyncol round 2, 2026-12-24): which
results directories are candidates is decided HERE, by rule, not by a glob list typed into a README.

Candidates (PROGRAM 4.2: "each side takes its best per kernel by its own static time", so every routed placement of the
current tool set is a candidate -- the alt wave included; main's decision of 2026-12-24, config C):
  scope     every DIR under --results whose request file --requests/DIR.sh has an RT= line naming a routes file under
            research/data/dynbuf/ (the Dynamatic routes; a request without RT=, e.g. dynbuf_milp*, routes nothing).
  stage     by the routes file's name routes_<W>.tsv: W starting with "pick" -> p2 (the held-out seeds); W starting or
            ending with "pb" (ompb, omrpb, pb, pball) -> pb (pick.py --portb-cols); every other W -> p1 (om, f20, f22,
            edn22, alt, omr, f20r, f22r, ...).  No wave is left out by name: alt rows are p1 rows like f20 / f22 rows.
  tool set  every result.txt that carries patches= must carry THE md5 of the dynsta patch set of this tree (--patches,
            concatenated in C order, first 12 hex: the body's PMD5); a DIR whose results carry another md5 is a different
            tool set and is left out (pre-v34.1b dynbuf_* parts); a DIR with this md5 AND another is an error (exit 1).
            A DIR with no patches= at all (launch failures, FLOW-FAILED, still queued) is kept: it adds no figure, and
            supersede.py stops if one of its rows is also another original's row.  A stage with no result.txt of this
            md5 at all is an error (a tree whose patch set no result was routed with).
  reruns    a request whose header (the comment lines above NAME=) says "# <NAME>: RERUN" is a rerun, declared to
            supersede.py with --rerun; reruns apply in the order of their _r<N> suffix (N ascending, no suffix = 0,
            then name).  Two reruns with the same N that both have a result.txt for one (routes file, row) exit 1
            (no stated order).
Then per stage: supersede.py (one task dir per routes row; log OUTDIR/supersede_<stage>.log) and collect_cols.py on
the chosen dirs -> OUTDIR/cols_<stage>.tsv and OUTDIR/refused_<stage>.tsv.  OUTDIR/pass2.txt lists every DIR looked at:
stage, rerun or original, results with / without patches=, kept or why not.  Default stages: every stage that has a DIR.
collect_cols.py: this checkout's with the dynsta set's collect_cols.patch applied unless present (a copy in TMPDIR; the
route bodies apply it the same way; --collect FILE overrides).  Run from the top of a checkout that also holds results/
(as the README's commands):
    python3 research/tools/dynbuf/pass2.py research/data/dynbuf
    python3 research/tools/dynbuf/pick.py pick PLACEMENTS research/data/dynbuf/cols_p1.tsv \\
        --refused research/data/dynbuf/refused_p1.tsv --portb-cols research/data/dynbuf/cols_pb.tsv \\
        --portb-refused research/data/dynbuf/refused_pb.tsv --arms ARMS > research/data/dynbuf/picks.txt
(PLACEMENTS / ARMS: research/data/dynbuf/dyncol/README.md round 2.)  Exit 0 = written; 1 = a mixed tool set, a stage
without a result of this tool set, an ambiguous rerun pair, a collect_cols.patch that neither applies nor is present, or
supersede.py / collect_cols.py failed.
Test: research/tools/dynbuf/test_pass2.sh (its `old` mode, the c512a2063bf glob list and pick.py, FAILS it)."""
import argparse
import hashlib
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ap = argparse.ArgumentParser()
ap.add_argument("outdir")
ap.add_argument("--results", default="results")
ap.add_argument("--requests", default="research/cluster/requests")
ap.add_argument("--patches", default="research/data/static/patches/dynsta")
ap.add_argument("--collect", default=None, help="collect_cols.py to run (default: this checkout's, with the dynsta set's "
                "collect_cols.patch applied unless present, as the route body does: its fasm / gls columns)")
ap.add_argument("--stage", action="append", choices=("p1", "pb", "p2"), default=[])
a = ap.parse_args()


def die(msg):
    sys.stderr.write("pass2.py: %s\n" % msg)
    sys.exit(1)


psf = sorted(f for f in (os.listdir(a.patches) if os.path.isdir(a.patches) else []) if f.endswith(".patch"))
if not psf:
    die("no dynsta patch set in %s" % a.patches)
PMD5 = hashlib.md5(b"".join(open(os.path.join(a.patches, f), "rb").read() for f in psf)).hexdigest()[:12]
if a.collect is None:
    import shutil
    import tempfile
    import atexit
    tmp = tempfile.mkdtemp(prefix="pass2_")
    atexit.register(shutil.rmtree, tmp, True)
    a.collect = os.path.join(tmp, "research/tools/static/collect_cols.py")
    os.makedirs(os.path.dirname(a.collect))
    shutil.copy("research/tools/static/collect_cols.py", a.collect)
    cp = os.path.abspath(os.path.join(a.patches, "collect_cols.patch"))
    if os.path.exists(cp):
        run = lambda *o: subprocess.run(["git", "apply"] + list(o) + [cp], cwd=tmp, stdout=subprocess.DEVNULL,
                                        stderr=subprocess.DEVNULL).returncode   # the body's loop: no fuzz
        if run("-R", "--check") != 0 and (run("--check") != 0 or run() != 0):
            die("%s neither applies to nor is present in research/tools/static/collect_cols.py" % cp)


def stage_of(rt):
    w = os.path.basename(rt)
    if not (w.startswith("routes_") and w.endswith(".tsv")):
        return None
    w = w[len("routes_"):-len(".tsv")]
    return "p2" if w.startswith("pick") else "pb" if (w.startswith("pb") or w.endswith("pb")) else "p1"


def last_kv(path):
    txt = open(path).read().strip()
    return dict(re.findall(r"(\w+)=(\S+)", txt.splitlines()[-1] if txt else ""))


seen, notes = [], []
for name in sorted(os.listdir(a.results)):
    d = os.path.join(a.results, name)
    rq = os.path.join(a.requests, name + ".sh")
    if not os.path.isdir(d) or not os.path.exists(rq):
        continue
    txt = open(rq).read()
    m = re.search(r"^RT=([^;\s]+)", txt, re.M)
    if not m or not m.group(1).startswith("research/data/dynbuf/"):
        continue
    st = stage_of(m.group(1))
    if st is None:
        notes.append("%s\t-\t-\t-\tleft out: RT=%s is not routes_<W>.tsv" % (name, m.group(1)))
        continue
    head = txt.split("\nNAME=", 1)[0]
    rerun = re.search(r"^#\s*%s:\s*RERUN\b" % re.escape(name), head, re.M) is not None
    rows, pm = {}, {}
    for t in os.listdir(d):
        rp = os.path.join(d, t, "result.txt")
        if t.isdigit() and os.path.exists(rp):
            kv = last_kv(rp)
            rows[int(t)] = kv
            pm[kv.get("patches", "-")] = pm.get(kv.get("patches", "-"), 0) + 1
    sets = sorted(x for x in pm if x != "-")
    if PMD5 in sets and len(sets) > 1:
        die("%s: results of this and another tool set (patches= %s): split the wave, do not collect it" % (name, pm))
    keep = not sets or sets == [PMD5]
    why = "kept" if keep else "left out: tool set patches=%s, this tree's is %s" % (",".join(sets), PMD5)
    notes.append("%s\t%s\t%s\t%s\t%s" % (name, st, "rerun" if rerun else "original",
                                         ",".join("%s:%d" % x for x in sorted(pm.items())) or "no result.txt", why))
    if keep:
        rn = re.search(r"_r(\d+)$", name)
        seen.append(dict(name=name, dir=d, stage=st, rt=m.group(1), rerun=rerun, n=int(rn.group(1)) if rn else 0,
                         rows=set(rows), npm=pm.get(PMD5, 0)))

os.makedirs(a.outdir, exist_ok=True)
with open(os.path.join(a.outdir, "pass2.txt"), "w") as fo:
    fo.write("# dir\tstage\trole\tresults (patches=:count)\tdecision (pass2.py; this tree's dynsta set %s)\n" % PMD5)
    fo.write("".join(x + "\n" for x in notes))
stages = a.stage or sorted({x["stage"] for x in seen})
sup = os.path.join(HERE, "supersede.py")
for st in stages:
    ds = [x for x in seen if x["stage"] == st]
    rr = sorted((x for x in ds if x["rerun"]), key=lambda x: (x["n"], x["name"]))
    for i, x in enumerate(rr):
        for y in rr[i + 1:]:
            both = x["rows"] & y["rows"]
            if x["rt"] == y["rt"] and x["n"] == y["n"] and both:
                die("reruns %s and %s both have a result for %s row(s) %s and no stated order" % (
                    x["name"], y["name"], x["rt"], ",".join(map(str, sorted(both)))))
    if not sum(x["npm"] for x in ds):
        die("stage %s: no result.txt of this tree's dynsta set %s (%d dirs without patches=)" % (st, PMD5, len(ds)))
    cmd = [sys.executable, sup, "--requests", a.requests, "--log", os.path.join(a.outdir, "supersede_%s.log" % st)]
    cmd += sum((["--rerun", x["name"]] for x in rr), []) + [x["dir"] for x in ds]
    p = subprocess.run(cmd, stdout=subprocess.PIPE, universal_newlines=True)
    if p.returncode:
        die("stage %s: supersede.py exit %d" % (st, p.returncode))
    with open(os.path.join(a.outdir, "cols_%s.tsv" % st), "w") as fo:
        q = subprocess.run([sys.executable, a.collect] + p.stdout.split() +
                           ["--refused", os.path.join(a.outdir, "refused_%s.tsv" % st)], stdout=fo)
    if q.returncode:
        die("stage %s: collect_cols.py exit %d" % (st, q.returncode))
    sys.stderr.write("pass2.py: stage %s: %d dirs (%d reruns: %s) -> cols_%s.tsv\n" % (
        st, len(ds), len(rr), " ".join(x["name"] for x in rr) or "-", st))
