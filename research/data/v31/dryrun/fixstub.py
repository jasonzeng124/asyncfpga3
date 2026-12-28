#!/usr/bin/env python3
# fixstub.py FILE... -- v31prep dry-run stubs: print the vectors' md5 (compute V once)
import re
import sys

for p in sys.argv[1:]:
    s = open(p).read()
    lines = s.split("\n")
    out = []
    for l in lines:
        if l.startswith('  echo "  vectors') and 'eval "$CASE"' in l:
            label = l[len('  echo "  '):l.index(':')]
            out.append('  V=$(cd "$R" && eval "$CASE" 2>/dev/null; echo "$V")')
            out.append('  echo "  %s: $V $( [ -n "$V" ] && [ -f "$R/$V" ] && echo "(md5 $(md5sum < "$R/$V" | cut -c1-8))")"' % label)
        else:
            out.append(l)
    open(p, "w").write("\n".join(out))
    print(p, "ok")
