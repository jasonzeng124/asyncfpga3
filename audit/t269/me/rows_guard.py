#!/usr/bin/env python3
# T269: recompute rule-E rows listed in corner_audit reports under several guards from their own req / sel / tc fields.
# usage: rows_guard.py FILE... ; prints per file: site, req, sel, tc, raw, and margins under each guard, ratio (sel-tc)/(req-tc)
import re, sys
G = [('raw', 1.0, 1.0), ('flow', 0.90, 1.10), ('skew', 0.772, 1.155), ('d10', 1.0, 1.10), ('d5', 0.95, 1.05)]
rx = re.compile(r'^\s*E\s+(-?\d+)\s+(\S+)\s+(\S+)\s+req\s+(\S+)\s+(\d+) ps.*?sel\s+(\S+)\s+(\d+) ps.*?tc\s+(-?\d+)\s+raw\s+([+-]?\d+)\s+guarded\s+([+-]?\d+)')
for f in sys.argv[1:]:
    hdr = [l for l in open(f) if 'guards:' in l][:1]
    print('==', f, hdr[0].strip() if hdr else '')
    seen = set()
    for l in open(f):
        m = rx.match(l)
        if not m: continue
        site = m.group(3); req, sel, tc = int(m.group(5)), int(m.group(7)), int(m.group(8))
        key = (site, req, sel)
        if key in seen: continue
        seen.add(key)
        raw_rep, g_rep = int(m.group(9)), int(m.group(10))
        out = []
        for n, lo, hi in G:
            out.append('%s %+d' % (n, round(lo * (req - tc) - hi * (sel - tc))))
        chk = 'ok' if abs((req - sel) - raw_rep) <= 1 and abs(round(0.772*(req-tc) - 1.155*(sel-tc)) - g_rep) <= 2 else 'MISMATCH rep raw %d guarded %d' % (raw_rep, g_rep)
        print('  %-32s req %6d sel %6d tc %5d ratio %.3f | %s | %s' % (site.replace('bridge_i.udut.', ''), req, sel, tc, (sel - tc) / (req - tc), ' '.join(out), chk))
