#!/usr/bin/env python3
"""bscheck.py ARM_DIR -- in the bits-decoded SDF (gls/max/fid/fasm.sdf), per destination cell class (nextpnr cell name
with or without a backslash), LUT input pins A1-A6 fed by a LUT/FF output in ANOTHER slice with a 0:0:0 delay (a real
route is never 0), and decoded LUT BELs with no IOPATH at all."""
import json, re, sys
A = sys.argv[1]
d = json.load(open(A + '/varshift_bench_gen_routed.json'))
byb = {}
for m in d['modules'].values():
    for cn, c in m['cells'].items():
        b = c.get('attributes', {}).get('NEXTPNR_BEL')
        if b: byb[b] = cn
sdf = open(A + '/' + (sys.argv[2] if len(sys.argv) > 2 else 'gls') + '/max/fid/fasm.sdf').read()
inst = set(re.findall(r'\(INSTANCE (\S+)\)', sdf))
z = {True: 0, False: 0}; tot = {True: 0, False: 0}
for m in re.finditer(r'\(INTERCONNECT (\S+)/(\w+) (SLICE_X\d+Y\d+)/([A-D]6LUT)/(A[1-6]) \((\d+):(\d+):(\d+)\)', sdf):
    src, dst = m.group(1), m.group(3) + '/' + m.group(4)
    if not src.startswith('SLICE_'): continue
    if src.split('/')[0] == m.group(3): continue
    bs = '\\' in byb.get(dst, '')
    tot[bs] += 1
    if m.group(8) == '0': z[bs] += 1
luts = [b for b, cn in byb.items() if re.search(r'/[A-D]6LUT$', b) and cn]
noio = {True: 0, False: 0}; nl = {True: 0, False: 0}
for b in luts:
    bs = '\\' in byb[b]; nl[bs] += 1
    if b not in inst: noio[bs] += 1
for bs in (False, True):
    print('%-18s inter-slice LUT input arcs %6d, of them 0 ps %5d | 6LUT BELs %5d, with no CELL entry %5d' % (
        'backslash name' if bs else 'plain name', tot[bs], z[bs], nl[bs], noio[bs]))
