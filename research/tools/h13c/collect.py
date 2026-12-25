#!/usr/bin/env python3
"""collect.py RESULTS_DIR REQ_O[,REQ_O8...] REQ_D[,REQ_D8...] > routes_farm.tsv  (helper h13c, PROGRAM 13 c)

agg.py input rows from the farm results of the floor13c_o / floor13c_d drafts (run in a checkout, from its root):
  RESULTS_DIR/<request>/<task>/result.txt + floor.json (+ floor_meas.json, ours)  -- e.g. an export of claude/cluster's
  results/.  A task's row is research/data/h13c/routes_o.tsv / routes_d.tsv row n = the task number.
  ours: time = the table route's kwin_smax_ps (research/data/v34/table_v341b/v34_routes.tsv, matched on kernel, seed,
        sdf, fasm of the spec); cyc = the staged event-graph cycle (or -).
  dyn:  time = gapbreak pick_cycles x the route's sta_so_crpr_u (result.txt); sta_smax for check D.
A task that is not status=OK, or whose route does not match its row, is reported on stderr and left out.
Then:  python3 research/tools/h13c/agg.py - ROUTES GAPBREAK TABLE_OUT ROUTES_OUT --kt KERNEL_TABLE --loops-out LOOPS
with ROUTES = these rows + h13c's local rows (keep/routes_in.tsv, json paths under keep/out/)."""
import csv, os, re, sys

res, reqo, reqd = sys.argv[1], sys.argv[2].split(','), sys.argv[3].split(',')
D = 'research/data/h13c/'
rows_o = {l.split('\t')[0]: l.rstrip('\n').split('\t') for l in open(D + 'routes_o.tsv') if not l.startswith('#')}
rows_d = {l.split('\t')[0]: l.rstrip('\n').split('\t') for l in open(D + 'routes_d.tsv') if not l.startswith('#')}
vr = list(csv.DictReader(open('research/data/v34/table_v341b/v34_routes.tsv'), delimiter='\t'))
gb = {r['kernel']: r for r in csv.DictReader(open('research/data/gapbreak/gapbreak.tsv'), delimiter='\t')}
bad = []


def kv(txt, k):
    m = re.search(r'(?:^|\s)%s=(\S+)' % re.escape(k), txt)
    return m.group(1) if m else None


def tasks(req):
    d = os.path.join(res, req)
    return sorted((t for t in os.listdir(d) if t.isdigit()), key=int) if os.path.isdir(d) else []


for req in reqo:
    for t in tasks(req):
        p = os.path.join(res, req, t)
        txt = open(p + '/result.txt').read() if os.path.exists(p + '/result.txt') else ''
        row = rows_o.get(t)
        if kv(txt, 'status') != 'OK' or not row or not os.path.exists(p + '/floor.json'):
            bad.append('%s/%s: %s' % (req, t, txt.strip()[:100] or 'no result'))
            continue
        _, k, s, form, spec, cyc, fq, npnr = row
        sd, fa = kv(txt, 'sdf'), kv(txt, 'fasm')
        if kv(txt, 'kernel') != k or kv(txt, 'seed') != s:
            bad.append('%s/%s: result is %s s%s, row is %s s%s' % (req, t, kv(txt, 'kernel'), kv(txt, 'seed'), k, s))
            continue
        hit = [r for r in vr if r['kernel'] == k and r['seed'] == s and r['sdf'] == sd and r['fasm'] == fa]
        if len(hit) != 1:
            bad.append('%s/%s: %d table routes for %s s%s sdf %s fasm %s' % (req, t, len(hit), k, s, sd, fa))
            continue
        print('\t'.join(['ours', k, s, os.path.abspath(p + '/floor.json'), '%.1f' % (int(hit[0]['kwin_smax_ps']) / 1000.0),
                         kv(txt, 'nextpnr'), 'sdf:%s/fasm:%s/%s/%s' % (sd, fa, req, t), cyc, '-']))
for req in reqd:
    for t in tasks(req):
        p = os.path.join(res, req, t)
        txt = open(p + '/result.txt').read() if os.path.exists(p + '/result.txt') else ''
        row = rows_d.get(t)
        if kv(txt, 'status') != 'OK' or not row or not os.path.exists(p + '/floor.json'):
            bad.append('%s/%s: %s' % (req, t, txt.strip()[:100] or 'no result'))
            continue
        _, k, s, rq, rt, fm, front = row
        if kv(txt, 'kernel') != k or kv(txt, 'seed') != s or kv(txt, 'fasm_md5') != fm:
            bad.append('%s/%s: result does not match row %s s%s fasm %s' % (req, t, k, s, fm))
            continue
        cyc_n = float(gb[k]['pick_cycles'])
        print('\t'.join(['dyn', k, s, os.path.abspath(p + '/floor.json'),
                         '%.1f' % (cyc_n * float(kv(txt, 'sta_so_crpr_u')) / 1000.0), kv(txt, 'nextpnr'),
                         'fasm:' + fm, '-', kv(txt, 'sta_smax')]))
for b in bad:
    print('LEFT OUT', b, file=sys.stderr)
