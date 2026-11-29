#!/usr/bin/env python3
"""corner_answers.py PART_DIR [PART_DIR ...] -- were the flow's corner runs RIGHT, not only timed?

suite_one.sh's SUITE_CORNERS runs (research/tools/corner/p_corner.sh: `slowmax` = every arc at SLOW_MAX, `meas` = the
board's measured band of 2026-11-29 with slice FF and RAMB18 at the LUT band, 0.2305) run each judged route on the
kernel's period vector and keep only its period P; the calls' results are printed (BENCHRES ... odata=...) and never
compared. This compares them: per route and corner, every call's out0 against the C's (the oracle the gate uses,
research/tools/suite/oracle.sh / kernel_oracle.sh / oracle_mem.sh, on the same period vector), plus the bench's own
flags (completed == n, mism_st bit 0 clear). Arrays are not dumped in a corner run: a kernel that returns nothing
(`void`) is counted as UNCHECKED, and a memory kernel's arrays are not checked -- out0 only.

Why (2026-11-29, claude/audit T206): the suite's draws put FF / RAMB only at 0.310-0.997; the `meas` corner runs every
route with them at 0.2305 (the band's fast side) -- a check nobody read.

PART_DIR: a farm results/NAME directory (TASK/result.txt, TASK/pc_<corner>.txt), e.g. extracted with
`git archive origin/claude/cluster results/NAME | tar -x -C DIR`. Prints one line per (route, corner) and a summary;
exit 1 if any checked call is wrong or flagged."""
import glob
import os
import re
import subprocess
import sys

R = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../.."))
SPECIAL = {
    "xorshift": ("research/data/fifteen/vec_xorshift.hex", "research/tools/fifteen/kernel_oracle.sh xorshift"),
    "collatz": ("research/data/fifteen/vec_collatz.hex", "research/tools/fifteen/kernel_oracle.sh collatz"),
    "collatz64": ("research/data/fifteen/vec_c64_871.hex", "research/tools/fifteen/kernel_oracle.sh collatz64"),
    "ipow": ("research/data/fifteen/vec_ipow.hex", "research/tools/fifteen/kernel_oracle.sh ipow"),
    "isprime": ("research/data/suite/vec/isprime_period.hex", "research/tools/fifteen/kernel_oracle.sh isprime"),
    "gcd": ("research/data/suite/vec/gcd_period.hex", "research/data/gcd_draws/gcd_oracle.sh"),
}


def period_vector(k):
    """suite_one.sh's case block: (PV, oracle command)"""
    if k in SPECIAL:
        return SPECIAL[k]
    v = "kernels/%s/vec.hex" % k
    if not os.path.exists(os.path.join(R, v)):
        v = "research/data/suite/vec/%s.hex" % k
    pv = "kernels/%s/period.hex" % k
    if not os.path.exists(os.path.join(R, pv)):
        pv = "research/data/suite/vec/%s_period.hex" % k
    if not os.path.exists(os.path.join(R, pv)):
        pv = v
    return pv, "research/tools/suite/oracle.sh %s" % k


_EXP = {}


def expected(k):
    if k in _EXP:
        return _EXP[k]
    pv, orc = period_vector(k)
    path = os.path.join(R, pv)
    if not os.path.exists(path):
        _EXP[k] = (None, "no period vector %s" % pv)
        return _EXP[k]
    mem = open(path).readline().startswith("// benchvec")
    if mem:
        cmd = ["research/tools/suite/oracle_mem.sh", k, pv]
        env = dict(os.environ, ORACLE_RUNS="2", ORACLE_MEMOUT="/dev/null")
        r = subprocess.run(cmd, cwd=R, env=env, capture_output=True, text=True)
    else:
        r = subprocess.run(orc.split(), cwd=R, stdin=open(path), capture_output=True, text=True)
    if r.returncode:
        _EXP[k] = (None, "oracle failed: %s" % (r.stderr.strip().splitlines() or ["?"])[0][:120])
    else:
        _EXP[k] = (r.stdout.split(), None)
    return _EXP[k]


def _hex(x):
    try:
        return int(x, 16)
    except (TypeError, ValueError):
        return None


def check(pc, exp):
    """-> (right, wrong, void, flagged, notes)"""
    right = wrong = void = flagged = 0
    notes = []
    seen = set()
    for l in open(pc):
        if not l.startswith("BENCHRES"):
            continue
        d = dict(re.findall(r"(\w+)=(\S+)", l))
        b = int(d.get("batch", -1))
        if b in seen or b < 0:
            continue
        seen.add(b)
        if b >= len(exp):
            notes.append("batch %d: no expected line" % b)
            flagged += 1
            continue
        e = exp[b].lower()
        if d.get("completed") != d.get("n") or (int(d.get("mism_st", "0")) & 1):
            flagged += 1
            notes.append("batch %d: completed %s of %s, mism_st %s" % (b, d.get("completed"), d.get("n"), d.get("mism_st")))
            continue
        if e == "void":
            void += 1
        elif _hex(d.get("odata")) is not None and _hex(d.get("odata")) == _hex(e):
            right += 1
        else:
            wrong += 1
            notes.append("batch %d: odata %s, C %s" % (b, d.get("odata"), e))
    if len(seen) != len(exp):
        notes.append("%d of %d calls ran" % (len(seen), len(exp)))
        flagged += 1
    return right, wrong, void, flagged, notes


def main():
    bad = 0
    tot = {"right": 0, "wrong": 0, "void": 0, "flagged": 0, "routes": 0, "skipped": 0}
    for part in sys.argv[1:]:
        for res in sorted(glob.glob(os.path.join(part, "*", "result.txt"))):
            line = open(res).read().split("\n")[0].split()
            if len(line) < 2 or "status=PASS" not in " ".join(line):
                continue
            k, s = line[0], line[1]
            exp, why = expected(k)
            for pc in sorted(glob.glob(os.path.join(os.path.dirname(res), "pc_*.txt"))):
                corner = os.path.basename(pc)[3:-4]
                if exp is None:
                    print("%-20s s%s %-8s SKIPPED (%s)" % (k, s, corner, why))
                    tot["skipped"] += 1
                    continue
                r, w, v, f, notes = check(pc, exp)
                tot["routes"] += 1
                for key, val in (("right", r), ("wrong", w), ("void", v), ("flagged", f)):
                    tot[key] += val
                verdict = "WRONG" if (w or f) else ("UNCHECKED (void)" if r == 0 else "right")
                if w or f:
                    bad += 1
                print("%-20s s%s %-8s %-16s out0 right %d, wrong %d, void %d, flagged %d %s" % (
                    k, s, corner, verdict, r, w, v, f, "; ".join(notes[:3])))
    print("corner_answers: %d (route, corner) runs: %d calls right, %d wrong, %d void (unchecked), %d flagged; %d skipped"
          % (tot["routes"], tot["right"], tot["wrong"], tot["void"], tot["flagged"], tot["skipped"]))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
