#!/usr/bin/env python3
"""runwrap.py OUTJSON CMD... -- run CMD, then write its wall and the reaped-children CPU (getrusage RUSAGE_CHILDREN)."""
import sys, subprocess, resource, time, json
t0 = time.time()
rc = subprocess.call(sys.argv[2:])
t1 = time.time()
ru = resource.getrusage(resource.RUSAGE_CHILDREN)
json.dump(dict(rc=rc, t0=t0, t1=t1, wall=t1 - t0, utime=ru.ru_utime, stime=ru.ru_stime, cpu=ru.ru_utime + ru.ru_stime,
               maxrss_kb=ru.ru_maxrss), open(sys.argv[1], 'w'))
sys.exit(rc)
