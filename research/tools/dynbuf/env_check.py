#!/usr/bin/env python3
"""env_check.py ROUTES [ROOT] -- before filing a held-out (pick*) routes file: every row's env must equal the env of the
same (kernel, front) seed-1 row in the p1 routes files of EVERY scope under ROOT (default research/data/dynbuf: any
routes_<W>.tsv in it or a subfolder whose W is not pick* / pb* / *pb, pass2.py's p1 stage), or that env plus
WRAP38_PORTB=1 when the row is a port-B pick (pass2.py's cols_p2_pb rule). Exit 0 = every row matched; 1 = a row whose
(kernel, front) has no seed-1 p1 row, has seed-1 rows with different envs, or whose env is neither.

Why (main, 2026-12-24): mkreq.py WAVE pick reads one OUTDIR's rtl_scan.tsv, so a pick from another scope (rolled/,
fibu8/) can lose its WRAP38_PORTB=1 (dynbuf_pick2a: 12 rows withdrawn and refiled as pick2b); pass2.py catches it only
after the routes ran. Test: test_env_check.sh."""
import glob
import os
import re
import sys

def rows(path):
    for l in open(path):
        if l.startswith("#") or not l.strip():
            continue
        f = l.rstrip("\n").split("\t")
        if len(f) < 7 or not f[0].isdigit():
            continue
        yield dict(n=f[0], kernel=f[1], seed=f[2], form=f[3], front=f[4], env=f[6])


def envset(env):
    return frozenset(e for e in env.split(",") if e and e != "-")


def p1_envs(root, skip=None):
    """(kernel, front) -> {frozenset(env): ["routes file:row", ...]} over the seed-1 rows of every p1 routes file"""
    p1 = {}
    for path in sorted(glob.glob(os.path.join(root, "**", "routes_*.tsv"), recursive=True)):
        w = re.match(r"routes_(.*)\.tsv$", os.path.basename(path)).group(1)
        if w.startswith("pick") or w.startswith("pb") or w.endswith("pb"):
            continue
        if skip and os.path.abspath(path) == os.path.abspath(skip):
            continue
        for r in rows(path):
            if r["seed"] == "1":
                p1.setdefault((r["kernel"], r["front"]), {}).setdefault(envset(r["env"]), []).append(
                    "%s:%s" % (os.path.relpath(path, root), r["n"]))
    return p1


def check(rs, p1):
    """-> (lines, number of rows not matched, number of rows)"""
    out, bad, n = [], 0, 0
    for r in rs:
        n += 1
        k = (r["kernel"], r["front"])
        have = envset(r["env"])
        if k not in p1:
            out.append("NO-P1  row %s %s %s: no seed-1 p1 row in any scope" % (r["n"], r["kernel"], r["front"]))
            bad += 1
            continue
        if len(p1[k]) > 1:
            out.append("AMBIG  row %s %s %s: seed-1 envs differ: %s" % (r["n"], r["kernel"], r["front"], "; ".join(
                "%s at %s" % (",".join(sorted(e)) or "-", " ".join(v)) for e, v in p1[k].items())))
            bad += 1
            continue
        (want, where), = p1[k].items()
        if have == want:
            out.append("ok     row %s %s %s s%s env %s = seed 1 at %s" % (r["n"], r["kernel"], r["front"], r["seed"], r["env"], " ".join(where)))
        elif have == want | {"WRAP38_PORTB=1"} and "WRAP38_PORTB=1" not in want:
            out.append("ok-pb  row %s %s %s s%s env %s = seed 1 (%s) + port B" % (r["n"], r["kernel"], r["front"], r["seed"], r["env"], " ".join(where)))
        else:
            out.append("WRONG  row %s %s %s s%s env %s; seed 1 at %s has %s" % (r["n"], r["kernel"], r["front"], r["seed"], r["env"],
                       " ".join(where), ",".join(sorted(want)) or "-"))
            bad += 1
    return out, bad, n


if __name__ == "__main__":
    routes = sys.argv[1]
    root = sys.argv[2] if len(sys.argv) > 2 else "research/data/dynbuf"
    out, bad, n = check(rows(routes), p1_envs(root, skip=routes))
    print("\n".join(out))
    print("env_check %s: %d rows, %d not matched" % (routes, n, bad))
    sys.exit(1 if bad or n == 0 else 0)
