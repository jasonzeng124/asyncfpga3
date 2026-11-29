#!/usr/bin/env python3
"""Own axiom audit: generate a Lean file that imports the modules and #print axioms for each named theorem,
run it with `lake env lean` inside the given project, and fail unless every theorem is found and depends only on
propext / Classical.choice / Quot.sound.  Usage: axcheck.py PROJDIR OUTFILE"""
import re, subprocess, sys, os
proj, outf = sys.argv[1], sys.argv[2]
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
ST = "Formal.Rewrite.StoreToken."
MO = "Formal.Rewrite.MemOrder."
names = [ST + n for n in """exit_after memEnd_after_stores memEnd_after_stores_d exitjoin_after_stores orig_exit_after
out_after_stores merge_took_T_exit block_order_last port_order_last one_store_last two_stores_reorder ctl_nojoin
ctl_steer_other_test ctl_end_no_ring nonvacuous_fill ok_trace""".split()] + \
        [MO + n for n in "only_reorder loads_sequential stores_sequential raw_reorders".split()]
src = "import Src.StoreToken\nimport Src.MemOrder\n" + "".join(f"#print axioms {n}\n" for n in names)
chk = os.path.join(proj, "AxCheck.lean")
open(chk, "w").write(src)
env = dict(os.environ); env["PATH"] = os.path.expanduser("~/.elan/bin") + ":" + env.get("PATH", "")
p = subprocess.run(["lake", "env", "lean", "AxCheck.lean"], cwd=proj, capture_output=True, text=True, env=env)
out = p.stdout + p.stderr
open(outf, "w").write(out)
bad = 0
res = {}
# messages: 'X' depends on axioms: [a, b]   |   'X' does not depend on any axioms
for m in re.finditer(r"'([^']+)' depends on axioms: \[([^\]]*)\]", out, re.S):
    res[m.group(1)] = [a.strip() for a in m.group(2).replace("\n", " ").split(",") if a.strip()]
for m in re.finditer(r"'([^']+)' does not depend on any axioms", out):
    res[m.group(1)] = []
for n in names:
    if n not in res:
        print(f"MISSING  {n}"); bad += 1; continue
    extra = [a for a in res[n] if a not in ALLOWED]
    tag = "OK      " if not extra else "BAD     "
    if extra: bad += 1
    print(f"{tag} {n}: {res[n]}" + (f"   <-- disallowed {extra}" if extra else ""))
if "error" in out.lower():
    print("LEAN ERRORS in output:"); print(out); bad += 1
print(f"lean exit {p.returncode}; theorems {len(names)}; bad {bad}")
sys.exit(1 if bad or p.returncode else 0)
