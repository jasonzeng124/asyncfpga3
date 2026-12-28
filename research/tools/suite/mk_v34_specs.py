#!/usr/bin/env python3
"""mk_v34_specs.py --table TABLEDIR --results RESDIR --out OUTDIR [--shipped-name DIR] -- one board_rebuild.sh / ship_bit.sh
SOURCE spec per route the re-based table REPORTS for ours under flow v34 (helper board80, BOARD-QUEUE item 80).

TABLEDIR is research/tools/static/mk_kernel_table.sh's OUTDIR (v34_routes.tsv, v34_picks.tsv), made at a tree whose rule
code is the one the routes were judged under (rows of another code are not CLEAN there).  The REPORTED rows are
collect_v34.py's pick rule: a one-form kernel reports its seeds 1-4; a several-form kernel reports its picked form's
seeds 2-5.  RESDIR holds the farm tasks as `git archive origin/claude/cluster results/REQ/TASK... | tar -x -C RESDIR`
leaves them (RESDIR/results/REQ/TASK/..., plus RESDIR/results/REQ/status.txt).

For every REPORTED CLEAN row (the route judged CLEAN under the table's rule code), from ITS farm task's own files, as
research/tools/suite/mk_board_specs.py --all --inplace builds a spec (and helper h13b / h13c's v34 rebuilds did):
  - the iteration I = result.txt's it=, which must be auto/result.txt's last "CLEAN it=I";
  - SEED = auto/seed_I.txt (the placer seed; the file name keeps the table's seed SLOT, K_sS.spec);
  - SIZES = auto/start_I.vh copied to OUTDIR/K_sS_start.vh (INPLACE=1: nextpnr's sizer starts from it);
  - TRIMS = auto/trim_I.txt copied to OUTDIR/K_sS_trims.txt when it has a line, else - (the farm does not publish an
    empty file: SKIPPED.txt lists it as "auto/trim_I.txt(0)"); it must agree with rj/spec.txt's TRIMS (- or a file whose
    md5 is rj/trims.txt's);
  - MLIR = - for form x2 (BUILD's cloud/fixtures/frontend/K), else cloud/fixtures/frontend_F/K/comp/handshake_transformed.mlir
    (read at BUILD by board_rebuild.sh), as research/data/v34/v34_build.sh copies the form's fixture;
  - ENV = rj/spec.txt's ENV (v34_build.sh's XENV, written by the task itself) + the CLEAN line's "; search ENV" when the
    search phase shipped the route (mk_board_specs.py; h13c: varshift it 1 rebuilt to another sdf without it);
  - INPLACE=1, SDF / FASM = result.txt's sdf= / fasm= (the trimmed fasm the farm judged), which rj/spec.txt must repeat;
  - the first line names "(farm results REQ/TASK)", so research/tools/suite/pin_spec.py finds BUILD (the commit of
    results/REQ/status.txt, which task.txt's "flow v34 refresh at SHA" must abbreviate).
Every row must also say: status=PASS clean=CLEAN, rule_code= the table's (TABLEDIR/inputs.txt), code_dirty=0 flow_dirty=0,
kernel / seed / form as the table row, rw=none in the suite line (no proved rewrite: the MLIR is the fixture), and a
nextpnr= that is the table row's.  Any disagreement: no spec, a LEFT_OUT row "SPEC-REFUSED (why)".
Writes OUTDIR/K_sS.spec (+ _start.vh, _trims.txt), OUTDIR/../ROUTES.tsv (every reported row: route, request/task, form,
it, seed, sdf, fasm, emits, build, verdict: SPEC or the LEFT_OUT reason) and OUTDIR/../LEFT_OUT.tsv (the rows with no
spec, with the reason: NOT-CLEAN (why), WAITING (why), SPEC-REFUSED (why)).  Prints one summary line; exit 1 if any
CLEAN row was refused.
--emits FILE  (optional) a TSV "kernel form mlir_md5 emits" (research/tools/suite/v34_emit_check.sh's output): each row's
              task.txt "emits F:MD5" must be the emission of its spec's MLIR at BUILD, or the row is refused."""
import argparse, csv, hashlib, os, re, shutil, sys

ap = argparse.ArgumentParser()
ap.add_argument("--table", required=True)
ap.add_argument("--results", required=True)
ap.add_argument("--out", required=True)
ap.add_argument("--repo-prefix", default=None, help="OUTDIR as a repo-relative path (default: relative to this repo)")
ap.add_argument("--emits", default=None)
a = ap.parse_args()
R = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../.."))
OUT = os.path.abspath(a.out); os.makedirs(OUT, exist_ok=True)
REL = a.repo_prefix or os.path.relpath(OUT, R)
TOP = os.path.dirname(OUT)


def rd(p):
    try:
        return open(p).read()
    except OSError:
        return None


def md5(b):
    return hashlib.md5(b if isinstance(b, bytes) else b.encode()).hexdigest()


def kvl(line):
    return dict(re.findall(r"(?:^| )([a-z_0-9]+)=([^ ]*)", line))


code = None
for l in open(os.path.join(a.table, "inputs.txt")):
    m = re.search(r"rule_code=([0-9a-f]+)", l)
    if m:
        code = m.group(1); break
if not code:
    sys.exit("mk_v34_specs: no rule code in %s/inputs.txt" % a.table)
emits = {}
if a.emits:
    for l in open(a.emits):
        f = l.rstrip("\n").split("\t")
        if len(f) >= 4 and not l.startswith("#"):
            emits[(f[0], f[1])] = (f[2], f[3])
picks = {r["kernel"]: r for r in csv.DictReader(open(os.path.join(a.table, "v34_picks.tsv")), delimiter="\t")}
rows = list(csv.DictReader(open(os.path.join(a.table, "v34_routes.tsv")), delimiter="\t"))
rep = []
for r in rows:
    p = picks.get(r["kernel"])
    if not p or p["pick"] in ("WAITING", "NONE") or r["form"] != p["pick"]:
        continue
    seeds = ("1", "2", "3", "4") if "," not in p["forms"] else ("2", "3", "4", "5")
    if r["seed"] in seeds:
        rep.append(r)
rep.sort(key=lambda r: (r["kernel"], int(r["seed"])))
H = ["route", "kernel", "seed", "form", "source", "it", "placer_seed", "sdf", "fasm", "emits", "build", "trims", "search", "verdict"]
routes = open(os.path.join(TOP, "ROUTES.tsv"), "w"); routes.write("#" + "\t".join(H) + "\n")
left = open(os.path.join(TOP, "LEFT_OUT.tsv"), "w")
left.write("#route\tkernel\tseed\tform\tsource\treason\n")
n_spec = n_ref = 0; n_left = 0
for r in rep:
    K, S, F = r["kernel"], r["seed"], r["form"]
    name = "%s_s%s" % (K, S); src = "%s/%s" % (r["src"], r["task"])
    info = dict(route=name, kernel=K, seed=S, form=F, source=src)
    if r["clean"] != "CLEAN":
        why = "%s (%s)" % (r["clean"], r["why"])
        if r["clean"] == "WAITING":   # a resume part of the task (REQ_rN, filed with array=TASK): name it and its state
            for q in sorted(os.listdir(os.path.join(a.results, "results"))):
                st = rd(os.path.join(a.results, "results", q, "status.txt")) or ""
                if q.startswith(r["src"] + "_r") and re.search(r"^tasks\s+%s\b" % re.escape(r["task"]), st, re.M):
                    m = re.search(r"^state\s+(.*)$", st, re.M)
                    why += "; resume %s: %s" % (q, m.group(1).strip() if m else "?")
        left.write("\t".join([name, K, S, F, src, why]) + "\n"); n_left += 1
        info["verdict"] = why; routes.write("\t".join(info.get(h, "-") for h in H) + "\n"); continue
    T = os.path.join(a.results, "results", r["src"], r["task"])
    bad = []
    res = (rd(os.path.join(T, "result.txt")) or "").splitlines()
    res = res[0] if res else ""
    d = kvl(res)
    for k, want in (("status", "PASS"), ("clean", "CLEAN"), ("kernel", K), ("seed", S), ("form", F), ("rule_code", code),
                    ("code_dirty", "0"), ("flow_dirty", "0"), ("sdf", r["sdf"]), ("fasm", r["fasm"]), ("nextpnr", r["nextpnr"])):
        if d.get(k) != want:
            bad.append("result.txt %s=%s, want %s" % (k, d.get(k), want))
    it = d.get("it", "")
    suite = res.split(" || suite: ", 1)[1] if " || suite: " in res else ""
    rw = kvl(suite).get("rw", "")
    if not rw.startswith("none"):
        bad.append("rw=%s (a proved rewrite: not handled)" % rw)
    cl = [l for l in (rd(os.path.join(T, "auto/result.txt")) or "").splitlines() if l.startswith("CLEAN it=")]
    cl = cl[-1] if cl else ""
    if not re.match(r"CLEAN it=%s\b" % re.escape(it), cl):
        bad.append("auto/result.txt's last CLEAN line is not it=%s: %r" % (it, cl[:60]))
    senv = ""
    m = re.search(r"; search ([^)]*)\)", cl)
    if m:
        senv = m.group(1).strip()
        if not all(re.match(r"[A-Z][A-Z0-9_]*=\S+$", w) for w in senv.split()):
            bad.append("search ENV %r is not KEY=VALUE words" % senv[:80])
    seedt = (rd(os.path.join(T, "auto/seed_%s.txt" % it)) or "").split()
    pseed = seedt[0] if seedt else ""
    if not re.fullmatch(r"[0-9]+", pseed):
        bad.append("no auto/seed_%s.txt" % it)
    start = rd(os.path.join(T, "auto/start_%s.vh" % it))
    if not start:
        bad.append("no auto/start_%s.vh" % it)
    tr = rd(os.path.join(T, "auto/trim_%s.txt" % it))
    skipped = rd(os.path.join(T, "SKIPPED.txt")) or ""
    if tr is None and ("auto/trim_%s.txt(0)" % it) not in skipped:
        bad.append("auto/trim_%s.txt neither published nor listed empty in SKIPPED.txt" % it)
    has_tr = bool(tr and tr.strip())
    rj = rd(os.path.join(T, "rj/spec.txt")) or ""
    rjk = dict(re.findall(r"^([A-Z]+)=(.*)$", rj, re.M))
    if rjk.get("SDF") != r["sdf"] or rjk.get("FASM") != r["fasm"]:
        bad.append("rj/spec.txt SDF/FASM %s/%s" % (rjk.get("SDF"), rjk.get("FASM")))
    if (rjk.get("TRIMS", "-") != "-") != has_tr:
        bad.append("rj/spec.txt TRIMS=%s but trim_%s.txt %s" % (rjk.get("TRIMS"), it, "has lines" if has_tr else "is empty"))
    if has_tr and md5(tr) != md5(rd(os.path.join(T, "rj/trims.txt")) or "x"):
        bad.append("trim_%s.txt md5 is not rj/trims.txt's" % it)
    env = rjk.get("ENV", "")
    if not env or "$" in env:
        bad.append("rj/spec.txt ENV %r" % env[:60])
    st = rd(os.path.join(a.results, "results", r["src"], "status.txt")) or ""
    m = re.search(r"^commit\s+([0-9a-f]{40})", st, re.M); build = m.group(1) if m else ""
    task = (rd(os.path.join(T, "task.txt")) or "").splitlines()
    task = task[0] if task else ""
    m = re.search(r"flow v34 refresh at ([0-9a-f]+);", task)
    if not build or not m or not build.startswith(m.group(1)):
        bad.append("BUILD: status.txt commit %s, task.txt %s" % (build[:12] or "-", m.group(1) if m else "-"))
    m = re.search(r"emits %s:([0-9a-f]{8})" % re.escape(F), task); em = m.group(1) if m else ""
    if not em:
        bad.append("task.txt names no emission for form %s" % F)
    if not re.search(r"nextpnr %s\)" % re.escape(r["nextpnr"]), task):
        bad.append("task.txt nextpnr is not %s" % r["nextpnr"])
    mlir = "-" if F == "x2" else "cloud/fixtures/frontend_%s/%s/comp/handshake_transformed.mlir" % (F, K)
    if a.emits:
        e = emits.get((K, F))
        if not e:
            bad.append("no emission check for %s %s" % (K, F))
        elif e[1] != em:
            bad.append("the spec's MLIR (md5 %s) emits %s at BUILD, the farm task emitted %s" % (e[0], e[1], em))
    info.update(it=it, placer_seed=pseed, sdf=r["sdf"], fasm=r["fasm"], emits=em, build=build[:12], trims="yes" if has_tr else "-",
                search="yes" if senv else "-")
    if bad:
        why = "SPEC-REFUSED (%s)" % "; ".join(bad)
        left.write("\t".join([name, K, S, F, src, why]) + "\n"); n_left += 1; n_ref += 1
        info["verdict"] = why; routes.write("\t".join(info.get(h, "-") for h in H) + "\n"); continue
    open(os.path.join(OUT, name + "_start.vh"), "w").write(start)
    trl = "-"
    if has_tr:
        open(os.path.join(OUT, name + "_trims.txt"), "w").write(tr); trl = "%s/%s_trims.txt" % (REL, name)
    elif os.path.exists(os.path.join(OUT, name + "_trims.txt")):
        os.remove(os.path.join(OUT, name + "_trims.txt"))
    spec = ["# %s s%s %s: flow v34.1c route (farm results %s) it %s, row %s; rule code %s, %s, nextpnr %s; emits %s:%s; "
            "ship source spec (mk_v34_specs.py, BOARD-QUEUE item 80)" % (K, S, F, src, it, d.get("row", "?"), code,
                                                                         "flow_code=" + d.get("flow_code", "?"), r["nextpnr"], F, em),
            "K=" + K, "SEED=" + pseed, "SIZES=%s/%s_start.vh" % (REL, name), "TRIMS=" + trl, "MLIR=" + mlir,
            "ENV=" + env + ((" " + senv) if senv else ""), "INPLACE=1", "SDF=" + r["sdf"], "FASM=" + r["fasm"]]
    open(os.path.join(OUT, name + ".spec"), "w").write("\n".join(spec) + "\n")
    info["verdict"] = "SPEC"; routes.write("\t".join(info.get(h, "-") for h in H) + "\n"); n_spec += 1
print("mk_v34_specs: %d reported rows (rule code %s): %d specs, %d left out (%d of them CLEAN but refused)" % (len(rep), code, n_spec, n_left, n_ref))
sys.exit(1 if n_ref else 0)
