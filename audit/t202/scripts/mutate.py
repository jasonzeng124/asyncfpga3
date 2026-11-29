#!/usr/bin/env python3
"""Mutation tests (throwaway copies): copy the scratch project, apply one exact textual mutation (asserted unique),
build with lake, and list every declaration that fails.  Usage: mutate.py OUTDIR"""
import os, re, shutil, subprocess, sys
out = sys.argv[1]
SRC = "/tmp/bot/t202/proj"
ST, MO = "Src/StoreToken.lean", "Src/MemOrder.lean"
MUTS = {
  # (a) the ring's join no longer waits for every store's completion
  "a1_drop_joinS": (ST, "  joinS : ∀ s, Waits R.cNext (R.comp s)\n", ""),
  "a2_joinS_one_store": (ST, "  joinS : ∀ s, Waits R.cNext (R.comp s)\n",
                         "  joinS : ∃ s0, Waits R.cNext (R.comp s0)\n"),
  # (b) the ring's steer reads a different test / not T's polarity
  "b1_drop_tapS": (ST, "  tapS  : Copies R.condS R.cond\n", ""),
  "b2_tapS_other_channel": (ST, "  tapS  : Copies R.condS R.cond\n", "  tapS  : Copies R.condS R.ctl\n"),
  "b3_steer_polarity": (ST, "  steer : SteerOut R.cExit R.xb R.condS R.cNext\n",
                        "  steer : SteerOut R.cExit (!R.xb) R.condS R.cNext\n"),
  # ExitD: ctrlEnd' does not wait for the ring (ctl_end_no_ring's piece)
  "e1_drop_endJ_D": (ST, "  endJ : Waits E.ctrlEnd' R.cExit\n", ""),
  # (c) Acc.Kept without "store k after load k"
  "c1_drop_chain": (MO, "  chain    : ∀ k, A.tL k < A.tS k\n", ""),
  # extra: Acc.Kept without `distinct` (one access at a time): which theorem uses it?
  "x1_drop_distinct": (MO, "  distinct : ∀ j k, A.tS j ≠ A.tL k\n", ""),
  # (d) loads_sequential without NoRAW
  "d1_drop_noraw": (MO, "theorem loads_sequential (A : Acc) (h : A.Kept) (hr : NoRAW A) (init : Nat → Nat) (k v : Nat) :",
                    "theorem loads_sequential (A : Acc) (h : A.Kept) (init : Nat → Nat) (k v : Nat) :"),
}
env = dict(os.environ); env["PATH"] = os.path.expanduser("~/.elan/bin") + ":" + env.get("PATH", "")
names = sys.argv[2:] or list(MUTS)
for name in names:
    f, old, new = MUTS[name]
    d = os.path.join(out, name)
    shutil.rmtree(d, ignore_errors=True)
    os.makedirs(os.path.join(d, "Src"))
    for x in ("lakefile.toml", "lean-toolchain", ST, MO):
        shutil.copy(os.path.join(SRC, x), os.path.join(d, x))
    s = open(os.path.join(d, f)).read()
    assert s.count(old) == 1, (name, s.count(old))
    open(os.path.join(d, f), "w").write(s.replace(old, new))
    p = subprocess.run(["lake", "build"], cwd=d, capture_output=True, text=True, env=env)
    log = p.stdout + p.stderr
    open(os.path.join(d, "build.log"), "w").write(log)
    # map each error line to the declaration that contains it
    errs = {}
    for m in re.finditer(r"error: (Src/\w+\.lean):(\d+):\d+: (.*)", log):
        fn, ln, msg = m.group(1), int(m.group(2)), m.group(3)
        lines = open(os.path.join(d, fn)).read().split("\n")
        decl = "?"
        for i in range(ln - 1, -1, -1):
            mm = re.match(r"\s*(?:theorem|def|structure|example|abbrev|instance)\s*([^\s:({]*)", lines[i])
            if mm and not lines[i].startswith("  "):
                decl = (mm.group(1) or "example") + f"@{i+1}"; break
        errs.setdefault(f"{fn.split('/')[-1]}:{decl}", []).append(msg[:90])
    status = "BUILD FAILS" if p.returncode else "BUILD PASSES"
    print(f"== {name}: {status} (lake exit {p.returncode}); failing declarations: {len(errs)}")
    for k, v in errs.items():
        print(f"   {k}: {v[0]}" + (f"  (+{len(v)-1} more)" if len(v) > 1 else ""))
