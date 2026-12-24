#!/usr/bin/env python3
# resolve.py FILE C1 C2 ...: resolve the outer (7-character) diff3 conflict hunks of FILE in order; Ci is o (ours), t (theirs),
# ot / to (both, in that order) or k (keep the hunk with its markers).  Nested 9-character markers inside the base part are dropped
# with the base part.  With no choices, list the hunks.
import re, sys
f = sys.argv[1]; ch = sys.argv[2:]
L = open(f).read().split('\n')
out = []; i = 0; h = 0
st = lambda s, m: s == m or s.startswith(m + ' ')
while i < len(L):
    if st(L[i], '<<<<<<<'):
        j = i + 1; ours = []; base = []; theirs = []; part = ours
        while not st(L[j], '>>>>>>>'):
            if st(L[j], '|||||||'): part = base
            elif L[j] == '=======': part = theirs
            else: part.append(L[j])
            j += 1
        c = ch[h] if h < len(ch) else 'k'
        if not ch: print(f'--- hunk {h}: ours {len(ours)} lines, theirs {len(theirs)} lines, line {i+1}')
        if c == 'o': out += ours
        elif c == 't': out += theirs
        elif c == 'ot': out += ours + theirs
        elif c == 'to': out += theirs + ours
        else: out += L[i:j+1]
        h += 1; i = j + 1
    else:
        out.append(L[i]); i += 1
if ch: open(f, 'w').write('\n'.join(out)); print(f'{f}: {h} hunks resolved as {ch}')
