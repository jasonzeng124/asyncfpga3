#!/usr/bin/env python3
"""refcheck.py -- T268 audit, Q2: trace every gensuite reference (routes.tsv parts a, b, c, v) back to the record it was
packed from, and check (1) the packed .ref's result line, rows and per-run md5s against the source's own files, (2) the
source's runs for completeness (BENCHRES lines vs the call count in the verdict; a STOPPED.txt; the source log's own
"killed"/"stopped" notes), (3) the SDF md5: spec SDF= vs the source's rebuild record vs the gensuite task's rebuild.txt
(where landed), (4) per rung fasm: the source rows.tsv vs the gensuite task's g/R/mkrung.txt (where landed).
usage: refcheck.py RESEARCH_DIR CLUSTER_RESULTS_DIR OUT.tsv"""
import hashlib, os, re, sys

RS, CR, OUT = sys.argv[1], sys.argv[2], sys.argv[3]
md5 = lambda s: hashlib.md5(s.encode()).hexdigest()
rd = lambda p: open(p, errors='replace').read() if os.path.isfile(p) else None


def src_dir(s):
    s = s.split(' (')[0].strip()
    if s.startswith('origin/claude/cluster:results/'):
        return os.path.join(CR, s[len('origin/claude/cluster:results/'):])
    return os.path.join(RS, s)


def norm(b):
    if b is None or re.search(r'^RAMB18 lines: \d+$', b, re.M):
        return b
    L = b.splitlines()
    return ''.join(x + '\n' for x in L if re.match(r'(BENCHRES|MEMPORT|RUNT)', x)) + \
        'RAMB18 lines: %d\n' % sum(1 for x in L if x.startswith('RAMB18'))


rows_out = []
for l in open(os.path.join(RS, 'research/data/speed/gen/suite/routes.tsv')):
    if l.startswith('#') or not l.strip():
        continue
    f = l.rstrip('\n').split('\t')
    if f[1] not in ('a', 'b', 'c', 'v'):
        continue
    n, part, k, s, form, spec, refp, source = f[:8]
    S = src_dir(source)
    R = open(os.path.join(RS, refp)).read().splitlines()
    notes = []
    if not os.path.isdir(S):
        rows_out.append([part, n, k, s, form, 'SOURCE-MISSING', S, '', '', '', '', ''])
        continue
    # (1) result line, rows, per-run md5
    sres = [x for x in (rd(os.path.join(S, 'result.txt')) or '').splitlines() if 'status=' in x]
    rres = [x[7:] for x in R if x.startswith('result ')]
    res_ok = bool(sres) and rres and sres[-1] == rres[0]
    srows = [x for x in (rd(os.path.join(S, 'rows.tsv')) or '').splitlines() if x.strip()]
    rrows = [x[4:] for x in R if x.startswith('row\t')]
    rows_ok = srows == rrows
    nint = nbad = 0
    partial = []
    for x in R:
        m = re.match(r'run (\S+) verdict_md5 (\S+) benchres_md5 (\S+)', x)
        if not m or m.group(2) == 'NONE':
            continue
        run = m.group(1)
        v = rd(os.path.join(S, 'g', run, 'verdict.txt'))
        b = norm(rd(os.path.join(S, 'g', run, 'benchres.txt')))
        nint += 1
        if v is None or b is None or md5(v) != m.group(2) or md5(b) != m.group(3):
            nbad += 1
        mc = re.match(r'(PASS|FAIL) (\d+)/(\d+) cycles', v or '')
        if mc and b is not None and b.count('BENCHRES') < int(mc.group(3)):
            partial.append('%s:%d/%s' % (run, b.count('BENCHRES'), mc.group(3)))
    # rows-only: verdict lines vs rows.tsv, and the source's own stop / kill notes
    if os.path.isfile(os.path.join(S, 'STOPPED.txt')):
        partial.append('STOPPED.txt:' + (rd(os.path.join(S, 'STOPPED.txt')).split(' ')[1] if True else ''))
    log = rd(os.path.join(S, 'log.txt')) or ''
    for x in log.splitlines():
        if re.search(r'kill|KILL|stopped by|STOPPED by', x):
            partial.append('log:' + x[:80].replace('\t', ' '))
    # (3) sdf
    spec_sdf = (re.search(r'^SDF=(\S+)', rd(os.path.join(RS, spec)) or '', re.M) or [None, '?'])[1]
    src_sdf = re.findall(r'sdf ([0-9a-f]{8})', (rd(os.path.join(S, 'rebuild.txt')) or '') + log)
    src_sdf = src_sdf[-1] if src_sdf else '-'
    T = os.path.join(CR, 'gensuite_' + part, n)
    g_sdf = re.findall(r'sdf ([0-9a-f]{8})', rd(os.path.join(T, 'rebuild.txt')) or '')
    g_sdf = g_sdf[-1] if g_sdf else '-'
    # (4) fasm per rung
    sf = {}
    for x in srows:
        y = x.split('\t')
        if len(y) > 4:
            sf[y[0]] = y[4]
    fz = fb = 0
    if os.path.isdir(os.path.join(T, 'g')):
        for r in os.listdir(os.path.join(T, 'g')):
            mk = rd(os.path.join(T, 'g', r, 'mkrung.txt'))
            if mk and r in sf:
                g = re.findall(r'fasm ([0-9a-f]+)', mk)
                if g:
                    fz += 1
                    fb += g[-1] != sf[r]
    kind = 'rows-only' if all('verdict_md5 NONE' in x for x in R if x.startswith('run ')) else 'files'
    rows_out.append([part, n, k, s, form, kind, source.split(' (')[0], 'ok' if res_ok else 'RESULT-DIFFERS',
                     'ok' if rows_ok else 'ROWS-DIFFER', '%d/%d' % (nint - nbad, nint), ';'.join(partial) or '-',
                     'spec %s src %s gen %s %s' % (spec_sdf, src_sdf, g_sdf,
                                                  'ok' if src_sdf in (spec_sdf, '-') and g_sdf in (spec_sdf, '-') else 'SDF-MISMATCH'),
                     '%d/%d' % (fz - fb, fz)])
with open(OUT, 'w') as f:
    f.write('# part n kernel seed form ref_kind source result_line rows run_md5s_ok partial_or_stopped sdf fasm_rungs_ok\n')
    for r in rows_out:
        f.write('\t'.join(r) + '\n')
from collections import Counter
print('routes', len(rows_out), Counter((r[0], r[5]) for r in rows_out))
print('result line differs:', [(r[0], r[1]) for r in rows_out if r[7] != 'ok'])
print('rows differ:', [(r[0], r[1]) for r in rows_out if r[8] != 'ok'])
print('md5 bad:', [(r[0], r[1], r[9]) for r in rows_out if r[9].split('/')[0] != r[9].split('/')[1]])
print('partial/stopped:', [(r[0], r[1], r[2], r[3], r[10][:200]) for r in rows_out if r[10] != '-'])
print('sdf mismatch:', [(r[0], r[1], r[11]) for r in rows_out if 'MISMATCH' in r[11]])
print('sdf checked (src and gen both known):', sum(1 for r in rows_out if ' src - ' not in r[11] and not r[11].split(' gen ')[1].startswith('-')))
print('fasm rungs:', sum(int(r[12].split('/')[1]) for r in rows_out), 'ok', sum(int(r[12].split('/')[0]) for r in rows_out))
