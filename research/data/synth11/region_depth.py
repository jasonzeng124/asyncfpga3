#!/usr/bin/env python3
"""region_depth.py SYNTH_JSON -- per keep_hierarchy datapath region (yosys modules named bdc_fused_*), the mapped
depth BEFORE routing: the longest path from any *_data input bit to any z_data output bit, counting LUT1-6 cells
(LUT levels); MUXF7/F8 and CARRY4 cells on that path are reported beside it (ABC counts a LUT7/LUT8 as one level).
Also the region's LUT count.  Paths through flip-flops / latches (keep'd LUT6_2 latch cells are LUTs, but no data
path enters them from *_data inside a fused region) are cut at FD* cells."""
import json, sys, re
from functools import lru_cache
d = json.load(open(sys.argv[1]))
mods = d['modules']
def is_lut(t): return re.fullmatch(r'LUT[1-6](_2)?', t) is not None
rows = []
for mn, m in sorted(mods.items()):
    if not mn.startswith('bdc_fused_') and not mn.startswith('$paramod') : continue
    if 'bdc_fused_' not in mn: continue
    ports = m['ports']
    src = set(); dst = set()
    for pn, p in ports.items():
        if p['direction'] == 'input' and pn.endswith('_data'):
            src.update(b for b in p['bits'] if isinstance(b, int))
        if p['direction'] == 'output' and pn == 'z_data':
            dst.update(b for b in p['bits'] if isinstance(b, int))
    drv = {}   # bit -> cell name
    cells = m['cells']
    nlut = 0
    for cn, c in cells.items():
        t = c['type']
        if is_lut(t): nlut += 1
        pd = c.get('port_directions', {})
        for pn, bits in c['connections'].items():
            if pd.get(pn) == 'output':
                for b in bits:
                    if isinstance(b, int): drv[b] = cn
    sys.setrecursionlimit(100000)
    memo = {}
    def depth_bit(b):
        # (luts, muxf, carry4) of the longest (by luts) path from a src bit to bit b; None if b is not reached from src
        if b in src: return (0, 0, 0)
        if b not in drv: return None
        return depth_cell(drv[b])
    def depth_cell(cn):
        if cn in memo: return memo[cn]
        memo[cn] = None   # cycle guard (C-elements); a loop is never on a data path
        c = cells[cn]; t = c['type']
        if t.startswith('FD') or t.startswith('LD'):
            return None
        pd = c.get('port_directions', {})
        best = None
        for pn, bits in c['connections'].items():
            if pd.get(pn) != 'input': continue
            for b in bits:
                if not isinstance(b, int): continue
                r = depth_bit(b)
                if r is not None and (best is None or r > best): best = r
        if best is not None:
            l, f, k = best
            if is_lut(t): l += 1
            elif t.startswith('MUXF'): f += 1
            elif t == 'CARRY4': k += 1
            best = (l, f, k)
        memo[cn] = best
        return best
    worst = None
    for cn in cells: depth_cell(cn)
    ndata = sum(1 for cn, c in cells.items() if is_lut(c['type']) and memo.get(cn) is not None)
    for b in dst:
        r = depth_bit(b)
        if r is not None and (worst is None or r > worst): worst = r
    name = re.sub(r'^\$paramod.*?\\\\?', '', mn)
    rows.append((mn, nlut, worst, ndata))
tot = 0; totd = 0
for mn, nlut, w, ndata in rows:
    short = mn.split("\\")[1] if mn.startswith("$paramod") else mn

    print(f"{short:40s} luts={nlut:5d} data_luts={ndata:5d} depth_lut={w[0] if w else '-':>3} muxf={w[1] if w else '-'} carry4={w[2] if w else '-'}")
    tot += nlut; totd += ndata
print(f"TOTAL fused-region LUTs {tot} data LUTs {totd}")
