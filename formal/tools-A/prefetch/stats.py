#!/usr/bin/env python3
"""stats.py OUT... -- counts in run.sh output files: seeds by status, kernels and loops rewritten, rewritten loops with
N = dk (the unguarded prefetch would leave the row), with C0 > 0, E1 reloads reused, and fe_prefetch's refusals."""
import collections
import re
import sys

for f in sys.argv[1:]:
    st = collections.Counter()
    why = collections.Counter()
    kr = loops = ndk = c0 = reused = ifc = 0
    for line in open(f):
        head, _, tail = line.partition(" :: ")
        w = head.split()
        st[w[1]] += 1
        ifc += "[4f changed K]" in head
        ls = re.findall(r"l in \[(\d+), (\d+)\) (\w+), row (\d+); preload in [^;]+; (\d+) found-path", tail)
        if ls:
            kr += 1
        for C0, N, _, dk, r in ls:
            loops += 1
            ndk += int(N) == int(dk)
            c0 += int(C0) > 0
            reused += int(r) > 0
        for m in re.findall(r"loop [^ ]+: ([^;)]+)", tail.split("; not:")[-1] if "; not:" in tail else tail):
            why[re.sub(r"-?\d+", "#", m.strip())] += 1
    print("%s: %d seeds, %s; kernels rewritten %d, loops %d (N = dk %d, C0 > 0 %d, E1 reload reused %d)%s"
          % (f, sum(st.values()), ", ".join("%s %d" % kv for kv in sorted(st.items())), kr, loops, ndk, c0, reused,
             ("; step 4f changed %d kernels" % ifc) if ifc else ""))
    for k, n in why.most_common(8):
        print("    refused %5d  %s" % (n, k))
