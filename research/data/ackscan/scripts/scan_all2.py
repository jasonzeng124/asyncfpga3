#!/usr/bin/env python3
"""scan_all2.py OUTDIR -- as scan_all.py, but every route's netlist is emitted with bdc + cells/rtl + fixtures AT THE
COMMIT THAT BUILT IT (the farm task's auto/log.txt 'head <sha>' via amscan's routes.tsv build_dir; the 24 local p8
headline routes: flow v29 at ad0d044d93, research/data/pred8v29/README.md).  Trees: /tmp/bot/tmp/ackscan/trees/<sha>
(git archive of bdc cells/rtl cloud/fixtures research/data/validation/fixtures)."""
import csv, hashlib, os, subprocess, sys, concurrent.futures as cf
W = "/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/ackscan/wt"
S = "/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/ackscan/scripts"
TR = "/tmp/bot/tmp/ackscan/trees"
FARM = "/tmp/bot/tmp/ackscan/farm"
OUT = sys.argv[1]
am = {}
for r in csv.DictReader(open("/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/amscan/routes.tsv"), delimiter="\t"):
    if r["set"] in ("hl37", "val"):
        am[(r["set"], r["kernel"], r["seed"], r["form"])] = r
routes = []
for tset, tsv in (("hl37", "research/data/headline38/ours_v30.tsv"), ("val", "research/data/validation/table/ours_val.tsv")):
    lines = open(os.path.join(W, tsv)).read().splitlines()
    hdr = lines[0].split("\t")
    for ln in lines[1:]:
        r = dict(zip(hdr, ln.split("\t")))
        spec = open(os.path.join(W, r["spec"])).read().splitlines()
        kv = {l.split("=", 1)[0]: l.split("=", 1)[1] for l in spec if "=" in l and not l.startswith("#")}
        env = " ".join(sorted(t for t in kv.get("ENV", "").split() if t.startswith("BDC_")))
        form, k = r["form"], r["kernel"]
        a = am.get((tset, k, r["seed"], form))
        commit = None
        if a and a["build_dir"] != "-":
            lp = os.path.join(FARM, a["build_dir"], "log.txt")
            if os.path.exists(lp):
                first = open(lp).readline().split()
                commit = first[first.index("head") + 1] if "head" in first else None
        if commit is None and "pred8v29" in r["spec"]:
            commit = "ad0d044d93"
        m = kv.get("MLIR", "-")
        if m in ("-", ""):
            base = "cloud/fixtures" if tset == "hl37" else "research/data/validation/fixtures"
            sub = {"x2": "frontend", "x4": "frontend_u4", "u4": "frontend_u4", "p8": "frontend_p8"}[form]
            m = f"{base}/{sub}/{k}/comp/handshake_transformed.mlir"
        routes.append(dict(set=tset, kernel=k, seed=r["seed"], form=form, spec=r["spec"], mlir=m, env=env,
                           commit=commit or "HEAD?"))
keys = {}
for r in routes:
    key = hashlib.md5((r["commit"] + "|" + r["mlir"] + "|" + r["env"]).encode()).hexdigest()[:8]
    r["key"] = key
    keys.setdefault(key, (r["commit"], r["mlir"], r["env"], f"{r['kernel']}_{r['form']}_{r['commit'][:7]}_{key}"))


def run(key):
    commit, mlir, env, name = keys[key]
    tree = os.path.join(TR, commit) if os.path.isdir(os.path.join(TR, commit)) else W
    o = os.path.join(OUT, "nl", name)
    p = subprocess.run([S + "/scan_kernel.sh", os.path.join(tree, mlir), o, env], capture_output=True, text=True,
                       env=dict(os.environ, TMPDIR="/tmp/bot/tmp/ackscan", W=tree))
    msg = (p.stdout.strip().splitlines() or ["?"])[-1] + (" ERR " + p.stderr.strip()[-200:] if p.returncode else "")
    if p.returncode == 0:
        top = msg.split(" top ")[1].split(":")[0]
        subprocess.run(["python3", S + "/ackscan2.py", "flat.json", top], cwd=o, stdout=open(o + "/scan2.tsv", "w"),
                       stderr=subprocess.DEVNULL)
    return key, msg


res = {}
with cf.ThreadPoolExecutor(3) as ex:
    for key, msg in ex.map(run, sorted(keys)):
        res[key] = msg
        print(key, keys[key][3], msg, flush=True)
with open(os.path.join(OUT, "routes_scan.tsv"), "w") as f:
    print("set\tkernel\tseed\tform\tbuild_commit\tspec\tmlir\tnetlist\tscan_summary", file=f)
    for r in routes:
        print("\t".join([r["set"], r["kernel"], r["seed"], r["form"], r["commit"], r["spec"], r["mlir"],
                         keys[r["key"]][3], res[r["key"]]]), file=f)
with open(os.path.join(OUT, "hits.tsv"), "w") as f, open(os.path.join(OUT, "scan2_all.tsv"), "w") as g:
    first = True
    print("netlist\tX\tdata_pins_only_via_ack\tunits\tlatch_EN_only_via_ack(units)\tack_nonstorage_cells", file=g)
    for key in sorted(keys):
        d = os.path.join(OUT, "nl", keys[key][3])
        if os.path.exists(d + "/scan.tsv"):
            ls = open(d + "/scan.tsv").read().splitlines()
            if first:
                print("netlist\t" + ls[1], file=f)
                first = False
            for ln in ls[2:]:
                print(keys[key][3] + "\t" + ln, file=f)
        if os.path.exists(d + "/scan2.tsv"):
            for ln in open(d + "/scan2.tsv").read().splitlines()[2:]:
                print(keys[key][3] + "\t" + ln, file=g)
