#!/usr/bin/env python3
"""est_combine.py EST_TXT EXP LAW > est_all.txt -- expected cycle counts for a vector file that is the estimator's
suite vectors FOLLOWED by vectors outside its input domain, in the estimator's line format so
research/tools/dynsil/judge.py reads it unchanged.

  EST_TXT  research/tools/suite/dynamatic_est.py's output on the FIRST part (its "call ... cycles N result R C R ok"
           lines; every one must say ok and "status: ok" must be present: the estimator checked its own results
           against the C);
  EXP      research/tools/dynsil/oracle.sh's expected results (the C) for the WHOLE vector file;
  LAW      A: for every call after the estimator's, expected cycles = the C's result + A (collatz: 2, the estimator's
           own fit on the suite vectors, "cycles = 2.00 + 1.000 x loop-header executions, worst residual 0.00", and the
           C's result is the iteration count) -- research/tools/dynsil/vecset.sh's DYNSIL_CYCLES_LAW, as the dynsil
           study judged col_wide.hex.
The estimator's lines are copied verbatim; each law line says so. Fails if the estimator's calls are not a prefix of
EXP (its C column must equal EXP's first entries)."""
import re
import sys


def main():
    estf, expf, law = sys.argv[1], sys.argv[2], int(sys.argv[3])
    txt = open(estf).read()
    if not re.search(r"^status: ok", txt, re.M):
        sys.exit("est_combine: %s has no 'status: ok'" % estf)
    lines = [m.group(0) for m in re.finditer(
        r"^\s*call\s+.*?\s+cycles\s+(\d+)\s+result\s+\S+\s+C\s+(\S+)\s+ok\s*$", txt, re.M)]
    cs = [int(re.search(r"\sC\s+(\S+)\s+ok", ln).group(1), 16) for ln in lines]
    exp = [int(x, 16) for x in open(expf).read().split()]
    if cs != exp[:len(cs)]:
        sys.exit("est_combine: the estimator's C results are not the first %d of %s" % (len(cs), expf))
    print("== expected cycles: %d calls from %s (verbatim), then %d by the law cycles = C result + %d" % (
        len(lines), estf, len(exp) - len(lines), law))
    for ln in lines:
        print(ln)
    for j in range(len(lines), len(exp)):
        print("  call %d (law: C result + %d, no estimator run)  cycles %d  result -  C %x  ok" % (
            j, law, exp[j] + law, exp[j]))


if __name__ == "__main__":
    main()
