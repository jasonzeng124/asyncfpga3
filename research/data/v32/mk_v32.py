#!/usr/bin/env python3
"""mk_v32.py [--adopted a,b,...] [--out DIR] [--all-subsets] -- flow v32's campaign lists for the ADOPTED candidates
(research/data/v32/README.md). Flow v32 = flow v30 + the x8 form (u8m, ADOPTED 42f9e2f848: suite_x4.sh tries x8 after x4;
research/data/v32/landing_u8/) + M3 (landed, fcb428e871) + every patch named in research/data/v32/ADOPTED (one line, names of
patches.tsv, comma or space separated; --adopted overrides it). The rows v32 starts from are u8m's (ours_u8m.tsv / dyn_u8ms.tsv).
The x8 form (scan/u8/u8_forms.tsv; README.md section 0): the x8 fixtures and their netlists under each frontend variant / bdc tree;
an adopted set that changes a kernel's x8 form (fixture or netlist), or gives a kernel of the 37 / the 21 a new one, stops
mk_v32 (its rows would need x8 builds, one form per task: not prepared); a suite kernel's new x8 form is written to the
fingerprints (the landing must add its fixture) and plan.txt.

Reads (research/data/v32/): patches.tsv, ADOPTED, scan/table16.tsv (the emission of every input under every subset of the
scanned patches, and each fixture's md5 under each frontend variant), reuse.tsv (which A/B arm tasks were built at a tree
whose emission is a subset's), hist/*.tsv (farm run times).
Writes (into --out, default research/data/v32/):
  changed.tsv        every (kernel, form) of the 37 / the 21 whose netlist or fixture v32 changes against flow v30, the md5
                     v32 must emit, the forms the step will try, where a v32-equivalent 4-seed build exists (an A/B arm:
                     reuse.tsv) or MISSING;
  tasks_build.txt    the MISSING builds (v32_build.sh: "kernel seed set form expect fixture"), as v31's;
  reuse_counts.tsv   per A/B request, the arm tasks that count as v32 builds (mk_v32_specs.sh reads it);
  dyn_tasks.txt      Dynamatic's same-input routes v32 needs (an adopted fe patch changed the kernel's input; README
                     "Dynamatic side"; v32dr: route + STA, no edge): "kernel seed form group fixture_md5";
  fingerprints.txt   what v32_code.sh's v32_check tests at the filing head (emission and fixture md5s, the steps present);
  plan.txt           the requests, their task counts, cores and farm time (3x the longest run of the same kernel and
                     kind in hist/, cap 720 min), and what is reused;
  requests_NOT_FILED/v32*.sh  the request drafts (arrays from the lists above; PREDICTION placeholders). STATIC headline
                     (owner 2026-12-22 22:38): v32b / v32r_* / v32dr only, no edge request on either side.
--all-subsets: print one summary line per subset of the scanned patches (no files written).
"""
import itertools, math, os, re, sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../.."))
D = os.path.join(ROOT, "research/data/v32")
args = sys.argv[1:]
def opt(name, default=None):
    if name in args:
        i = args.index(name); v = args[i + 1]; del args[i:i + 2]; return v
    return default
adopted_arg = opt("--adopted"); OUT = opt("--out", D); ALL = "--all-subsets" in args
REBUILD = {tuple(x.split(":")) for x in (opt("--rebuild", "") or "").split(",") if x}   # K:S pairs built again in v32b (an arm task without a spec)
NOREUSE = "--no-reuse" in args                                                         # dry runs: every changed kernel MISSING

# ---- the registry ----
P = []   # (name, key, kind, files, fe_env)
for l in open(os.path.join(D, "patches.tsv")):
    if l.startswith("#") or not l.strip() or l.startswith("name\t"):
        continue
    f = l.rstrip("\n").split("\t")
    P.append(dict(name=f[0], key=f[1], kind=f[2], files=f[3], fe_env=f[4], status=f[5]))
BYNAME = {p["name"]: p for p in P}
# ---- the scan table ----
T = []
hdr = None
for l in open(os.path.join(D, "scan/table16.tsv")):
    if l.startswith("#") or not l.strip():
        continue
    f = l.rstrip("\n").split("\t")
    if f[0] == "kernel":
        hdr = f; continue
    T.append(dict(zip(hdr, f)))
SCANNED = [p for p in P if ("S:" + p["key"]) in hdr]          # patches the table has a column for
ORDER = [p["key"] for p in SCANNED]
def skey(keys):
    ks = [k for k in ORDER if k in keys]
    return "+".join(ks) if ks else "-"
def fekey(keys):                                            # the frontend variant of a subset: its fe patches only
    return skey([k for k in keys if BYNAME_KEY[k]["kind"] == "fe"])
BYNAME_KEY = {p["key"]: p for p in P}

def resolve(names):
    keys = []
    for n in names:
        if n not in BYNAME:
            sys.exit("mk_v32: %s is not in patches.tsv" % n)
        if BYNAME[n] not in SCANNED:
            sys.exit("mk_v32: %s is adopted but scan/table16.tsv has no column S:%s: scan it first (README 'The combination check')" % (n, BYNAME[n]["key"]))
        keys.append(BYNAME[n]["key"])
    return keys

GROUP_FX = {"h37": "c", "val": "v"}
def kernel_view(keys):
    """per kernel of the 37 / the 21: the forms it tries under v30 and under the subset, md5s, fixture md5s"""
    S, F = skey(keys), fekey(keys)
    out = {}
    for r in T:
        g = r["group"]
        if g not in GROUP_FX or r["fx"] not in (GROUP_FX[g], "rw") or r["tried"] != "yes":
            continue
        k = out.setdefault(r["kernel"], dict(group=g, forms={}))
        k["forms"][r["form"]] = dict(v30=r["v30"], head=r["S:-"], v32=r["S:" + S], fx30=r["FX:-"], fx32=r["FX:" + F], row=r)
    return out

def changed_kernels(keys):
    kv = kernel_view(keys); ch = {}
    for K, k in kv.items():
        diff = []
        for F, x in sorted(k["forms"].items()):
            if x["v30"] != x["v32"] or x["fx30"] != x["fx32"]:
                diff.append(F)
        if diff:
            ch[K] = dict(k, diff=diff)
    return ch

def by_what(K, F, keys):
    """which changes move (K, F): M3 if HEAD differs from v30; each adopted key whose removal changes the md5"""
    r = [x for x in T if x["kernel"] == K and x["form"] == F and x["fx"] in ("c", "v", "rw")]
    out = []
    for x in r[:1]:
        if x["v30"] != x["S:-"]:
            out.append("M3")
        for k in keys:
            if x["S:" + skey(keys)] != x["S:" + skey([y for y in keys if y != k])] or x["FX:" + fekey(keys)] != x["FX:" + fekey([y for y in keys if y != k])]:
                out.append(BYNAME_KEY[k]["name"])
    return "+".join(out) or "?"

# ---- the x8 form (u8m): scan/u8/u8_forms.tsv ----
U8T = []
_h = None
for l in open(os.path.join(D, "scan/u8/u8_forms.tsv")):
    if l.startswith("#") or not l.strip():
        continue
    f = l.rstrip("\n").split("\t")
    if f[0] == "kernel":
        _h = f; continue
    U8T.append(dict(zip(_h, f)))
FE_TREE = {"-": "base", "if": "if", "em": "em", "if+em": "all"}
BDC_TREE = {"-": "base", "dv": "dv", "so": "so", "dv+so": "all"}
def u8_view(keys):
    """x8 forms under the subset's frontend variant against u8m's (HEAD's), and their netlists under the subset's bdc"""
    tree = FE_TREE[fekey(keys)]; bt = BDC_TREE[skey([k for k in keys if BYNAME_KEY[k]["kind"] != "fe" and k in ("dv", "so")])]
    forms = {r["kernel"]: r for r in U8T if r["tree"] == tree and r["form"] == "yes"}
    base = {r["kernel"]: r for r in U8T if r["tree"] == "base" and r["form"] == "yes"}
    known = {r["kernel"] for r in U8T}
    if not any(r["tree"] == tree for r in U8T):
        sys.exit("mk_v32: scan/u8/u8_forms.tsv has no tree %s (frontend variant %s): scan it first" % (tree, fekey(keys)))
    changed, new, lost = set(), set(), set()
    for K, r in base.items():
        if K not in forms:
            lost.add(K)
        elif forms[K]["u8"] != r["u8"] or forms[K]["emit_" + bt] in ("", "-", "?") or forms[K]["emit_" + bt] != r["emit_v30"]:
            changed.add(K)
    for K, r in forms.items():
        if K not in base:
            new.add(K)
            if r.get("emit_" + bt, "?") in ("", "-", "?"):
                sys.exit("mk_v32: %s's new x8 form under %s has no netlist under bdc tree %s in scan/u8/u8_forms.tsv" % (K, tree, bt))
    return dict(tree=tree, bt=bt, forms=forms, base=base, changed=changed, new=new, lost=lost, known=known)

# ---- the A/B arms that are v32 builds (reuse.tsv: req arm keys tasksfile) ----
REUSE = []
for l in open(os.path.join(D, "reuse.tsv")):
    if l.startswith("#") or not l.strip():
        continue
    req, arm, ks, tf = l.rstrip("\n").split("\t")[:4]
    REUSE.append(dict(req=req, arm=arm, keys=[] if ks == "-" else ks.split("+"), tasks=tf))
def arm_tasks(rq):
    L = [l.split() for l in open(os.path.join(ROOT, rq["tasks"])) if l.strip() and not l.startswith("#")]
    return [(n + 1, x[0], x[1], x[-1]) for n, x in enumerate(L)]          # (task, kernel, seed, arm)

def reuse_for(K, keys, ch):
    if NOREUSE:
        return None, []
    """the first A/B arm whose tree emits v32's netlist of K on every form v32 tries and v30 tried (same fixtures too)"""
    for rq in REUSE:
        if any(k not in ORDER for k in rq["keys"]):
            continue
        A = skey(rq["keys"]); FA = fekey(rq["keys"])
        ts = [t for t in arm_tasks(rq) if t[1] == K and t[3] == rq["arm"]]
        if len(ts) < 4:
            continue
        ok = all(x["row"]["S:" + A] == x["v32"] and x["row"]["FX:" + FA] == x["fx32"] for x in ch[K]["forms"].values())
        if ok:
            return rq, ts
    return None, []

# ---- history (farm seconds) ----
def hist(name):
    p = os.path.join(D, "hist", name)
    H = {}
    if os.path.exists(p):
        for l in open(p):
            if l.startswith("#") or not l.strip():
                continue
            f = l.split()
            # kind kernel seconds source
            H.setdefault((f[0], f[1]), []).append((int(f[2]), f[3]))
    return H
HIST = hist("times.tsv")
def tmin(kind, kernels, floor=60):
    best, why = 0, []
    for K in kernels:
        xs = HIST.get((kind, K), [])
        if xs:
            s, src = max(xs); best = max(best, s); why.append("%s %d (%s)" % (K, math.ceil(3 * s / 60), src))
        else:
            why.append("%s: NO HISTORY" % K)
    t = max(floor, min(720, int(math.ceil(3 * best / 60.0 / 10.0) * 10)))
    return t, why

def summary(keys):
    ch = changed_kernels(keys)
    h = sorted(K for K, k in ch.items() if k["group"] == "h37"); v = sorted(K for K, k in ch.items() if k["group"] == "val")
    re_ = {K: reuse_for(K, keys, ch)[0] for K in ch}
    miss = sorted(K for K in ch if re_[K] is None)
    dyn = sorted(K for K, k in ch.items() if any(x["fx30"] != x["fx32"] for x in k["forms"].values()))
    return ch, h, v, re_, miss, dyn
def u8_stop(u, grp):
    """kernels of the 37 / the 21 whose x8 form the subset changes, gives or takes away (their rows are not u8m's)"""
    return sorted(K for K in (u["changed"] | u["new"] | u["lost"]) if grp.get(K) in ("h37", "val"))

GRP = {}
for p_, g_ in (("research/data/headline38/ours_v30.tsv", "h37"), ("research/data/validation/table/ours_val.tsv", "val")):
    for l_ in open(os.path.join(ROOT, p_)).read().splitlines()[1:]:
        GRP[l_.split("\t")[3]] = g_
if ALL:
    print("# subset | the 37 changed | the 21 changed | builds MISSING (no A/B arm emits v32's netlist) | Dynamatic same-input | x8 form (u8m): changed / new / lost")
    for n in range(len(ORDER) + 1):
        for c in itertools.combinations(ORDER, n):
            ch, h, v, re_, miss, dyn = summary(list(c)); u = u8_view(list(c))
            x8 = "%s / %s / %s" % (" ".join(sorted(u["changed"])) or "-", " ".join(sorted(u["new"])) or "-", " ".join(sorted(u["lost"])) or "-")
            print("%-14s | %d: %s | %d: %s | %s | %s | %s%s" % (skey(c), len(h), " ".join(h) or "-", len(v), " ".join(v) or "-",
                                                     " ".join(miss) or "none", " ".join(dyn) or "none", x8, " STOP" if u8_stop(u, GRP) else ""))
    sys.exit(0)

names = re.split(r"[,\s]+", (adopted_arg if adopted_arg is not None else open(os.path.join(D, "ADOPTED")).read()).strip())
names = [n for n in names if n]
keys = resolve(names)
S, FE = skey(keys), fekey(keys)
ch, h, v, re_, miss, dyn = summary(keys)
U8 = u8_view(keys)
if u8_stop(U8, GRP):
    sys.exit("mk_v32: under %s the x8 form of %s (the 37 / the 21) changes (changed %s, new %s, lost %s): their rows are not u8m's and "
             "need x8 builds, one (kernel, seed, form) per task (x2 + x4 + x8 > 720 min on varshift / quadrec / fold64). Not prepared: "
             "README 'Decisions'." % (S, " ".join(u8_stop(U8, GRP)), " ".join(sorted(U8["changed"])) or "-", " ".join(sorted(U8["new"])) or "-",
                                      " ".join(sorted(U8["lost"])) or "-"))
for K in ch:
    if K in U8["forms"]:
        sys.exit("mk_v32: %s changes and has an x8 form: its build needs per-form tasks (not prepared)" % K)
os.makedirs(os.path.join(OUT, "requests_NOT_FILED"), exist_ok=True)
stamp = "generated by research/data/v32/mk_v32.py for ADOPTED = %s (subset %s, frontend variant %s)" % (",".join(names) or "none", S, FE)

# changed.tsv
SHIP = {}
for p, g in (("research/data/headline38/ours_u8m.tsv", "h37"), ("research/data/validation/table/ours_val.tsv", "val")):
    L = open(os.path.join(ROOT, p)).read().splitlines(); hh = L[0].split("\t")
    for l in L[1:]:
        r = dict(zip(hh, l.split("\t")))
        SHIP.setdefault(r["kernel"], []).append("s%s:%s" % (r["seed"], r["form"]))
with open(os.path.join(OUT, "changed.tsv"), "w") as o:
    o.write("# research/data/v32/changed.tsv -- %s\n# every (kernel, form) the step tries for a kernel of the 37 (group h37) or the 21 (val) that v32 changes; md5 = kernel.v less line 1 (v32_code.sh's v32_emit), fx = handshake_transformed.mlir md5 (8); '-' = no such form\n" % stamp)
    o.write("kernel\tgroup\tform\tmd5_v30\tmd5_v32\tfx_v30\tfx_v32\tby\tu8m_ship\tbuilt_v32\tdyn_rebuild\n")
    for K in sorted(ch, key=lambda k: (ch[k]["group"] != "h37", k)):
        k = ch[K]; rq, ts = reuse_for(K, keys, ch)
        b = ("%s arm %s tasks %s" % (rq["req"], rq["arm"], ",".join(str(t[0]) for t in ts))) if rq else "MISSING"
        for F, x in sorted(k["forms"].items()):
            o.write("\t".join([K, k["group"], F, x["v30"], x["v32"], x["fx30"], x["fx32"], by_what(K, F, keys) if F in k["diff"] else "(unchanged form)",
                               " ".join(sorted(SHIP.get(K, []))) or "-", b, "yes" if x["fx30"] != x["fx32"] else "no"]) + "\n")
# reuse_counts.tsv
with open(os.path.join(OUT, "reuse_counts.tsv"), "w") as o:
    o.write("# %s\n# req\tarm\ttask\tkernel\tseed: A/B arm tasks whose tree emits v32's netlist (and reads v32's fixtures) for every form v32 tries\n" % stamp)
    for K in sorted(ch):
        rq, ts = reuse_for(K, keys, ch)
        for t in ts:
            o.write("%s\t%s\t%d\t%s\t%s\n" % (rq["req"], rq["arm"], t[0], K, t[2]))
# tasks_build.txt (MISSING builds)
NB = []
with open(os.path.join(OUT, "tasks_build.txt"), "w") as o:
    o.write("# research/data/v32/tasks_build.txt -- %s\n# flow v32's builds no A/B arm made (research/data/v32/README.md; body v32_build.sh). Task N = the N-th non-comment line:\n# \"kernel seed set form expect\": set h = the step (suite_x4.sh) on cloud/fixtures, expect = every form's md5; set v = one form through suite_one.sh, as vbuild.sh\n" % stamp)
    for K in sorted(set(miss) | {k for k, _ in REBUILD if k in ch}):
        k = ch[K]; fs = {F: x for F, x in k["forms"].items() if x["v32"] not in ("-", "FAIL") and F != "rw"}
        for s in ((1, 2, 3, 4) if K in miss else sorted(int(s) for kk, s in REBUILD if kk == K)):
            if k["group"] == "h37":
                ex = ",".join("%s:%s" % (F, fs[F]["v32"]) for F in ("x2", "u4", "p8") if F in fs)
                o.write("%s %d h step %s\n" % (K, s, ex)); NB.append((K, "h"))
            else:
                for F in ("x2", "u4", "p8"):
                    if F in fs:
                        o.write("%s %d v %s %s:%s\n" % (K, s, F, F, fs[F]["v32"])); NB.append((K, "v"))
# dyn_tasks.txt: per (kernel, seed) the form ours ships where its build has landed (the arm task's result line, form=),
# else every form the step tries
import subprocess
def shipped(rq, t):
    r = subprocess.run(["git", "-C", ROOT, "show", "origin/claude/cluster:results/%s/%d/result.txt" % (rq["req"], t)], capture_output=True, text=True)
    m = [l for l in r.stdout.splitlines() if "status=" in l]
    f = re.search(r"\bform=(\S+)", m[-1]) if m else None
    return {"x4": "u4", "x8": "u8"}.get(f.group(1), f.group(1)) if (f and "status=PASS" in m[-1]) else None
ND = []
with open(os.path.join(OUT, "dyn_tasks.txt"), "w") as o:
    o.write("# research/data/v32/dyn_tasks.txt -- %s\n# Dynamatic's GLS edge on v32's input where an adopted frontend step changed it (form-matched rule, README 'Dynamatic side').\n# \"kernel seed form group fixture_md5\": the form ours ships where its build landed (PASS), else every form the step tries; seeds 1-4; body v32_dyn.sh\n" % stamp)
    for K in dyn:
        rq, ts = reuse_for(K, keys, ch); sh = {int(t[2]): shipped(rq, t[0]) for t in ts} if rq else {}
        for s in (1, 2, 3, 4):
            for F, x in sorted(ch[K]["forms"].items(), key=lambda a: ("x2", "u4", "p8").index(a[0]) if a[0] in ("x2", "u4", "p8") else 9):
                if x["fx32"] != "-" and F != "rw" and sh.get(s) in (None, F):
                    o.write("%s %d %s %s %s\n" % (K, s, F, ch[K]["group"], x["fx32"])); ND.append(K)
# fingerprints.txt: v32_check's tests
with open(os.path.join(OUT, "fingerprints.txt"), "w") as o:
    o.write("# research/data/v32/fingerprints.txt -- %s\n# v32_code.sh's v32_check: kind path expected [why]\n" % stamp)
    o.write("emit\tresearch/data/validation/fixtures/frontend/test_memory_10/comp/handshake_transformed.mlir\t%s\tM3 (v30 %s)\n" % (
        [r for r in T if r["kernel"] == "test_memory_10" and r["fx"] == "v" and r["form"] == "x2"][0]["S:" + S],
        [r for r in T if r["kernel"] == "test_memory_10" and r["fx"] == "v" and r["form"] == "x2"][0]["v30"]))
    o.write("emit\tcloud/fixtures/frontend/collatz/comp/handshake_transformed.mlir\t%s\tchanged by no candidate\n" % [r for r in T if r["kernel"] == "collatz" and r["fx"] == "c" and r["form"] == "x2"][0]["S:" + S])
    # the x8 form (u8m): suite_x4.sh tries it, and cloud/fixtures/frontend_u8 holds exactly the subset's x8 forms
    o.write("grep\tresearch/tools/suite/suite_x4.sh\tfor f in u4:x4 u8:x8 p8:p8\tthe x8 form (u8m, 42f9e2f848) adopted\n")
    for K in sorted(U8["known"]):
        r = U8["forms"].get(K)
        p_ = [x["path"] for x in U8T if x["kernel"] == K][0]       # cloud/fixtures/frontend_u8 (the suite) or the validation's
        if r:
            o.write("fixture\t%s\t%s\tx8 form (u8m)%s\n" % (p_, r["u8"], "" if K in U8["base"] else " NEW under frontend variant %s (none at HEAD)" % FE))
        elif K in U8["base"] or any(x["kernel"] == K and x["form"] == "yes" for x in U8T):
            o.write("fixture\t%s\t-\tno x8 form under frontend variant %s\n" % (p_, FE))
    K0 = sorted(k for k in U8["forms"] if k in U8["base"] and GRP.get(k) == "h37")[0]
    o.write("emit\t%s\t%s\tx8 form, netlist = u8m's (v30's bdc %s)\n" % (U8["forms"][K0]["path"], U8["forms"][K0]["emit_" + U8["bt"]], U8["base"][K0]["emit_v30"]))
    for p in SCANNED:
        k = p["key"]; on = k in keys
        if p["kind"].startswith("bdc"):
            # a committed fixture that this patch alone changes: v32 must emit the subset's md5 (changed if adopted, HEAD's if not)
            for r in T:
                if r["fx"] in ("c", "v") and r["form"] == "x2" and r["S:" + k] not in ("-", "FAIL") and r["S:" + k] != r["S:-"] and r["FX:-"] != "-":
                    o.write("emit\t%s\t%s\t%s %s (HEAD %s)\n" % (r["path"], r["S:" + S], p["name"], "adopted" if on else "NOT adopted", r["S:-"])); break
        if "rule" in p["kind"]:
            o.write("grep%s\tresearch/tools/corner_audit.py\tdef install_ackcut\t%s's rule half %s\n" % ("" if on else "-absent", p["name"], "adopted" if on else "NOT adopted"))
        if p["kind"] == "fe":
            step = {"if": "fe_ifconv.py", "em": "fe_exitmerge.py", "pf": "fe_prefetch.py"}.get(k, k)
            o.write("grep%s\tbdc/frontend.sh\t%s\t%s's step %s\n" % ("" if on else "-absent", step, p["name"], "adopted" if on else "NOT adopted"))
            for r in T:   # every committed fixture this step changes must be the variant's (adopted) or HEAD's (not)
                if r["fx"] in ("c", "v") and r["FX:" + k] != r["FX:-"] and r["group"] in ("h37", "val", "suite"):
                    want = r["FX:" + FE]
                    o.write("fixture\t%s\t%s\t%s %s (HEAD %s)\n" % (r["path"], want, p["name"], "adopted" if on else "NOT adopted", r["FX:-"]))
# plan.txt and the request drafts
def cls_edge(K, group):
    t, _ = tmin("edge_" + group, [K])
    return ("V" if group == "val" else "L") if t > 240 else "S"
parts = {}
for K in sorted(ch):
    rq, ts = reuse_for(K, keys, ch)
    if rq:
        parts.setdefault("e1" + cls_edge(K, ch[K]["group"]), []).append(K)
    else:
        parts.setdefault("e2" + cls_edge(K, ch[K]["group"]), []).append(K)
with open(os.path.join(OUT, "edge_classes.tsv"), "w") as o:
    o.write("# %s\n# kernel\tclass (mk_v32_specs.sh's part suffix: V = the 21, cores 4; L / S = the 37 whose 3x longest edge is > / <= 240 min)\n" % stamp)
    for K in sorted(ch):
        o.write("%s\t%s\n" % (K, cls_edge(K, ch[K]["group"])))
R = []   # (name, array, cores, mem, time, why, body-line, what)
hb = [K for K, s in sorted(set(NB))]
if NB:
    t, why = tmin("build_h", [K for K, s in sorted(set(NB)) if s == "h"]) if any(s == "h" for _, s in NB) else (0, [])
    tv, whyv = tmin("build_v", [K for K, s in sorted(set(NB)) if s == "v"]) if any(s == "v" for _, s in NB) else (0, [])
    R.append(("v32b", "1-%d" % len(NB), 2, "16G", max(t, tv), why + whyv, "RQ=v32b exec bash research/data/v32/v32_build.sh",
              "the builds no A/B arm made: tasks_build.txt (%d lines)" % len(NB)))
# STATIC headline (owner 2026-12-22 22:38, PROGRAM.md): no edge search is filed for a new flow version, on either side. v32's
# requests are its builds: v32b (the builds no A/B arm made, on v32's nextpnr), v32r_* (each reused arm route rebuilt by v32's
# nextpnr from its e1 spec: the arm routes are a18's, v32's toolchain is a21, v32_code.sh V32_NPNR; SAME-ROUTE keeps the
# arm's route as v32's) and v32dr (Dynamatic's route + STA on v32's input). An e2 part (no arm route) is v32b's build: nothing
# to rebuild. Time: 3x the kernels' longest farm BUILD (a rebuild re-runs the build's route with the sizes fixed: at most that).
for part in sorted(p_ for p_ in parts if p_.startswith("e1")):
    Ks = parts[part]
    n = 4 * len(Ks)
    tw = [tmin("build_" + ("v" if ch[K]["group"] == "val" else "h"), [K]) for K in Ks]
    t, why = max(x[0] for x in tw), [w for x in tw for w in x[1]]
    R.append(("v32r_%s" % part[2].lower(), "1-%d" % n, 2, "16G", t, why, "PART=%s exec bash research/data/v32/v32_route.sh" % part,
              "v32's nextpnr rebuilds each reused A/B arm route, part %s of edge_tasks.txt (%s; written by mk_v32_specs.sh %s), "
              "and checks its sdf is the arm's (SAME-ROUTE / ROUTE-DIFFERS): %d routes, no GLS, no edge" % (
                  part, " ".join(Ks), part[:2] + " " + " ".join(sorted({reuse_for(K, keys, ch)[0]["req"] for K in Ks if reuse_for(K, keys, ch)[0]})), n)))
if ND:
    # build38.sh + gls38.sh: 56-62 s and 123-139 s in val_dyn_s2n/23, /29 (countnegative, xbingcd), so the 60 min floor
    R.append(("v32dr", "1-%d" % len(ND), 2, "16G", 60, ["build + gls_build 179 s / 201 s (val_dyn_s2n/29, /23), floor 60"],
              "RQ=v32dr exec bash research/data/v32/v32_dynroute.sh",
              "Dynamatic's route and its static timing (dyn_sta.py, 8acc13adfc's and HEAD's) on v32's input (dyn_tasks.txt, %d lines; "
              "staged by v32_dynstage.sh): no GLS run, no edge" % len(ND)))
with open(os.path.join(OUT, "plan.txt"), "w") as o:
    o.write("# research/data/v32/plan.txt -- %s\n" % stamp)
    o.write("changed: the 37: %d kernel(s) %s; the 21: %d kernel(s) %s\n" % (len(h), " ".join(h) or "-", len(v), " ".join(v) or "-"))
    o.write("builds reused from A/B arms: %s\n" % (" ".join("%s<-%s" % (K, re_[K]["req"]) for K in sorted(ch) if re_[K]) or "none"))
    o.write("builds MISSING (v32b): %s\n" % (" ".join(miss) or "none"))
    o.write("Dynamatic same-input (v32dr): %s\n" % (" ".join(dyn) or "none (no adopted frontend step changes a kernel with a row)"))
    for l_ in open(os.path.join(D, "provisional.txt")):
        if l_.strip() and not l_.startswith("#"):
            k_, f_, g_, w_ = l_.rstrip("\n").split("\t")[:4]
            o.write("PROVISIONAL (may move once a flow fix outside v32 lands; nothing is built around it): %s %s (%s; %s): %s\n" % (
                k_, f_, g_, "re-timed by v32" if k_ in ch else "v32 keeps the base row", w_))
    o.write("x8 form (u8m; scan/u8/u8_forms.tsv, frontend tree %s, bdc tree %s): %d kernels have one (%s); their x8 fixtures and netlists equal u8m's, "
            "so v32's rows for them are u8m's (no build); new under this subset: %s (suite kernels only: the landing adds the fixture, no table row); "
            "lost: %s\n" % (U8["tree"], U8["bt"], len(U8["forms"]), " ".join(sorted(U8["forms"])), " ".join(sorted(U8["new"])) or "none",
                            " ".join(sorted(U8["lost"])) or "none"))
    o.write("headline method: STATIC (owner 2026-12-22 22:38): no edge requests; ours = the shipped route's kernel-only time (helper kwin's re-time), "
            "Dynamatic = cycles x its STA period (helper sta); v32's nextpnr: research/data/v32/v32_code.sh V32_NPNR\n")
    o.write("request\tarray\tcores\tmem\ttime_min\ttasks x cores\ttime basis (3x the longest same-kind run, cap 720)\twhat\n")
    for name, arr, c, m, t, why, body, what in R:
        a, b = arr.split("-"); n = int(b) - int(a) + 1
        o.write("%s\t%s\t%d\t%s\t%d\t%d x %d = %d cores\t%s\t%s\n" % (name, arr, c, m, t, n, c, n * c, "; ".join(why), what))
for f in os.listdir(os.path.join(OUT, "requests_NOT_FILED")):
    if f.startswith("v32"):
        os.remove(os.path.join(OUT, "requests_NOT_FILED", f))
for name, arr, c, m, t, why, body, what in R:
    with open(os.path.join(OUT, "requests_NOT_FILED", name + ".sh"), "w") as o:
        o.write("#!/bin/bash\n#CLUSTER array=%s cores=%d mem=%s time=%d\n" % (arr, c, m, t))
        o.write("# %s (research, NOT FILED; %s): flow v32 = v30 + x8 form (u8m) + M3 + %s (adopted in <ADOPTION COMMIT(S)>) -- %s.\n" % (name, stamp, ",".join(names) or "nothing", what))
        o.write("# Body: %s. It refuses a checkout that is not flow v32 for this ADOPTED set (research/data/v32/v32_code.sh v32_check:\n" % body.split()[-1])
        o.write("# research/data/v32/fingerprints.txt) and any input whose md5 is not the list's.\n")
        o.write("# Sizing: cores %d, mem %s; time %d = 3x the farm's longest run of the same kernels and the kind named (research/data/v32/hist/times.tsv; a rebuild: the build), floor 60, cap 720: %s.\n" % (c, m, t, "; ".join(why)))
        if name.startswith("v32r"):
            o.write("# WHEN: after its arm requests are done and research/data/v32/mk_v32_specs.sh e1 <them> has written the part (set array to its line count, grep -c), and\n"
                    "# after $SHARED/research_tc/%s is installed with patches/ and a cells/verify/toolchain.sh fingerprint (v32_code.sh v32_tc refuses otherwise).\n" % "npnr_a21")
        if name == "v32b":
            o.write("# WHEN: after $SHARED/research_tc/npnr_a21 is installed (v32_code.sh v32_tc).\n")
        if name == "v32dr":
            o.write("# WHEN: after research/data/v32/v32_dynstage.sh staged every kernel of dyn_tasks.txt at $SHARED/dyn38/front_v32[_F] and its manifest is committed.\n"
                    "# Dynamatic's nextpnr is the default toolchain's (6e5d224472232d5d, as every Dynamatic row): v32's a21 is ours only.\n")
        for l_ in open(os.path.join(D, "provisional.txt")):
            if l_.strip() and not l_.startswith("#") and re.search(r"\b%s\b" % re.escape(l_.split("\t")[0]), what):
                o.write("# PROVISIONAL: %s's rows may move once the auto_size.sh marker fix lands (research/data/v32/provisional.txt).\n" % l_.split("\t")[0])
        o.write("# LOCAL CHECK: research/data/v32/dryrun/ (the step stubbed).\n# PREDICTION: <research, before filing>\n")
        o.write("# READ: result.txt per task; %s.\n%s\n" % ("research/tools/headline38/assemble_v32.sh" if name == "v32b" else
                "the status= line (no speed figure: the static table is helper sta's / kwin's)", body))
print(open(os.path.join(OUT, "plan.txt")).read(), end="")
