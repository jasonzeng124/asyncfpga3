#!/usr/bin/env python3
"""Own oracle for test_memory_10 / test_memory_18 (and test_memory_5 at N = 16, the negative control) (from the C in dynamatic/integration-test/memory/*), 32-bit wrap,
over the suite vec file; prints the expected arrays after R back-to-back runs of each call, in the farm's memexp format
(call=C mem=M data=w0,w1,..), so it can be diffed against results/<req>/<task>/memexp_rR.txt.
usage: oracle_tm.py KERNEL VEC.hex R"""
import sys
K, V, R = sys.argv[1], sys.argv[2], int(sys.argv[3])
M = 0xffffffff
def s32(x): x &= M; return x - (1 << 32) if x >> 31 else x
calls, cur, sect = [], None, None
for ln in open(V):
    ln = ln.strip()
    if ln.startswith('// call'): cur = {'ops': [], 'mem': {}}; calls.append(cur); sect = 'ops'; continue
    if ln.startswith('// ') and cur is not None and len(ln.split()) == 2: sect = ln.split()[1]; cur['mem'][sect] = []; continue
    if not ln or ln.startswith('//') or cur is None: continue
    words = [int(w, 16) for w in ln.split()]
    (cur['ops'] if sect == 'ops' else cur['mem'][sect]).extend(words)
for c, call in enumerate(calls):
    if K == 'test_memory_10':
        a = list(call['mem']['a']); n = s32(call['ops'][0])
        for _ in range(R):
            for i in range(0, n - 1):           # for (int i = 0; i < n - 1; i++) a[i] = a[i] + a[i + 1] + 5;
                a[i] = (a[i] + a[i + 1] + 5) & M
        mems = [a]
    elif K == 'test_memory_18':
        x = list(call['mem']['x']); y = list(call['mem']['y'])
        for _ in range(R):
            for i in range(1, 4):               # for (unsigned i = 1; i < N; ++i) x[i] = x[i] * y[i] + x[0];
                x[i] = (x[i] * y[i] + x[0]) & M
        mems = [x, y]
    elif K == 'test_memory_5':                    # research/data/memtree/n16/test_memory_5_N16.c
        a = list(call['mem']['a']); n = s32(call['ops'][0])
        for _ in range(R):
            for i in range(2, n):               # for (int i = 2; i < n; i++) a[i] = a[i - 1] + a[i - 2] + 5;
                a[i] = (a[i - 1] + a[i - 2] + 5) & M
        mems = [a]
    for m, arr in enumerate(mems):
        print(f"call={c} mem={m} data=" + ",".join(f"{w:08x}" for w in arr))
