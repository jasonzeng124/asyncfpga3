#!/usr/bin/env python3
"""My recompute of research/data/static/table37.tsv's ours / Dynamatic meas columns from headline38/ours_u8m.tsv
(mean lat_ship over routes) and dyn_u8ms.tsv (mean cycles x sta_ps over routes); args: dir holding the three TSVs."""
import csv,sys,collections
d=sys.argv[1]; ours=collections.defaultdict(list); dyn=collections.defaultdict(list)
for r in csv.DictReader(open(d+'/ours_u8m.tsv'),delimiter='\t'):
    try: ours[r['kernel']].append(float(r['lat_ship']))
    except ValueError: pass
for r in csv.DictReader(open(d+'/dyn_u8ms.tsv'),delimiter='\t'):
    try: dyn[r['kernel']].append(float(r['cycles'])*float(r['sta_ps'])/1000)
    except ValueError: pass
mm=0
for r in csv.DictReader(open(d+'/table37.tsv'),delimiter='\t'):
    k=r['kernel']; o=sum(ours[k])/len(ours[k]); dm=sum(dyn[k])/len(dyn[k])
    if abs(o-float(r['ours_ship_ns']))>=1 or (r['retimed']=='0' and abs(dm-float(r['dyn_static_meas_ns']))>=1): mm+=1; print('MISMATCH',k)
print('mismatches',mm)
