#!/usr/bin/env python3
"""tally.py RESULTS_DIR OUTDIR -- the auditor's own table of the farm's generator-vs-vvp bar results.

Reads, for every part below, every task dir RESULTS_DIR/<part>/<task>/ (result.txt, task.txt, notes.txt, rows.tsv,
SKIPPED.txt) and RESULTS_DIR/<part>/status.txt (tasks that never wrote a dir).  Writes OUTDIR/table.tsv (one row per
(part, task)) and OUTDIR/summary.tsv (per part: counts per class).  Run: python3 -I tally.py <results> <outdir>.
Classes: SAME, DIFFERS, REFUSED (NO-CHECK whose reason / notes name a generator refusal), NO-CHECK (the rest),
REF-CUT-SHORT, FAILED, TOOL-FAILED, MISSING:<farm state> (no result.txt).  'holes' lists, for any row, fields that
say something was not compared (for a SAME row these would be hidden holes)."""
import os, re, sys

RES, OUT = sys.argv[1], sys.argv[2]
PARTS = [('gensuite_b', 'ours', 'context'), ('gensuite_v', 'ours', 'context'), ('gensuite_a', 'ours', 'bar'),
         ('gensuite_c', 'ours', 'bar'), ('gensuite_x2a', 'ours', 'bar'), ('gensuite_x2c', 'ours', 'bar'),
         ('gensuite_x2r', 'ours', 'bar'), ('gendyn_a1', 'dyn', 'bar'), ('gendyn_a2', 'dyn', 'bar'),
         ('gendyn_v', 'dyn', 'bar')]
REFUSAL = re.compile(r'generator refused|GENSIM-REFUSED|not covered|DPORT=1|MREG=1|refused at run time')

def kv(line):
    d = {}
    for m in re.finditer(r'(\w+)=("[^"]*"|\S+)', line):
        d.setdefault(m.group(1), m.group(2))
    return d

def rd(p):
    try:
        return open(p, errors='replace').read()
    except OSError:
        return ''

def status_tasks(part):
    st = {}
    for l in rd(os.path.join(RES, part, 'status.txt')).splitlines():
        f = l.split()
        if len(f) >= 2 and f[0].isdigit():
            st[int(f[0])] = f[1]
    m = re.search(r'^tasks\s+(\d+)-(\d+)', rd(os.path.join(RES, part, 'status.txt')), re.M)
    rng = range(int(m.group(1)), int(m.group(2)) + 1) if m else []
    return st, rng

def task_route(tt):
    # "<req> task N: [part X ]kernel sS form ..." -> kernel, seed, form, ref
    m = re.search(r'task \d+: (?:part \S+ )?(\S+) s(\d+) (\S+)(?: (research/\S+\.spec))?', tt)
    ref = re.search(r' ref (\S+)', tt)
    return (m.group(1), m.group(2), m.group(3), m.group(4) or '-') if m else ('-', '-', '-', '-'), (ref.group(1) if ref else '-')

def short_reason(txt):
    t = txt.replace('_', ' ')
    rs = []
    if 'DONE/HANG string merge' in t:
        runs = sorted(set(re.findall(r'run (\S+?): generator refused at run time', t)))
        rs.append('x-merge DONE/HANG run-time refusal (' + ','.join(runs) + ')')
    for cfg in ('DPORT=1', 'MREG=1'):
        if cfg in t:
            rs.append('DSP48E1 %s generate refusal' % cfg)
    if 'not in the reference' in t:
        rs.append('rung(s) %s: no trims in ref (only a STOPPED never-judged run uses it)' % ','.join(sorted(set(re.findall(r'rung (\S+) NO-CHECK: trims', t)))))
    if 'GS NOREF' in t or 'GS_NOREF' in txt:
        rs.append('GS_NOREF: fresh vvp not run for ' + ','.join(sorted(set(re.findall(r'run (\S+?): the fresh vvp reference is cut short', t)))))
    if 'REBUILD-FAILED' in t:
        rs.append('REBUILD-FAILED (route not rebuilt; nothing compared)')
    if 'not-replayable' in t or 'not replayable' in t:
        rs.append('reference search not replayable (jref-none)')
    if 'result-line-only' in t or 'result line only' in t:
        rs.append('reference is a result line only (no rows)')
    if 'DIFFERS' in t and 'verdict differs' in t:
        rs.append('verdict differs: ' + '; '.join(re.findall(r'run (\S+) DIFFERS: verdict differs \(gen: ([^;]*?) VERDICT', t) and
                                                ['%s gen %s' % x for x in re.findall(r'run (\S+) DIFFERS: verdict differs \(gen: ([^;]*?) VERDICT', t)]))
    if 'exp.txt' in t and 'kept no exp.txt' in t:
        rs.append('ref kept no exp.txt')
    return '; '.join(rs) if rs else t[:120]

rows = []
for part, side, role in PARTS:
    st, rng = status_tasks(part)
    pdir = os.path.join(RES, part)
    dirs = {int(x) for x in os.listdir(pdir) if x.isdigit()}
    for t in sorted(set(rng) | dirs):
        d = os.path.join(pdir, str(t))
        res = rd(os.path.join(d, 'result.txt')).splitlines()
        tt = rd(os.path.join(d, 'task.txt'))
        (k, s, f, spec), ref = task_route(tt) if tt else (('-', '-', '-', '-'), '-')
        r = dict(part=part, side=side, role=role, task=t, kernel=k, seed=s, form=f, spec=spec)
        if not res:
            sk = rd(os.path.join(d, 'SKIPPED.txt')).strip().replace('\n', ' ')[:80]
            r.update(status='-', cls='MISSING:' + st.get(t, 'not-started'),
                     reason=('dir without result.txt; ' + sk) if os.path.isdir(d) else 'no task dir')
            rows.append(r); continue
        line = res[0]; v = kv(line)
        body = v.get('gs_task', 'v1' if side == 'ours' else 'dg')
        if side == 'dyn':
            r['form'] = v.get('form', f); r['spec'] = 'dyn:%s:%s:%s:%s' % (v.get('part', '-'), v.get('kernel', k), v.get('seed', s), r['form'])
        if r['kernel'] == '-':
            r['kernel'], r['seed'] = v.get('kernel', '-'), v.get('seed', '-')
        notes = rd(os.path.join(d, 'notes.txt'))
        reason = v.get('reason', '')
        full = reason + ' ' + notes
        stt = v.get('status', '?')
        if stt == 'NO-CHECK':
            cls = 'REFUSED' if REFUSAL.search(full.replace('_', ' ')) else 'NO-CHECK'
        else:
            cls = stt
        # holes: anything that says not everything was compared
        holes = []
        for fld in ('unchecked', 'refused', 'failed', 'toolfail', 'refcut', 'skipped', 'rungs_nocheck', 'rungs_failed', 'verdict_only'):
            if fld in v and v[fld] not in ('0', '-'):
                holes.append('%s=%s' % (fld, v[fld]))
        if side == 'ours':
            if v.get('level', 'full') != 'full': holes.append('level=' + v.get('level', '-'))
            if v.get('edge_same', 'yes') != 'yes': holes.append('edge_same=' + v.get('edge_same', '-'))
            tr = re.match(r'(\d+)/(\d+)', v.get('traces', ''))
            if tr and tr.group(1) != tr.group(2): holes.append('traces=' + v['traces'])
            m = re.match(r'(\d+)/(\d+)', v.get('runs', ''))
            if m and m.group(1) != m.group(2): holes.append('runs=' + v['runs'])
        else:
            for fld, ok in (('rowset', 'same'), ('replay', 'full'), ('route', 'ok'), ('edge', 'same'), ('trace', 'identical'), ('flip', 'same'), ('flip', '-')):
                if fld in v and v[fld] != ok and not (fld == 'flip' and v[fld] in ('same', '-')): holes.append('%s=%s' % (fld, v[fld]))
            m = re.match(r'(\d+)/(\d+)', v.get('vvp', ''))
            if m and (m.group(1) != m.group(2) or m.group(2) == '0'): holes.append('vvp=' + v['vvp'])
            m = re.match(r'(\d+)/(\d+)', v.get('rows', ''))
            if m and m.group(1) != m.group(2): holes.append('rows=' + v['rows'])
        # rows.tsv status column (ours): what WAS compared
        rt = rd(os.path.join(d, 'rows.tsv'))
        rc = {}
        if side == 'ours':
            for l in rt.splitlines():
                c = l.split('\t')
                if len(c) > 2: rc[c[2]] = rc.get(c[2], 0) + 1
        r.update(status=stt, body=body, level=v.get('level', '-'), runs=v.get('runs', v.get('rows', '-')),
                 differ=v.get('differ', '-'), refused=v.get('refused', v.get('unchecked', '-')), failed=v.get('failed', '-'),
                 toolfail=v.get('toolfail', '-'), refcut=v.get('refcut', '-'), skipped=v.get('skipped', '-'),
                 rungs_nocheck=v.get('rungs_nocheck', '-'), edge=v.get('edge_same', v.get('edge', '-')),
                 vvp=v.get('vvp', v.get('vvp_ship', '-')), trace=v.get('traces', v.get('trace', '-')),
                 rowset=v.get('rowset', '-'), ref=v.get('ref', ref) if side == 'dyn' else ref, gen=v.get('gen', '-'),
                 gen_md5=v.get('gen_md5', '-'), cls=cls, holes=','.join(holes) or '-',
                 rowstat=','.join('%s:%d' % kc for kc in sorted(rc.items())) or '-',
                 reason=short_reason(full) if stt != 'SAME' else '-')
        rows.append(r)

COLS = ['part', 'role', 'side', 'task', 'kernel', 'seed', 'form', 'body', 'status', 'cls', 'level', 'runs', 'differ',
        'refused', 'failed', 'toolfail', 'refcut', 'skipped', 'rungs_nocheck', 'edge', 'vvp', 'trace', 'rowset',
        'rowstat', 'holes', 'gen', 'gen_md5', 'ref', 'spec', 'reason']
os.makedirs(OUT, exist_ok=True)
with open(os.path.join(OUT, 'table.tsv'), 'w') as fo:
    fo.write('\t'.join(COLS) + '\n')
    for r in rows:
        fo.write('\t'.join(str(r.get(c, '-')) for c in COLS) + '\n')
CL = ['SAME', 'DIFFERS', 'NO-CHECK', 'REFUSED', 'FAILED', 'TOOL-FAILED', 'REF-CUT-SHORT', 'MISSING']
with open(os.path.join(OUT, 'summary.tsv'), 'w') as fo:
    fo.write('part\trole\tside\ttasks\t' + '\t'.join(CL) + '\tSAME_with_holes\tgen\tgen_md5\n')
    for part, side, role in PARTS:
        pr = [r for r in rows if r['part'] == part]
        c = {k: sum(1 for r in pr if r['cls'].split(':')[0] == k) for k in CL}
        sh = sum(1 for r in pr if r['cls'] == 'SAME' and r.get('holes', '-') != '-')
        gens = ','.join(sorted({r.get('gen', '-') for r in pr if r.get('gen', '-') != '-'}))
        md5s = ','.join(sorted({r.get('gen_md5', '-') for r in pr if r.get('gen_md5', '-') != '-'}))
        fo.write('%s\t%s\t%s\t%d\t%s\t%d\t%s\t%s\n' % (part, role, side, len(pr), '\t'.join(str(c[k]) for k in CL), sh, gens, md5s))
print(open(os.path.join(OUT, 'summary.tsv')).read())
