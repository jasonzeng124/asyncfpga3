#!/usr/bin/env python3
"""T265: bdc/emit.py's module-level values (every UPPERCASE global, repr) at OLD with BDC_TRIP_FUSE=1 BDC_TRIP_SPLIT=3
against NEW with neither, under many environments (each knob it reads near fusion, alone and in random combinations).
usage: globals_eq.py OLD_WT NEW_WT [N_RANDOM]"""
import json, os, random, subprocess, sys
OLD, NEW = sys.argv[1], sys.argv[2]; NR = int(sys.argv[3]) if len(sys.argv) > 3 else 60
DUMP = ("import sys, json; sys.path.insert(0, sys.argv[1] + '/bdc'); import emit\n"
        "def c(v):\n"
        "    if isinstance(v, (set, frozenset)): return sorted(repr(x) for x in v)\n"
        "    if isinstance(v, dict): return sorted((repr(k), c(x)) for k, x in v.items())\n"
        "    if isinstance(v, (list, tuple)): return [c(x) for x in v]\n"
        "    return repr(v)\n"
        "print(json.dumps({k: json.dumps(c(v)) for k, v in vars(emit).items() if k.isupper() or k.startswith('_') and k[1:2].isupper()"
        " if not k.startswith('TRIP_SPLIT')}, sort_keys=True))")
V = {"BDC_CAST_FUSE": ["0", "1"], "BDC_MAX_FUSE_NODES": ["4", "16", "64"], "BDC_RING_FUSE_MAX": ["8", "64"],
     "BDC_SIBLING_FUSE": ["0", "1"], "BDC_RING_FUSE": ["0", "1", "2"], "BDC_AUTO": ["0", "1"], "BDC_OP_FUSION": ["0", "1"],
     "BDC_FORK_DEDUP": ["0", "1"], "BDC_CONST_DATA": ["0", "1"], "BDC_FORK_FUSION": ["0", "1"], "BDC_TRIP_FUSE_NEGCTL": ["0", "1"],
     "BDC_CONST_FOLD": ["0", "1"]}
def dump(wt, env):
    e = {"PATH": os.environ["PATH"], "HOME": os.environ["HOME"], **env}
    r = subprocess.run([sys.executable, "-c", DUMP, wt], env=e, capture_output=True, text=True)
    return json.loads(r.stdout) if r.returncode == 0 else {"ERR": r.stderr[-300:]}
envs = [{}] + [{k: v} for k, vs in V.items() for v in vs]
rng = random.Random(265)
envs += [{k: rng.choice(vs) for k, vs in V.items() if rng.random() < 0.5} for _ in range(NR)]
bad = 0
for env in envs:
    kn = {} if os.environ.get("CONTROL") == "1" else {"BDC_TRIP_FUSE": "1", "BDC_TRIP_SPLIT": "3"}   # CONTROL=1: old without the knobs (must differ)
    a = dump(OLD, {**env, **kn}); b = dump(NEW, env)
    d = sorted(k for k in set(a) | set(b) if a.get(k) != b.get(k))
    if d:
        bad += 1; print("DIFF", env, d[:8], [(a.get(k, "-")[:60], b.get(k, "-")[:60]) for k in d[:3]])
print(f"envs {len(envs)}, differing {bad}; globals compared {len(b)}")
