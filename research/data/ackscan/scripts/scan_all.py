#!/usr/bin/env python3
"""scan_all.py OUTDIR -- every v30 shipped route (research/data/headline38/ours_v30.tsv and
research/data/validation/table/ours_val.tsv): resolve the fixture MLIR (spec MLIR=, else by set and form) and the
spec's BDC_* env, run scan_kernel.sh once per distinct (MLIR, env), write OUTDIR/routes_scan.tsv (one row per route)
and OUTDIR/hits.tsv (every C node with an (M) site or a non-storage ack reader, per distinct netlist)."""
import hashlib, os, subprocess, sys, concurrent.futures as cf
W = "/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/ackscan/wt"
S = "/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/ackscan/scripts"
OUT = sys.argv[1]
routes = []
for tset, tsv in (("hl37", "research/data/headline38/ours_v30.tsv"), ("val", "research/data/validation/table/ours_val.tsv")):
    lines = open(os.path.join(W, tsv)).read().splitlines()
    hdr = lines[0].split("\t")
    for ln in lines[1:]:
        r = dict(zip(hdr, ln.split("\t")))
        spec = open(os.path.join(W, r["spec"])).read().splitlines()
        kv = {l.split("=", 1)[0]: l.split("=", 1)[1] for l in spec if "=" in l and not l.startswith("#")}
        env = " ".join(sorted(t for t in kv.get("ENV", "").split() if t.startswith("BDC_")))
        form = r["form"]
        k = r["kernel"]
        m = kv.get("MLIR", "-")
        if m in ("-", ""):
            base = "cloud/fixtures" if tset == "hl37" else "research/data/validation/fixtures"
            sub = {"x2": "frontend", "x4": "frontend_u4", "u4": "frontend_u4", "p8": "frontend_p8"}[form]
            m = f"{base}/{sub}/{k}/comp/handshake_transformed.mlir"
        routes.append(dict(set=tset, kernel=k, seed=r["seed"], form=form, spec=r["spec"], mlir=m, env=env,
                           part=r["part"], task=r["task"], lat=r["lat_ship"]))
keys = {}
for r in routes:
    key = hashlib.md5((r["mlir"] + "|" + r["env"]).encode()).hexdigest()[:8]
    r["key"] = key
    keys.setdefault(key, (r["mlir"], r["env"], f"{r['kernel']}_{r['form']}_{key}"))


def run(key):
    mlir, env, name = keys[key]
    o = os.path.join(OUT, "nl", name)
    p = subprocess.run([S + "/scan_kernel.sh", os.path.join(W, mlir), o, env], capture_output=True, text=True,
                       env=dict(os.environ, TMPDIR="/tmp/bot/tmp/ackscan"))
    return key, (p.stdout.strip().splitlines() or ["?"])[-1] + (" ERR " + p.stderr.strip()[-200:] if p.returncode else "")


res = {}
with cf.ThreadPoolExecutor(3) as ex:
    for key, msg in ex.map(run, sorted(keys)):
        res[key] = msg
        print(key, keys[key][2], msg, flush=True)
with open(os.path.join(OUT, "routes_scan.tsv"), "w") as f:
    print("set\tkernel\tseed\tform\tpart\ttask\tspec\tmlir\tnetlist\tscan_summary", file=f)
    for r in routes:
        print("\t".join([r["set"], r["kernel"], r["seed"], r["form"], r["part"], r["task"], r["spec"], r["mlir"],
                         keys[r["key"]][2], res[r["key"]]]), file=f)
with open(os.path.join(OUT, "hits.tsv"), "w") as f:
    first = True
    for key in sorted(keys):
        p = os.path.join(OUT, "nl", keys[key][2], "scan.tsv")
        if not os.path.exists(p):
            continue
        ls = open(p).read().splitlines()
        if first:
            print("netlist\t" + ls[1], file=f)
            first = False
        for ln in ls[2:]:
            print(keys[key][2] + "\t" + ln, file=f)
