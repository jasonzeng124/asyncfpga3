#!/usr/bin/env python3
"""rcscan.py -- which v34.1b table routes (kernel_table in_best, ours_seeds) have a full routed entry in $SHARED/rcache.
Prints: kernel form seed src task it sdf fasm nextpnr kwin_smax_ps rcache_file(or -)"""
import csv, os, sys
W = '/tmp/bot/tmp/wt_h13c/research/data/v34/table_v341b/'
RC = '/orcd/scratch/orcd/012/zjason/afpga/shared/rcache'
kt = list(csv.DictReader(open(W + 'kernel_table.tsv'), delimiter='\t'))
rt = list(csv.DictReader(open(W + 'v34_routes.tsv'), delimiter='\t'))
files = os.listdir(RC)
for k in kt:
    if k.get('in_best') != 'True':
        continue
    src = k['ours_src'].replace('v34:', '').split(','); seeds = k['ours_seeds'].split(',')
    for r in rt:
        if r['kernel'] == k['kernel'] and r['form'] == k['ours_form'] and r['src'] in src and r['seed'] in seeds:
            hit = [f for f in files if f.startswith('o_%s_s' % r['kernel']) and '_%s_%s_' % (r['sdf'], r['fasm']) in f
                   and f.endswith('.rc')]
            print('\t'.join([r['kernel'], r['form'], r['seed'], r['src'], r['task'], r['it'], r['sdf'], r['fasm'],
                             r['nextpnr'], r['kwin_smax_ps'], hit[0] if hit else '-']))
