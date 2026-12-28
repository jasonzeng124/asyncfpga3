#!/usr/bin/env python3
"""ladder.py SIZES SHIP_TRIMS KE_TRIMS LINES_TSV OUTDIR -- the rungs below the knife edge, as trims files (MACRO=LEN per
line that differs from SIZES, the built lengths), written to OUTDIR/<rung>.txt:
  ship   the shipped route's own trims (copied)
  ke     the knife-edge proposal (copied; ke_iter.sh's ke_trims.txt)
  ke1    every line the knife edge shortened against ship, one more element shorter (floor 1)
  keN    the same, N more elements shorter (floor 1), N = 2 .. until every such line is at 1 (the last is keall)
  dN     EVERY line the bits can shorten (below) N elements below its knife-edge length (floor 1), N = 1 .. until
         all are at 1 (= all1): the lines the knife edge kept at their length move too
  all1   every kernel line the bits can shorten (LINES_TSV: corner_audit's lines.tsv on the knife-edge route; a line
         whose `why` says "trim: kept (no entry can be set by bits ...)" cannot move) at 1 element
Prints one line per rung: its name, the lines it changes against ship, the kernel elements it removes."""
import os, re, sys

def rd_vh(p):
    return {m.group(1): int(m.group(2)) for m in (re.match(r"`define\s+(\S+)\s+(\d+)", l) for l in open(p)) if m}

def rd_tr(p):
    return {k: int(v) for k, v in (t.split("=") for t in open(p).read().split())}

sz, ship, ke = rd_vh(sys.argv[1]), rd_tr(sys.argv[2]), rd_tr(sys.argv[3])
out = sys.argv[5]; os.makedirs(out, exist_ok=True)
eff = lambda tr: {k: tr.get(k, v) for k, v in sz.items()}
es, ek = eff(ship), eff(ke)
trimmable = set()
for l in open(sys.argv[4]).read().splitlines()[1:]:
    f = l.split("\t")
    if len(f) >= 8 and "no entry can be set by bits" not in f[7] and sz.get(f[0], 0) >= 2:
        trimmable.add(f[0])
shortened = [k for k in sz if ek[k] < es[k]]
rungs = {"ship": es, "ke": ek}
nmax = max([ek[k] - 1 for k in shortened] + [1])
for n in range(1, nmax + 1):
    rungs["ke%d" % n] = {k: (max(1, ek[k] - n) if k in shortened else ek[k]) for k in sz}
dmax = max([ek[k] - 1 for k in trimmable] + [1])
for n in range(1, dmax + 1):
    rungs["d%d" % n] = {k: (max(1, ek[k] - n) if k in trimmable else ek[k]) for k in sz}
rungs["all1"] = {k: (1 if k in trimmable else ek[k]) for k in sz}
for name, e in rungs.items():
    with open(os.path.join(out, name + ".txt"), "w") as f:
        for k in sorted(e):
            if e[k] != sz[k]:
                f.write("%s=%d\n" % (k, e[k]))
    ch = ["%s %d->%d" % (k.replace("BD_SZ_BRIDGE_I_UDUT_", ""), es[k], e[k]) for k in sorted(sz) if e[k] != es[k]]
    print("%-5s removes %3d element(s) vs ship; %s" % (name, sum(es[k] - e[k] for k in sz), ", ".join(ch) or "-"))
