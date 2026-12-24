#!/bin/bash
# scan_pjumps.sh -- every P comparison auto_size.sh makes, over ALL farm results (origin/claude/cluster results/*/**/log.txt):
# the search's acceptance ("search: NEW (ENV) P=a vs BASE P=b", kept only if a < b) and the trim step's rounds ("trim:
# it I round R: P=a (before the round: b)", reverted if a >= b). A ratio a/b far from 1 (> 2.5 search, > 2 trim) is a P
# read on another loop level (eventgraph.py's auto marker moved), not a slower or faster circuit. Read-only.
R=${1:-/tmp/bot/repo}
git -C $R grep "^search: .* P=[0-9]* vs .* P=[0-9]*" origin/claude/cluster -- 'results/*log.txt' | python3 -c "
import re,sys,collections
rows=[]
for l in sys.stdin:
    m=re.match(r'origin/claude/cluster:results/(\S+)/log.txt:search: (\S+) \((.*)\) P=(\d+) vs (\S+) P=(\d+)',l)
    if m: f,r1,env,p1,r0,p0=m.groups(); rows.append((int(p1)/int(p0),f,r1,int(p1),r0,int(p0),env))
h=collections.Counter('<0.5' if x<0.5 else '0.5-1.0' if x<1 else '1.0-1.5' if x<1.5 else '1.5-2.5' if x<2.5 else '>2.5' for x,*_ in rows)
print('search comparisons: %d; P_new/P_base histogram: %s' % (len(rows), ', '.join('%s %d' % kv for kv in sorted(h.items()))))
for x,f,r1,p1,r0,p0,env in sorted(rows,key=lambda r:-r[0]):
    if x>1.5: print('  %.1f\t%s\t%s P=%d vs %s P=%d\t%s%s' % (x,f,r1,p1,r0,p0,env[:70],'' if x>2.5 else '  [1.5-2.5: not classed]'))
"
git -C $R grep "^trim: it [0-9]* round [0-9]*: P=[0-9]* (before the round: [0-9]*)" origin/claude/cluster -- 'results/*log.txt' | python3 -c "
import re,sys,collections
n=0; hit=collections.OrderedDict()
for l in sys.stdin:
    m=re.search(r'cluster:results/(\S+)/log.txt:trim: it (\d+) round (\d+): P=(\d+) \(before the round: (\d+)\)',l)
    if not m: continue
    n+=1; a,b=int(m.group(4)),int(m.group(5))
    if a/b>2 or a/b<0.5: hit.setdefault(m.group(1),[]).append('it %s r%s %d<-%d (%s)' % (m.group(2),m.group(3),a,b,'kept' if a<b else 'reverted'))
print('trim rounds: %d; with P_new/P_before > 2 or < 0.5: %d rounds in %d tasks' % (n, sum(len(v) for v in hit.values()), len(hit)))
for k,v in hit.items(): print('  %s\t%s' % (k, '; '.join(sorted(set(v)))))
"
