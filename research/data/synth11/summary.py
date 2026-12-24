#!/usr/bin/env python3
"""summary.py ARMS_DIR -- one table per route of the probe: LUTs, mapped depth of the datapath regions, SLOW_MAX data peaks"""
import json, re, os, subprocess, sys
D = sys.argv[1]
REG = ['uxori7', 'uxori11', 'ushli0', 'ucmpi1', 'ucmpi2', 'ucmpi0', 'uandi0', 'uaddi4', 'umux11', 'ucmpi3']
def peaks(f):
    d = {}; a = False
    if not os.path.exists(f): return d
    for l in open(f):
        if l.startswith('A. '): a = True; continue
        if l.startswith('B. '): a = False
        m = a and re.match(r'^\s+bridge_i\.udut\.(\S+)\s+(\d+) links\s+(\d+) ps\s+req\s+(\d+)\s+peak\s+(\d+)', l)
        if m: d[m.group(1)] = int(m.group(5))
    return d
rows = []
for r in sorted(os.listdir(D)):
    A = os.path.join(D, r)
    if not os.path.exists(A + '/varshift_bench_gen_routed.json'): continue
    rj = json.load(open(A + '/varshift_bench_gen_routed.json'))
    m = [mm for mm in rj['modules'].values() if mm['cells']][0]
    k = [cn for cn, c in m['cells'].items() if c['type'] == 'SLICE_LUTX' and cn.startswith('bridge_i.udut.')]
    ch = [cn for cn in k if re.search(r'\.chain\.g\[\d+\]\.u$', cn)]
    tot = sum(1 for c in m['cells'].values() if c['type'] == 'SLICE_LUTX')
    sites = sum(1 for l in open(A + '/varshift_bench_gen.fasm') if 'LUT.INIT' in l)
    sf = A + '/slow_fix/tighten_slowmax.log'
    p = peaks(sf if os.path.exists(sf) else A + '/slow/tighten_slowmax.log')
    rd = subprocess.run(['python3', os.path.join(os.path.dirname(__file__), 'region_depth.py'), A + '/varshift_bench_gen.json'],
                        capture_output=True, text=True).stdout
    dep = {mm.group(1): (int(mm.group(2)), int(mm.group(3)), mm.group(4), mm.group(5))
           for mm in re.finditer(r'bdc_fused_(\w+)\s+luts=\s*\d+ data_luts=\s*(\d+) depth_lut=\s*(\d+) muxf=(\d+) carry4=(\d+)', rd)}
    dl = sum(v[0] for v in dep.values())
    md5 = subprocess.run(['md5sum', A + '/varshift_bench_gen.sdf'], capture_output=True, text=True).stdout[:8]
    print(f"{r:9s} sdf {md5} routed LUTs {tot:5d} kernel {len(k)} (lines {len(ch)}, rest {len(k)-len(ch)}) fasm LUT sites {sites} "
          f"fused data LUTs {dl} | uxori7 {dep['uxori7'][1]}L+{dep['uxori7'][2]}F uxori11 {dep['uxori11'][1]}L+{dep['uxori11'][2]}F "
          f"| SLOW_MAX peaks ({'fixed' if os.path.exists(sf) else 'UNFIXED tools'}): " + ' '.join(f"{g} {p.get(g,'-')}" for g in REG))
