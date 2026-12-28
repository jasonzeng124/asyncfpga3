#!/usr/bin/env python3
"""mdtable.py TABLE_TSV -- the REPORT's markdown tables from agg.py's per-kernel table (no hand transcription)"""
import csv, sys
rows = list(csv.DictReader(open(sys.argv[1]), delimiter='\t'))
na = lambda x: x in ('NA', '', None)
def f(x, d=2):
    return '-' if na(x) else ('%.*f' % (d, float(x)))
def ns(x):
    return '-' if na(x) else ('%.0f' % float(x) if float(x) >= 100 else '%.1f' % float(x))
def rng(x, d=2):
    if na(x): return ''
    a, b = x.split('-')
    return ' (%s-%s)' % (f(a, d), f(b, d))
def rngns(x):
    if na(x): return ''
    a, b = x.split('-')
    return ' (%s-%s)' % (ns(a), ns(b))
print('| kernel | ours form / Dyn pick | n o/d | F_ours ns | ours / F_ours | F_dyn ns | Dyn / F_dyn | F_ours / F_dyn | ours / Dyn '
      '(gapbreak) | cycles / period ratio (gapbreak) | ours / F_ours_cond | Dyn / F_dyn_cond |')
print('|---|---|---|---|---|---|---|---|---|---|---|---|')
for r in rows:
    print('| %s | %s / %s | %s/%s | %s%s | **%s**%s | %s%s | **%s**%s | %s | %s | %s / %s | %s | %s |' % (
        r['kernel'], r['ours_form'], r['dyn_pick'], r['n_ours'], r['n_dyn'],
        ns(r['F_ours_ns']), rngns(r['F_ours_range']), f(r['ours_over_Fours']), rng(r['ours_over_Fours_range']),
        ns(r['F_dyn_ns']), rngns(r['F_dyn_range']), f(r['dyn_over_Fdyn']), rng(r['dyn_over_Fdyn_range']),
        f(r['Fours_over_Fdyn']), f(r['gap_ours_over_dyn42']), f(r['gap_cycles_ratio']), f(r['gap_period_ratio']),
        f(r['ours_over_Fours_cond']), f(r['dyn_over_Fdyn_cond'])))
print()
print('| kernel | event-graph P | delay chain | data the chain covers | chain / its data | inter-wire | other | dominant loop F_iter | P / F_iter | P / F_iter_cond |')
print('|---|---|---|---|---|---|---|---|---|---|')
for r in rows:
    if na(r['evcyc_P_meas']):
        continue
    P = float(r['evcyc_P_meas'])
    pc = lambda k: '%s (%.0f %%)' % (r[k], 100 * float(r[k]) / P)
    print('| %s %s | %s | %s | %s | %.2f | %s | %s | %s | %s | %s |' % (
        r['kernel'], r['ours_form'], r['evcyc_P_meas'], pc('evcyc_chain'), r['evcyc_chain_data'],
        float(r['evcyc_chain']) / float(r['evcyc_chain_data']), pc('evcyc_inter'), pc('evcyc_other'),
        r['dom_F_iter_meas'], r['P_over_Fmeas'], r['P_over_Fcond_meas']))
