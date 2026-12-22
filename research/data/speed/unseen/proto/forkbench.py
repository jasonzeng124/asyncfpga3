#!/usr/bin/env python3
"""forkbench.py MB -- the cost of one ca_fast-style fork (gc.freeze, fork, child os._exit) from a Python process holding
~MB of small objects: (a) a child that does nothing, (b) a child that walks every object once (refcount writes: a
copy-on-write fault per page it touches). Child CPU from wait3's rusage, parent fork() time by clock."""
import os, sys, time, gc, resource
mb = int(sys.argv[1]) if len(sys.argv) > 1 else 800
data = [{'a': i, 'b': str(i), 'c': (i, i + 1)} for i in range(mb * 1024 * 1024 // 400)]
gc.freeze()
rss = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss // 1024
for mode in ('null', 'walk_all', 'walk_10pct'):
    res = []
    for rep in range(5):
        t = time.perf_counter(); c0 = time.process_time()
        pid = os.fork()
        if pid == 0:
            if mode == 'walk_all':
                n = 0
                for d in data:
                    n += d['a']
            elif mode == 'walk_10pct':
                n = 0
                for d in data[:len(data) // 10]:
                    n += d['a']
            os._exit(0)
        tf = time.perf_counter() - t; cf = time.process_time() - c0
        _, status, ru = os.wait3(0)
        res.append((cf, ru.ru_utime, ru.ru_stime, ru.ru_minflt))
    m = lambda i: sorted(r[i] for r in res)[len(res) // 2]
    print('%-10s heap %d MB rss: parent fork() cpu %.1f ms; child user %.1f ms sys %.1f ms minflt %d' % (
        mode, rss, 1e3 * m(0), 1e3 * m(1), 1e3 * m(2), m(3)))
