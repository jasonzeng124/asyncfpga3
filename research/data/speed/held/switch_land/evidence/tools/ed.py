#!/usr/bin/env python3
"""ed.py FILE < pairs.py -- replace exact strings (each must occur once) and write FILE through a new inode (os.replace)."""
import sys, os, stat
p = sys.argv[1]; s = open(p).read()
ns = {}; exec(sys.stdin.read(), ns)
for a, b in ns['REP']:
    if s.count(a) != 1:
        raise SystemExit('not exactly once (%d): %r' % (s.count(a), a[:80]))
    s = s.replace(a, b)
m = stat.S_IMODE(os.stat(p).st_mode)
open(p + '.new', 'w').write(s); os.chmod(p + '.new', m); os.replace(p + '.new', p)
print('ok', p)
