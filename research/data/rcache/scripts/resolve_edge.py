#!/usr/bin/env python3
"""resolve_edge.py FILE -- the one expected conflict of the cache patch in research/tools/ouredge/edge_task.sh (git apply
--3way): keep the landed res() line as it is, insert `rcache=$RCS ` after `nextpnr=$NP `, add the RC/RCN/RCS line and the
addbin line above it. Refuses anything else."""
import sys
p = sys.argv[1]; s = open(p).read()
a = s.index('<<<<<<< ours\n'); m = s.index('=======\n', a); b = s.index('>>>>>>> theirs\n', m) + len('>>>>>>> theirs\n')
ours = s[a + len('<<<<<<< ours\n'):m]
head = 'res() { echo "status=$1 kernel=$K seed=$S ${2:-} nextpnr=$NP '
assert ours.startswith(head) and 'simagg.sh' in ours, 'res() is not the landed one: resolve by hand'
l1, rest = ours.split('\n', 1)
new = ('RC=$R/research/tools/rcache/rcache.py; RCN=""; RCS=none\nres() {\n'
       '  # the compiled simulators this task made go into the route\'s cache entry (when the route has one) before they are deleted\n'
       '  [ -n "$RCN" ] && [ -d "$O/gensim_cache" ] && python3 "$RC" addbin "$RCN" "$O/gensim_cache" >> "$O/rcache_bin.txt" 2>&1\n'
       '  echo "status=$1 kernel=$K seed=$S ${2:-} nextpnr=$NP rcache=$RCS ' + l1[len(head):] + '\n' + rest)
s = s[:a] + new + s[b:]
assert '<<<<<<< ' not in s and '>>>>>>> ' not in s
open(p, 'w').write(s)
