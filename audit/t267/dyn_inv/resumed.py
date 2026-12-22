#!/usr/bin/env python3
"""resumed.py -- one line per multi-start, resumed, refiled or patched Dynamatic source (step 3 of T267's brief).
usage: python3 -I resumed.py sources.json replay.json matches.json killsim.txt OUT.tsv
"""
import json, sys, re, collections

S = {s['src']: s for s in json.load(open(sys.argv[1]))}
R = {r['src']: r for r in json.load(open(sys.argv[2]))}
M = json.load(open(sys.argv[3]))
K = {}
for l in open(sys.argv[4]):
    f = l.split(None, 1)
    K.setdefault(f[0], []).append(f[1].strip())
used = collections.defaultdict(set)
for m in M:
    for x in m['sources']:
        used[x].add(m['table'].split('/')[-1].replace('.tsv', ''))

# farm requests whose wrapper exports DYN38_RESUME=1 (grep of research/cluster/requests/REQ.sh at the request's commit)
RESUME_REQ = ('dynedge38_u8bf', 'dynedge38_u8bfm', 'dynedge38_u8r', 'dynedge38_u8rr', 'dynedge38_u8rs', 'dynedge38_u8rt',
              'dynedge38_u8ru', 'dynedge38_u8v', 'dynedge38_u4bc', 'val_dyn_s1m', 'val_dyn_s1r', 'val_dyn_s2n', 'val_dyn_s3n',
              'val_dyn_s4n', 'val_dyn_pr')
cols = ['src', 'kernel', 'seed', 'status', 'starts', 'start_times', 'resume_ev', 'DYN38_RESUME', 'patch', 'J_rec', 'J_used',
        'J_ok', 'route_same', 'exact', 'nrows', 'nmiss', 'edge_rec', 'ff_rec', 'edge_pass', 'edge_listed', 'edge_worst', 'cycles',
        'lat_rec_ns', 'lat_listed_ns', 'old_resume_sim', 'in_tables']
out = []
for src, s in sorted(S.items()):
    r = R.get(src)
    e = s.get('edge') or {}
    ev = []
    rt = s['resume_txt'] + ' ' + s['result_line']
    m = re.search(r'resume=(yes\(\d+\)|route-differs|missed|never-checked)', rt)
    if m:
        ev.append('resume=' + m.group(1))
    if s['kind'] == 'local' and re.search(r'^resume ', s['tasktxt'], re.M):
        ev.append('task.txt resume x%d' % len(re.findall(r'^resume ', s['tasktxt'], re.M)))
    if r and not r['ladder_match']:
        ev.append('ladder-line!=replay')
    starts = s['log']['starts'] if s['kind'] == 'farm' else []
    multi = len(starts) > 1
    pend = s['kind'] == 'farm' and s['req'] in ('dynedge38_u8r', 'dynedge38_u8rr', 'dynedge38_u8rs', 'dynedge38_u8rt',
                                                  'dynedge38_u8ru', 'dynedge38_u8v', 'dynedge38_u4bc', 'val_dyn_pr')
    noresult = (s.get('status') or '').startswith('NO-RESULT')
    if not (ev or multi or s['patch'] or pend or noresult):
        continue
    if s['kind'] == 'farm':
        dr = 'y (wrapper)' if s['req'] in RESUME_REQ else 'n'
        if s['req'] in RESUME_REQ and 'resume=yes' in rt:
            route = 'wrapper md5 gate (route fasm+sdf) passed'
        elif multi and s['req'] not in RESUME_REQ:
            route = 'n/a: sweep wiped at restart (DYN38_RESUME unset)'
        else:
            route = '-'
    else:
        if 'dyn_farm' in s['path']:
            dr = 'y (copy of the farm task: wrapper)'
        elif 'local_resume.txt' in s['files'] or 'resume=' in s['result_line']:
            dr = 'y (job_dyn.sh)'
        elif ev:
            dr = 'y (dyn_resume.sh, not committed)'
        else:
            dr = '?'
        if 'resume=yes' in rt:
            route = 'md5 gate (route fasm+sdf) passed (resume=yes, job_dyn.sh / wrapper code)'
        else:
            route = 'not in records (JOURNAL 12-16/17: fasm/sdf md5 equal)' if ev else '-'
    lr = r['ladder_rec'] if r else {}
    cyc = e.get('cycles')

    def lat(x):
        try:
            return '%.0f' % (int(x) * int(cyc) / 1000.0)
        except (TypeError, ValueError):
            return 'NA'
    out.append([src, e.get('kernel') or (re.search(r'kernel (\S+)', s['tasktxt']) or [None, '-'])[1],
                e.get('seed') or (re.search(r'seed (\d+)', s['tasktxt']) or [None, '-'])[1], s.get('status'),
                len(starts) if s['kind'] == 'farm' else 'local', ','.join(t[5:16] for t in starts) or '-',
                ';'.join(ev) or '-', dr, 'y' if s['patch'] else 'n', r['Jrec'] if r else '-', r['J'] if r else '-',
                ','.join(map(str, r['J_ok'])) if r else '-', route, r['exact'] if r else 'no-sweep', r['nrows'] if r else '-',
                len(r['missing']) if r else '-', e.get('edge_ps', '-'), e.get('first_fail_ps', '-'),
                r['edge_pass'] if r else '-', r['edge_listed'] if r else '-', r['edge_worst'] if r else '-', cyc or '-',
                lat(e.get('edge_ps')), lat(r['edge_listed']) if r else '-', ' | '.join(K.get(src, [])) or '-',
                ','.join(sorted(used.get(src, []))) or '-'])
with open(sys.argv[5], 'w') as f:
    f.write('\t'.join(cols) + '\n')
    for o in out:
        f.write('\t'.join('NA' if v is None else str(v) for v in o) + '\n')
print(len(out), 'sources')
