#!/usr/bin/env python3
"""fe_unroll_check.py MLIR -- bdc/frontend.sh, after step 4d unrolled a loop whose copies added memory accesses: does
the unrolled form satisfy criterion C (research/data/unrollmem, adopted 2026-12-06 after suite13t_s5a_v21um_a / _b)?
Every mem_controller must have at most 2 kernel accessors (the unroll may add one arbiter level, never a tree), or be
one bdc BANKS (BDC_MEM_BANK: four accessors, load / store / load / store, the parity split proved, each pair a two-port
pair). Measured: the banked class 24 pairs -41.0 %, the at-most-2 class 22 pairs -23.7 % (every pair faster), what C
keeps rolled 36 pairs +12.4 % (a 3-way tree on a port that had one load: up to +55 %).
The bank is bdc's decision, so it is asked, not re-derived: bdc/emit.py runs on the MLIR with the flow's memory knobs
(BDC_MEM_2PORT and its companions, as the flow sets them) and its BDC_MEM_BANK lines are read. Exit 0 with one line
when C holds; exit 1 with the reason otherwise (frontend.sh then makes the kernel again rolled)."""
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
FLOWMEM = dict(BDC_AUTO_REWRITES="0", BDC_MEM_FASTFALL="2", BDC_SHIFT_MASK="1", BDC_STORE_LOOPTOKEN="2",
               BDC_MEM_TOKLINK="1", BDC_STORE_LOOPTOKEN_FIFO="3", BDC_MEM_2PORT="1", BDC_STORE_OPLINK="2",
               BDC_MEM_TOKLINK_DEPTH="2")


def controllers(text):
    """[(name, kernel accessors)]: one entry per mem_controller, its accessors counted by their address operands."""
    out = []
    for l in text.split("\n"):
        if " = mem_controller[" not in l:
            continue
        name = re.search(r'handshake.name = "([^"]+)"', l)
        ops = re.search(r"\] %\w+ \(([^)]*)\)", l)
        out.append((name.group(1) if name else "?", len(re.findall(r"%addressResult", ops.group(1))) if ops else 0))
    return out


def main():
    path = sys.argv[1]
    ctl = controllers(open(path).read())
    big = [(n, a) for n, a in ctl if a > 2]
    env = dict(os.environ, **FLOWMEM)
    r = subprocess.run([sys.executable, os.path.join(HERE, "emit.py"), path, "--no-top", "--host-mem", "-o", os.devnull],
                       env=env, capture_output=True, text=True)
    if r.returncode != 0:
        print("fe_unroll_check: C fails: bdc does not emit the unrolled form (%s)" % (r.stderr.strip().split("\n")[-1][:200]))
        return 1
    if not big:
        print("fe_unroll_check: C holds: every controller has at most 2 accessors (%s)" % (
            ", ".join("%s %d" % c for c in ctl) or "no memory"))
        return 0
    if any(a != 4 for _, a in big):
        print("fe_unroll_check: C fails: %s (more than 2 accessors and not 4, so not bankable)" % ", ".join(
            "%s %d" % c for c in big if c[1] != 4))
        return 1
    banked = [l for l in r.stderr.split("\n") if l.startswith("emit: BDC_MEM_BANK:") and " on bank " in l]
    refused = [l for l in r.stderr.split("\n") if l.startswith("emit: BDC_MEM_BANK:") and " not banked" in l]
    if refused or len(banked) != len(big):
        print("fe_unroll_check: C fails: %d controller(s) with 4 accessors, %d banked%s" % (
            len(big), len(banked), ("; " + refused[0][:200]) if refused else ""))
        return 1
    print("fe_unroll_check: C holds: %s banked; the rest at most 2 accessors" % ", ".join(n for n, _ in big))
    return 0


if __name__ == "__main__":
    sys.exit(main())
