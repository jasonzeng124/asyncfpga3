#!/usr/bin/env python3
"""T265: job lines for emit1.sh (one per line: WT FIXTURE OUTDIR TAG VAR=VALUE...), for xargs -L1.
usage: jobs.py fixtures|specs|fuzz OLD_WT NEW_WT OUTROOT [FUZZ_FX_DIR]
  fixtures: every cloud/fixtures/SET/K of NEW_WT (the 47 suite forms are among them), each config below on both sides
  specs:    research/data/suite/board/v29/*.spec (BOARD-QUEUE item 75), each spec's own ENV, both sides (+ old with =3)
  fuzz:     FUZZ_FX_DIR/*.mlir (T262's fuzz / hand fixtures rebuilt), flow pair + v28 + three knob pairs
TAG = SET/K|CFG|SIDE.  Old side = 29295c8753 with BDC_TRIP_FUSE=1 BDC_TRIP_SPLIT=3 (the v29 composition as knobs);
new side = c42537904d with no knob."""
import glob, os, sys
mode, OLD, NEW, OUT = sys.argv[1:5]
FLOW = ("BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 "
        "BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1").split()
KN = ["BDC_TRIP_FUSE=1", "BDC_TRIP_SPLIT=3"]
KNOBS = {"dedup": ["BDC_FORK_DEDUP=1"], "cast0": ["BDC_CAST_FUSE=0"], "caps48": ["BDC_MAX_FUSE_NODES=4", "BDC_RING_FUSE_MAX=8"],
         "sib0": ["BDC_SIBLING_FUSE=0"], "cdata": ["BDC_CONST_DATA=1"], "ring1": ["BDC_RING_FUSE=1"], "ring0": ["BDC_RING_FUSE=0"],
         "opf0": ["BDC_OP_FUSION=0"], "negctl": ["BDC_TRIP_FUSE_NEGCTL=1"], "forkf0": ["BDC_FORK_FUSION=0"],
         "auto0": ["BDC_AUTO=0"], "caps16": ["BDC_MAX_FUSE_NODES=16", "BDC_RING_FUSE_MAX=16"]}
def job(wt, fx, tag, env):
    d = os.path.join(OUT, tag.replace("|", "__").replace("/", "_"))
    print(wt, fx, d, tag, " ".join(env))
def pair(name, fx, cfg, env):
    job(OLD, fx, f"{name}|{cfg}|old", env + KN)
    job(NEW, fx, f"{name}|{cfg}|new", env)
if mode == "fixtures":
    for fx in sorted(glob.glob(f"{NEW}/cloud/fixtures/*/*/comp/handshake_transformed.mlir")):
        name = "/".join(fx.split("/")[-4:-2])
        pair(name, fx, "flow", FLOW)
        for k, e in KNOBS.items():
            pair(name, fx, k, [x for x in FLOW if not (k == "auto0" and x.startswith("BDC_AUTO="))] + e)
        job(OLD, fx, f"{name}|v28|old", FLOW)
        job(NEW, fx, f"{name}|stale_on|new", FLOW + KN + ["BD_SKEW_GATE_LAPS_OFF=1", "X4_ALWAYS=1"])
        job(NEW, fx, f"{name}|stale_off|new", FLOW + ["BDC_TRIP_FUSE=0"])
        job(NEW, fx, f"{name}|split1|new", FLOW + ["BDC_TRIP_SPLIT=1"])
        job(NEW, fx, f"{name}|split2|new", FLOW + ["BDC_TRIP_SPLIT=2"])
elif mode == "specs":
    for sp in sorted(glob.glob(f"{NEW}/research/data/suite/board/v29/*.spec")):
        kv = {}
        for line in open(sp):
            if "=" in line and not line.startswith("#"):
                k, v = line.rstrip("\n").split("=", 1); kv[k] = v
        name = "spec/" + os.path.basename(sp)[:-5]
        fx = f"{NEW}/{kv['MLIR']}" if kv.get("MLIR", "-") not in ("-", "") else \
             f"{NEW}/cloud/fixtures/frontend/{kv['K']}/comp/handshake_transformed.mlir"
        env = ["BDC_AUTO=1", "BDC_AUTO_REWRITES=0"] + kv["ENV"].split()
        job(OLD, fx, f"{name}|spec|old", env)
        job(NEW, fx, f"{name}|spec|new", env)
        job(NEW, fx, f"{name}|spec_noknob|new", [e for e in env if e.split("=")[0] not in
                                                ("BDC_TRIP_FUSE", "BDC_TRIP_SPLIT", "BD_SKEW_GATE_LAPS_OFF", "X4_ALWAYS")])
        if "BDC_TRIP_SPLIT=3" not in env:
            job(OLD, fx, f"{name}|spec_s3|old", env + ["BDC_TRIP_SPLIT=3"])
elif mode == "fuzz":
    for fx in sorted(glob.glob(f"{sys.argv[5]}/*.mlir")):
        name = "fz/" + os.path.basename(fx)[:-5]
        pair(name, fx, "flow", FLOW)
        for k in ("dedup", "cast0", "caps48"):
            pair(name, fx, k, FLOW + KNOBS[k])
        job(OLD, fx, f"{name}|v28|old", FLOW)
