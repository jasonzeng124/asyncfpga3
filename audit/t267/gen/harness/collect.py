#!/usr/bin/env python3
"""collect.py -- copy the small artifacts of every case (/tmp/bot/t267/gen/cases/NAME) into the deliverable tree
(audit/t267/gen/cases/NAME: netlist, runt_mon.v, result.json, run logs, and the traces when small) and write
audit/t267/gen/results.tsv."""
import os, sys, json, shutil, glob
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from exps import E

SCR = '/tmp/bot/t267/gen'
OUT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
TR_MAX = 40000

rows = []
for d in sorted(glob.glob(os.path.join(SCR, 'cases', '*'))):
    name = os.path.basename(d)
    o = os.path.join(OUT, 'cases', name)
    os.makedirs(o, exist_ok=True)
    for f in ('netlist_split.v', 'runt_mon.v', 'result.json', 'v.log', 'g.log', 'gf.log', 'nc_samp_inact.log',
              'nc_t0collapse.log', 'gen_code.log'):
        p = os.path.join(d, f)
        if os.path.exists(p) and os.path.getsize(p) < 200000:
            shutil.copy(p, o)
    for f in ('v.tr', 'g.tr', 'gf.tr', 'nc_samp_inact.tr', 'nc_samp_inact_f.tr'):
        p = os.path.join(d, f)
        if os.path.exists(p) and os.path.getsize(p) < TR_MAX:
            shutil.copy(p, o)
    rp = os.path.join(d, 'result.json')
    if not os.path.exists(rp):
        continue
    r = json.load(open(rp))
    doc = (E[name].__doc__ or '').strip().split('\n')[0] if name in E else ''
    if 'verdict' not in r:
        rows.append([name, r.get('gen') or r.get('vvp') or '?', '', '', '', '', doc])
        continue
    dv, fv = r['default'], r['faithful']
    rows.append([name, dv['verdict'], fv['verdict'], 'same' if r['log_same'] else 'DIFF',
                 'L1 %d L2 %d L3 %d/%d' % (dv['L1_nets_diff'], dv['L2_nets_diff'], dv['L3_steps_diff'], dv['L3_steps']),
                 'L1 %d L2 %d L3 %d/%d' % (fv['L1_nets_diff'], fv['L2_nets_diff'], fv['L3_steps_diff'], fv['L3_steps']), doc])
with open(os.path.join(OUT, 'results.tsv'), 'w') as f:
    f.write('case\tdefault_vs_vvp\tfaithful_vs_vvp\trun_log\tdefault_counts\tfaithful_counts\twhat\n')
    for r in rows:
        f.write('\t'.join(r) + '\n')
print(len(rows), 'cases')
