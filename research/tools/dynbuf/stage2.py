#!/usr/bin/env python3
"""stage2.py SCOPE RUNS DEST OUTDIR -- the farm inputs of dynbuf_all from the MILP sweep. RUNS = a local sweep.py tree
(RUNS/<kf>/<arm>/) or dynbuf_milp's $SHARED/dyn38/milp_out (<kf>/<arm>.tar.gz, one tar per arm holding <arm>/; the
frequencies then in milp_out's sibling milp_in/<kf>/freq_vec.csv, or milp_in_rolled/ for the rolled-C scope):
  * every DISTINCT MILP placement (hw.mlir md5) of every kernel/front whose on-merges reproduced, copied as a
    front.sh-style K dir to DEST/<front>__<arm>/<K>/ (v/, export.mlir, est.txt, vsim.txt, vec.src, vec.hex, hw.mlir,
    shape.txt, line.txt: what build38.sh reads); <arm> = the placement's first arm (fpga20 before fpl22, CP ascending);
    a MILP placement whose hw.mlir equals on-merges' is not staged (it IS on-merges: its route is the om row's);
    a placement ALREADY staged keeps its name: if an arm of its group has DEST/<front>__<arm>/<K>/hw.mlir with the
    group's md5, that arm names it (helper dynedge 2026-12-24: an arm added later at a smaller CP -- the edge rule's
    next steps, e.g. CP 24 reproducing a CP-32 placement -- would otherwise rename a routed, maybe picked, placement:
    its routes rows would match no placement and its circuit would be staged and routed again under a new name);
    the placement's CP column is its name's, its arms column lists every arm that gave it;
  * OUTDIR/front_milp_manifest.sha256: sha256 of every staged file, paths ./front_milp/<front>__<arm>/<K>/... relative
    to DEST's parent ($SHARED/dyn38);
  * OUTDIR/arms_all.tsv: every arm of the sweep (also refused / infeasible / failed ones, with the line's reason);
  * OUTDIR/placements.tsv: every distinct placement (kernel, front, name, arms that gave it, cycles, buffers, its
    model-kind group (algo, cycles, buffer census) and whether it is that group's smallest-CP member);
  * OUTDIR/refused.tsv: kernel/fronts with no MILP rows, and why.
Nothing is routed here."""
import collections, glob, hashlib, os, re, shutil, sys, tarfile

SCOPE, RUNS, DEST, OUT = sys.argv[1:5]
FILES = ["export.mlir", "est.txt", "vsim.txt", "vec.src", "vec.hex", "hw.mlir", "shape.txt", "line.txt"]
ALG = {"on-merges": 0, "fpga20": 1, "fpl22": 2}


def md5(p):
    return hashlib.md5(open(p, "rb").read()).hexdigest()


class Arm:
    """one arm of the sweep, from a directory or a tar (<arm>/... members)"""
    def __init__(self, d, a):
        self.d, self.a = d, a
        self.tar = os.path.join(d, a + ".tar.gz")
        self.t = tarfile.open(self.tar) if os.path.exists(self.tar) else None

    def read(self, f):
        if self.t:
            m = self.t.extractfile("%s/%s" % (self.a, f))
            return m.read()
        return open(os.path.join(self.d, self.a, f), "rb").read()

    def exists(self, f):
        if self.t:
            try:
                self.t.getmember("%s/%s" % (self.a, f))
                return True
            except KeyError:
                return False
        return os.path.exists(os.path.join(self.d, self.a, f))

    def vfiles(self):
        if self.t:
            return sorted(m.name.split("/", 2)[2] for m in self.t.getmembers() if m.isfile() and m.name.startswith(self.a + "/v/"))
        return sorted(os.listdir(os.path.join(self.d, self.a, "v")))


def parse(ln):
    d = dict(status="fail", reason=ln.split("|", 2)[-1].strip()[:200])
    if "| ok |" in ln:
        m = re.search(r"\| buffers (\d+) \[([^]]*)\] \| cycles_sum (\d+) \| (\d+) calls, (\d+) differ \| milp_wall_s (\S+)( cbc (\S+))? \|"
                      r" hw (\w+) \| vsim (.*?)( \| wall_s (\d+))?$", ln)
        if not m:
            d["reason"] = "unparsed ok line"
            return d
        d.update(status="ok", reason="-", nbuf=int(m.group(1)), census=" ".join(sorted(m.group(2).split())), cycles=int(m.group(3)),
                 calls=int(m.group(4)), differ=int(m.group(5)), milp_s=m.group(6), cbc=m.group(8) or "-", vsim=m.group(10).strip())
    elif "INFEASIBLE" in ln:
        d["status"] = "infeasible"
    w = re.search(r"\| wall_s (\d+)", ln)
    d["wall_s"] = w.group(1) if w else "-"
    return d


scope = [l.rstrip("\n").split("\t") for l in open(SCOPE) if l.strip() and not l.startswith("#")]
os.makedirs(DEST, exist_ok=True)
os.makedirs(OUT, exist_ok=True)
arms_rows, plc_rows, ref_rows, man = [], [], [], []
for kf, k, form, front, fx, mf, env, st in scope:
    d = os.path.join(RUNS, kf)
    AO = {}
    if os.path.isdir(d):
        for a in os.listdir(d):
            a = a[:-7] if a.endswith(".tar.gz") else a
            if os.path.isdir(os.path.join(d, a)) or os.path.exists(os.path.join(d, a + ".tar.gz")):
                x = Arm(d, a)
                if x.exists("line.txt"):
                    AO[a] = x
    arms = []
    for a, x in AO.items():
        if a == "om":
            alg, cp = "on-merges", "-"
        else:
            alg, cp = a.split("_", 1)
        arms.append((ALG[alg], float(cp) if cp != "-" else 0.0, a, alg, cp, parse(x.read("line.txt").decode().strip())))
    arms.sort()
    omd = parse(AO["om"].read("line.txt").decode().strip()) if "om" in AO else None
    om_md5 = hashlib.md5(AO["om"].read("hw.mlir")).hexdigest() if omd and omd["status"] == "ok" else None
    # milp_out's sibling milp_in/ (scope_all) or milp_in_rolled/ (the rolled-C scope: milp_in/ is read-only)
    freq = [os.path.join(d, "freq_vec.csv")] + glob.glob(os.path.join(os.path.dirname(os.path.normpath(RUNS)), "milp_in*", kf, "freq_vec.csv"))
    if omd is None or omd["status"] != "ok":
        ref_rows.append((k, front, form, "on-merges did not reproduce the staged front / failed: " + (omd or {}).get("reason", "no om line")))
    elif not any(os.path.exists(f) for f in freq):
        ref_rows.append((k, front, form, "mkfreq failed: " + open(os.path.join(d, "mkfreq.failed")).read().strip().splitlines()[-1][:160]
                         if os.path.exists(os.path.join(d, "mkfreq.failed")) else "no frequencies"))
    groups = collections.OrderedDict()   # hw md5 -> arms
    for _, cpf, a, alg, cp, p in arms:
        h = hashlib.md5(AO[a].read("hw.mlir")).hexdigest() if p["status"] == "ok" else "-"
        p["hw"] = h
        if alg != "on-merges" and p["status"] == "ok":
            groups.setdefault(h, []).append((a, alg, cp, cpf, p))
    names, named = {}, {}
    kinds = collections.defaultdict(list)   # (alg, cycles, census) -> [(cpf, name)]
    for h, g in groups.items():
        a, alg, cp, cpf, p = g[0]
        if h == om_md5:
            names[h] = "om"
            continue
        kcp = cpf   # the kind group's rep: its smallest-CP member (by the placement's smallest CP, as before)
        old = [x for x in g if os.path.exists(os.path.join(DEST, "%s__%s" % (front, x[0]), k, "hw.mlir"))
               and md5(os.path.join(DEST, "%s__%s" % (front, x[0]), k, "hw.mlir")) == h]
        if old:   # staged by an earlier run: keep that name (docstring)
            a, alg, cp, cpf, p = old[0]
        names[h] = a
        named[h] = (a, alg, cp)
        kinds[(alg, p["cycles"], p["census"])].append((kcp, a))
        sd = os.path.join(DEST, "%s__%s" % (front, a), k)
        src = [os.path.join("v", f) for f in AO[a].vfiles()] + FILES
        if os.path.isdir(sd):
            # staged by an earlier run (a wave may already be routing from it): never rewritten; it must be the same
            have = sorted(os.path.relpath(os.path.join(r, f), sd) for r, _, fs in os.walk(sd) for f in fs)
            if have != sorted(src) or any(md5(os.path.join(sd, x)) != hashlib.md5(AO[a].read(x)).hexdigest() for x in src):
                sys.exit("stage2: %s exists and differs from %s/%s (a wave may be routing from it: not rewritten)" % (sd, d, a))
            continue
        os.makedirs(os.path.join(sd, "v"))
        for x in src:
            with open(os.path.join(sd, x), "wb") as fo:
                fo.write(AO[a].read(x))
    rep = {min(v)[1] for v in kinds.values()}
    if om_md5:   # the on-merges row of this kernel/front (its staged front is the static table's)
        plc_rows.append((k, front, form, env, mf, front, "om", "on-merges", "-", "om", omd["cycles"], omd["nbuf"],
                         omd["census"].replace(" ", ","), "-", "om", om_md5))
    for h, g in groups.items():
        if names[h] == "om":
            continue
        a, alg, cp = named[h]
        p = g[0][4]
        kg = "%s:%d:%s" % (alg, p["cycles"], p["census"].replace(" ", ","))
        plc_rows.append((k, front, form, env, mf, "%s__%s" % (front, a), a, alg, cp, ",".join(x[0] for x in g), p["cycles"], p["nbuf"],
                         p["census"].replace(" ", ","), kg, "rep" if a in rep else "alt", h))
    for _, cpf, a, alg, cp, p in arms:
        same = names.get(p.get("hw"), "-") if p["status"] == "ok" else "-"
        arms_rows.append((k, front, form, a, alg, cp, p["status"], p.get("nbuf", "-"), p.get("census", "-").replace(" ", ","), p.get("cycles", "-"),
                          p.get("milp_s", "-"), p.get("cbc", "-"), p.get("vsim", "-"), p.get("wall_s", "-"), p.get("hw", "-")[:12], same,
                          p["reason"] if p["status"] != "ok" else "-"))
for root, _, fs in os.walk(DEST):
    for f in fs:
        p = os.path.join(root, f)
        man.append((hashlib.sha256(open(p, "rb").read()).hexdigest(), "./%s/%s" % (os.path.basename(os.path.normpath(DEST)), os.path.relpath(p, DEST))))
man.sort(key=lambda x: x[1])
with open(os.path.join(OUT, "front_milp_manifest.sha256"), "w") as fo:
    fo.writelines("%s  %s\n" % m for m in man)
with open(os.path.join(OUT, "arms_all.tsv"), "w") as fo:
    fo.write("# kernel\tfront\tform\tarm\talgo\tCP\tstatus\tbuffers\tcensus\tcycles_sum\tmilp_wall_s\tcbc\tvsim\twall_s\thw_md5\tplacement\treason\n")
    fo.writelines("\t".join(map(str, r)) + "\n" for r in arms_rows)
with open(os.path.join(OUT, "placements.tsv"), "w") as fo:
    fo.write("# kernel\tfront\tform\tenv\tmanifest_of_front\tstaged\tname\talgo\tCP\tarms\tcycles_sum\tbuffers\tcensus\tkind_group\tkind_rep\thw_md5\n")
    fo.writelines("\t".join(map(str, r)) + "\n" for r in plc_rows)
with open(os.path.join(OUT, "refused.tsv"), "w") as fo:
    fo.write("# kernel\tfront\tform\treason\n")
    fo.writelines("\t".join(map(str, r)) + "\n" for r in ref_rows)
print("staged %d placements of %d kernel/fronts (%d refused), %d manifest lines, %d arms" % (
    len(plc_rows), len(scope), len(ref_rows), len(man), len(arms_rows)))
