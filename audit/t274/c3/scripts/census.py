#!/usr/bin/env python3
"""census.py ROUTE_DIR... -- auditor helper c3 (T274). Per route (rcache layout hw/*_routed.json, hw/<K>_bench_gen.sdf,
r/xray.sdf): (a) IOPATH count per (CELLTYPE, from-pin class) in nextpnr's SDF and in xray.sdf; (b) every CARRY4 DI pin:
constant / live, the CY0 site pip the ROUTING string uses (x5LUT_O5 or xX), the driver cell type+pin, kernel or harness."""
import json, re, sys, glob, os, collections

RE_CT = re.compile(r'\(CELLTYPE "([^"]*)"\)')
RE_IO = re.compile(r'\(IOPATH\s+(\S+)\s+(\S+)\s')
RE_INST = re.compile(r'\(INSTANCE\s+(\S*?)\)')

def pinclass(p):
    p = re.sub(r'\[\d+\]', '', p)
    return re.sub(r'\d+$', '', p)

def sdf_census(path):
    c = collections.Counter(); ct = None; insts = collections.defaultdict(set)
    for line in open(path):
        m = RE_CT.search(line)
        if m: ct = m.group(1); continue
        m = RE_INST.search(line)
        if m: inst = m.group(1); continue
        m = RE_IO.search(line)
        if m and ct:
            a, z = m.group(1), m.group(2)
            c[(ct, pinclass(a), pinclass(z))] += 1
            if ct == 'CARRY4': c[('CARRY4', a, '*')] += 1
    return c

def main():
    allc = {}
    di = collections.Counter(); dirows = []
    for R in sys.argv[1:]:
        name = os.path.basename(R.rstrip('/'))
        rj = [f for f in glob.glob(R + '/hw/*_routed.json')][0]
        sd = [f for f in glob.glob(R + '/hw/*.sdf')][0]
        xs = R + '/r/xray.sdf'
        cn = sdf_census(sd); cx = sdf_census(xs)
        allc[name] = (cn, cx)
        top = json.load(open(rj))['modules']['top']
        cells = top['cells']
        b2n = {}; drv = {}
        for n, v in top['netnames'].items():
            if v['bits'] and isinstance(v['bits'][0], int): b2n.setdefault(v['bits'][0], n)
        for cnm, c in cells.items():
            for p, d in c.get('port_directions', {}).items():
                if d == 'output':
                    for b in c['connections'].get(p, []):
                        if isinstance(b, int): drv[b] = (cnm, c['type'], p, c['attributes'].get('NEXTPNR_BEL', ''))
        for cnm, c in cells.items():
            if c['type'] != 'CARRY4': continue
            bel = c['attributes'].get('NEXTPNR_BEL', ''); site = bel.split('/')[0]
            ker = 'kernel' if cnm.startswith('bridge_i.udut.') else 'harness'
            conn = c['connections']
            for i in range(4):
                p = 'DI%d' % i; b = conn.get(p)
                if not b: di[(ker, 'unconnected')] += 1; continue
                b = b[0]
                if not isinstance(b, int): di[(ker, 'const-str-' + str(b))] += 1; continue
                n = b2n.get(b, '?')
                r = top['netnames'].get(n, {}).get('attributes', {}).get('ROUTING', '')
                m = re.search(r'SITEPIP/%s/%sCY0/(\w+)' % (re.escape(site), 'ABCD'[i]), r)
                cy0 = m.group(1) if m else 'nocy0pip'
                if n.startswith('$PACKER_'):
                    di[(ker, 'const', cy0)] += 1; continue
                d = drv.get(b, ('?', '?', '?', ''))
                dsite = d[3].split('/')[0]
                rel = 'same-site' if dsite == site else 'other-site'
                lt = d[3].split('/')[-1] if '/' in d[3] else ''
                di[(ker, 'live', cy0, d[1] + '.' + d[2], rel)] += 1
                # any routes of this net leaving the tile? count tile pips
                ntp = len([x for x in r.split(';') if '->' in x])
                dirows.append((name, ker, cnm, p, n, cy0, d[1], d[2], d[3], rel, ntp,
                               ','.join(z for z in ['CO%d' % j for j in range(i, 4)] + ['O%d' % j for j in range(i + 1, 4)] if conn.get(z))))
    # print
    print('## (a) IOPATH census: (CELLTYPE, from, to) -> nextpnr_sdf_count / xray_sdf_count, summed over %d routes' % len(allc))
    tot_n = collections.Counter(); tot_x = collections.Counter()
    for k, (cn, cx) in allc.items():
        tot_n.update(cn); tot_x.update(cx)
    for key in sorted(set(tot_n) | set(tot_x), key=lambda k: (k[0], k[1], k[2])):
        print('%-22s %-14s %-10s nextpnr %7d  xray %7d' % (key[0], key[1], key[2], tot_n[key], tot_x[key]))
    print('## (b) CARRY4 DI pins (all routes)')
    for k, v in sorted(di.items(), key=lambda kv: (-kv[1], kv[0])):
        print('%7d  %s' % (v, ' | '.join(k)))
    with open('/tmp/bot/t274/c3/work/di_live.tsv', 'w') as f:
        f.write('route\tker\tcarry\tpin\tnet\tcy0\tdrv_type\tdrv_pin\tdrv_bel\trel\tn_tile_pips\touts\n')
        for r in dirows: f.write('\t'.join(map(str, r)) + '\n')
    print('## per route: CARRY4 cells, live DI pins (kernel / harness), IOPATH DI lines nextpnr / xray')
    per = collections.defaultdict(lambda: [0, 0])
    for r in dirows: per[r[0]][0 if r[1] == 'kernel' else 1] += 1
    for k, (cn, cx) in sorted(allc.items()):
        ndi_n = sum(v for kk, v in cn.items() if kk[0] == 'CARRY4' and kk[2] != '*' and kk[1] == 'DI')
        ndi_x = sum(v for kk, v in cx.items() if kk[0] == 'CARRY4' and kk[2] != '*' and kk[1] == 'DI')
        nc4 = sum(v for kk, v in cn.items() if kk[0] == 'CARRY4' and kk[2] != '*')
        print('%-62s carry4_iopaths %5d  DI-iopaths nextpnr %d xray %d  live DI kernel %d harness %d' % (k, nc4, ndi_n, ndi_x, per[k][0], per[k][1]))

main()
