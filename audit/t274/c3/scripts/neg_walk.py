#!/usr/bin/env python3
"""neg_walk.py -- auditor helper c3 (T274), constructed NEG on HEAD's own reader and walker (tighten.parse_sdf, walk):
launch FF-free source l (a LUT) -> two cones into one CARRY4: S0 via a fast LUT (l/O6 -> s/A1 -> s/O6 -> c/S0) and DI0 via
a slow cone (l/O6 -> g1 -> g2 -> g/O5 -> c/DI0), c/CO3 -> capture LUT k/A1. The longest l -> k/A1 must be the DI cone.
Run on the SDF without DI arcs (as nextpnr / xray_delay write it) and with the patch's DI arcs (CARRY4_O5 SLICEL
SLOW_MAX DI0->CO3 456 ps)."""
import sys, pathlib, tempfile
sys.path.insert(0, '/tmp/bot/t274/c3/rs/cells/verify')
import tighten as T
def sdf(with_di):
    L = ['(DELAYFILE (SDFVERSION "3.0") (DESIGN "t") (PROGRAM "nextpnr") (DIVIDER /) (TIMESCALE 1ps)',
         ' (CELL (CELLTYPE "top")', '  (INSTANCE )', '  (DELAY (ABSOLUTE',
         '  (INTERCONNECT l/O6 s/A1 (300:300:300) (300:300:300))',
         '  (INTERCONNECT s/O6 c/S0 (0:0:0) (0:0:0))',
         '  (INTERCONNECT l/O6 g1/A1 (900:900:900) (900:900:900))',
         '  (INTERCONNECT g1/O6 g2/A1 (900:900:900) (900:900:900))',
         '  (INTERCONNECT g2/O6 g/A3 (900:900:900) (900:900:900))',
         '  (INTERCONNECT g/O5 c/DI0 (0:0:0) (0:0:0))',
         '  (INTERCONNECT c/CO3 k/A1 (400:400:400) (400:400:400)))))']
    for n in ('l', 's', 'g1', 'g2', 'k'):
        L += [' (CELL (CELLTYPE "SLICE_LUTX")', '  (INSTANCE %s)' % n, '  (DELAY (ABSOLUTE', '   (IOPATH A1 O6 (124:124:124) (124:124:124)))))']
    L += [' (CELL (CELLTYPE "SLICE_LUTX")', '  (INSTANCE g)', '  (DELAY (ABSOLUTE', '   (IOPATH A3 O5 (150:150:150) (150:150:150)))))']
    io = ['(IOPATH S0 CO3 (508:508:508) (508:508:508))'] + (['(IOPATH DI0 CO3 (456:456:456) (456:456:456))'] if with_di else [])
    L += [' (CELL (CELLTYPE "CARRY4")', '  (INSTANCE c)', '  (DELAY (ABSOLUTE'] + ['   ' + x for x in io] + ['  )))']
    L.append(')')
    f = tempfile.NamedTemporaryFile('w', suffix='.sdf', delete=False); f.write('\n'.join(L) + '\n'); f.close()
    return pathlib.Path(f.name)
for w in (False, True):
    T.SDF_IN_PINS.clear(); T.SDF_OUT_PINS.clear()
    edges = T.parse_sdf(sdf(w))[0]
    best = T.walk(edges, 'l/O6', set(), True)
    print('DI arcs %-5s: longest l/O6 -> k/A1 = %s ps; arrival at c/DI0 = %s (a dead end: %s)' % (w, best.get('k/A1'), best.get('c/DI0'), not edges.get('c/DI0')))
