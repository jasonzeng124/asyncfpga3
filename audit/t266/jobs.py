#!/usr/bin/env python3
"""T266: job lines for emit1.sh (WT FIXTURE OUTDIR TAG VAR=VALUE...), for xargs -L1.
usage: jobs.py fixtures|specs|fuzz OLD_WT NEW_WT OUTROOT [GLOB]
OLD = e87c8c2fe8 (flow v29, caps 64), NEW = ca6b90703a (flow v30, caps 128).  Per fixture, flow env (BDC_AUTO=1 ...):
  flow|old, flow|new      no caps in the environment (each tree's default)
  e128|old                OLD + BDC_MAX_FUSE_NODES=128 BDC_RING_FUSE_MAX=128 (the A/B's way)  -> against flow|new
  n128|new                NEW + the same caps in ENV (the A/B's way at v30)                    -> against flow|new
  n64|new                 NEW + caps 64 in ENV                                                 -> against flow|old
specs: every research spec (research/data/**/*.spec on NEW) with its own ENV: spec|old / spec|new as written, and
  spec_nocaps|new with any BDC_MAX_FUSE_NODES / BDC_RING_FUSE_MAX stripped."""
import glob, os, sys
mode, OLD, NEW, OUT = sys.argv[1:5]
FLOW = ("BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 "
        "BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1").split()
C128 = ["BDC_MAX_FUSE_NODES=128", "BDC_RING_FUSE_MAX=128"]; C64 = ["BDC_MAX_FUSE_NODES=64", "BDC_RING_FUSE_MAX=64"]
def job(wt, fx, tag, env):
    d = os.path.join(OUT, tag.replace("|", "__").replace("/", "_"))
    print(wt, fx, d, tag, " ".join(env))
if mode in ("fixtures", "fuzz"):
    g = sys.argv[5] if len(sys.argv) > 5 else f"{NEW}/cloud/fixtures/*/*/comp/handshake_transformed.mlir"
    for fx in sorted(glob.glob(g)):
        name = "/".join(fx.split("/")[-4:-2]) if fx.endswith("comp/handshake_transformed.mlir") else "fz/" + os.path.basename(fx)[:-5]
        job(OLD, fx, f"{name}|flow|old", FLOW); job(NEW, fx, f"{name}|flow|new", FLOW)
        job(OLD, fx, f"{name}|e128|old", FLOW + C128); job(NEW, fx, f"{name}|n128|new", FLOW + C128)
        job(NEW, fx, f"{name}|n64|new", FLOW + C64)
elif mode == "specs":
    for sp in sorted(glob.glob(f"{NEW}/research/data/**/*.spec", recursive=True)):
        kv = {}
        for line in open(sp):
            if "=" in line and not line.startswith("#"):
                k, v = line.rstrip("\n").split("=", 1); kv[k] = v
        if "ENV" not in kv or "K" not in kv:
            continue
        name = "spec/" + os.path.relpath(sp, f"{NEW}/research/data")[:-5].replace("/", ":")
        mlir = kv.get("MLIR", "-")
        fx = f"{NEW}/{mlir}" if mlir not in ("-", "") else f"{NEW}/cloud/fixtures/frontend/{kv['K']}/comp/handshake_transformed.mlir"
        if not os.path.exists(fx):
            print("#MISSING", sp, fx, file=sys.stderr); continue
        env = ["BDC_AUTO=1", "BDC_AUTO_REWRITES=0"] + kv["ENV"].split()
        job(OLD, fx, f"{name}|spec|old", env); job(NEW, fx, f"{name}|spec|new", env)
        job(NEW, fx, f"{name}|spec_nocaps|new", [e for e in env if e.split("=")[0] not in ("BDC_MAX_FUSE_NODES", "BDC_RING_FUSE_MAX")])
