#!/usr/bin/env python3
"""refcheck.py BARDIR REPO: for every ours task with a file reference (table.tsv ref column, read at the part's farm
commit), list judged runs whose reference looks cut short: benchres_lines < calls + 1 (calls = n of the 'p/n' in the
stored verdict), or an empty stored verdict, or a 'complete' line other than yes.  Prints counts per part and status."""
import csv, re, subprocess, sys, os, collections
BAR, REPO = sys.argv[1], sys.argv[2]
COMMIT = {'gensuite_a': 'b31ce792f7', 'gensuite_b': '17e4f2fe68', 'gensuite_c': '116c4da501', 'gensuite_v': '920108c0fd',
          'gensuite_x2a': '2964d84243', 'gensuite_x2c': '80387e3b99', 'gensuite_x2r': 'e16fce0a4e'}
T = [r for r in csv.DictReader(open(os.path.join(BAR, 'table.tsv')), delimiter='\t') if r['side'] == 'ours' and r['ref'].endswith('.ref')]
cache = {}
out = collections.Counter(); ex = []
for r in T:
    k = (COMMIT[r['part']], r['ref'])
    if k not in cache:
        cache[k] = subprocess.run(['git', '-C', REPO, 'show', '%s:%s' % k], capture_output=True, text=True).stdout.splitlines()
    L = cache[k]
    ver = {m.group(1): m.group(2) for m in (re.match(r'verdict (\S+) ?(.*)', l) for l in L) if m}
    comp = {m.group(1): m.group(2) for m in (re.match(r'complete (\S+) (.*)', l) for l in L) if m}
    for l in L:
        m = re.match(r'run (\S+) verdict_md5 (\S+) .*benchres_lines (\d+)', l)
        if not m: continue
        run, vm, bl = m.group(1), m.group(2), int(m.group(3))
        v = ver.get(run, '')
        n = re.search(r'\b(\d+)/(\d+) cycles', v)
        flag = None
        if v == '': flag = 'empty-verdict'
        elif v.startswith('STOPPED') or v.startswith('MKRUNG'): flag = None
        elif comp.get(run, 'yes') != 'yes': flag = 'complete=' + comp[run][:40]
        elif n and bl < int(n.group(2)) + 1 and vm != 'NONE': flag = 'benchres_lines %d < calls %s + 1' % (bl, n.group(2))
        out[(r['part'], r['cls'], flag or 'ok')] += 1
        if flag: ex.append('%s/%s %s %s %s: %s [%s]' % (r['part'], r['task'], r['kernel'], r['seed'], run, flag, v[:60]))
for k, c in sorted(out.items()): print(*k, c)
print('\n'.join(ex))
