#!/usr/bin/env python3
"""gs_merge.py REF OUTDIR OUT1 OUT2 ... -- one route split over several gensuite_x2 tasks (gs_task.sh v2 GS_RUNSEL; e.g.
quadrec s1 u8, whose d5 vvp alone needs most of a farm task) merged into one route result, as gs_task.sh v2 decides it:
every task's rows.tsv run lines (each run in exactly one task), the edge replayed by edge_from.py over the union of the
tasks' generator verdicts (g/) and fresh-vvp verdicts (v/), and the status by v2's precedence (DIFFERS > FAILED >
TOOL-FAILED > REF-CUT-SHORT > NO-CHECK > SAME).  The TBATCH below ship must be one value across the tasks (a task with GS_TB names it
in task.txt; the task that ran ship prints tbatch= in result.txt).  Writes OUTDIR/{rows.tsv,edge.txt,result.txt} and
OUTDIR/{g,v}/R_mK/ (verdict.txt, benchres.txt copied)."""
import os, re, shutil, subprocess, sys
ref, od, parts = sys.argv[1], sys.argv[2], sys.argv[3:]
os.makedirs(od, exist_ok=True)
rows, seen, notes, tb, traces = [], {}, [], set(), []
tool_fail = 0
for p in parts:
    res = open(os.path.join(p, 'result.txt')).read() if os.path.exists(os.path.join(p, 'result.txt')) else ''
    m = re.search(r'\btbatch=(\d+)', res); m and tb.add(m.group(1))
    t = open(os.path.join(p, 'task.txt')).read() if os.path.exists(os.path.join(p, 'task.txt')) else ''
    m = re.search(r'GS_TB=(\d+)', t); m and tb.add(m.group(1))
    m = re.search(r'traces=(\S+)((?: \S+\[\S+\]:\S+)*)', res); m and traces.append(m.group(0))
    tool_fail += len(re.findall(r'TOOL-FAILED', res))
    if not res:
        notes.append('%s: no result.txt' % p)
    for l in open(os.path.join(p, 'rows.tsv')) if os.path.exists(os.path.join(p, 'rows.tsv')) else []:
        f = l.rstrip('\n').split('\t'); k = f[0] + '_m' + f[1]
        if k in seen:
            notes.append('%s judged in two tasks (%s, %s)' % (k, seen[k], p)); continue
        seen[k] = p; rows.append(l)
        for side in ('g', 'v'):
            s = os.path.join(p, side, k)
            if os.path.isdir(s):
                shutil.rmtree(os.path.join(od, side, k), ignore_errors=True)
                shutil.copytree(s, os.path.join(od, side, k))
open(os.path.join(od, 'rows.tsv'), 'w').write(''.join(rows))
want = sorted(set(re.findall(r'^run (\S+) ', open(ref).read(), re.M)))
miss = [k for k in want if k not in seen and not re.search(r'^verdict %s (STOPPED|MKRUNG-FAILED)' % re.escape(k), open(ref).read(), re.M)]
st = {}
for l in rows:
    s = l.split('\t')[2]; st[s] = st.get(s, 0) + 1
def edge(side):
    r = subprocess.run(['python3', os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'edge_from.py'), ref, os.path.join(od, side)],
                       capture_output=True, text=True)
    m = re.search(r'^gen (.*)$', r.stdout, re.M)
    return (m.group(1) if m else None), r.stdout
eg, _ = edge('g'); ev, evo = edge('v')
if eg is None or ev is None: es = 'error'
elif 'status=INCOMPLETE' in eg + ev: es = 'incomplete'
else: es = 'yes' if eg == ev else 'no'
stored = re.search(r'^edge_same=(\S+)', evo, re.M)
open(os.path.join(od, 'edge.txt'), 'w').write('gen %s\nvvp %s\nedge_same=%s\nstored_edge=%s\n' % (eg, ev, es, stored.group(1) if stored else 'NA'))
if len(tb) > 1: notes.append('TBATCH differs across the tasks: %s' % sorted(tb))
td = sum(1 for t in traces for x in re.findall(r':DIFFERENT', t))
if st.get('DIFFERS') or td or es == 'no': S = 'DIFFERS'
elif st.get('FAILED') or len(tb) > 1: S = 'FAILED'
elif st.get('TOOL-FAILED') or tool_fail or es == 'error': S = 'TOOL-FAILED'
elif st.get('REF-CUT-SHORT'): S = 'REF-CUT-SHORT'
elif miss or st.get('REFUSED') or st.get('NO-CHECK') or es != 'yes' or not st.get('SAME') or any('no result' in n for n in notes): S = 'NO-CHECK'
else: S = 'SAME'
line = 'status=%s merged=%d-tasks runs=%d/%d %s missing=%s edge_same=%s tbatch=%s traces=%s%s' % (
    S, len(parts), st.get('SAME', 0), len(rows), ' '.join('%s:%d' % kv for kv in sorted(st.items())), ','.join(miss) or 'none', es,
    ','.join(sorted(tb)) or 'none', ' | '.join(traces) or 'none', (' notes=' + '; '.join(notes)) if notes else '')
open(os.path.join(od, 'result.txt'), 'w').write(line + '\n')
print(line)
