#!/usr/bin/env python3
"""check_specs.py REPO SPECDIR: every spec of the item against the flow's table (headline38/ours_u8m.tsv, v32 specs):
source spec = the table's spec, MLIR = the form's, keys present, FASM filled, BIT file present and BITCFG ok, header path
free of user names; prints one line per failure and a summary; exit 1 on any failure."""
import csv, os, re, glob, sys, subprocess, hashlib
R, SD = sys.argv[1], sys.argv[2]
sys.path.insert(0, R + '/research/tools/suite'); import bitcfg
form = {}
for r in csv.DictReader(open(R + '/research/data/headline38/ours_u8m.tsv'), delimiter='\t'):
    form[(r['kernel'], r['seed'])] = (r['form'], r['spec'])
ship = {}
for l in open(SD + '/SHIPPED.tsv'):
    if l.startswith('#'): continue
    c = l.rstrip('\n').split('\t'); ship[c[0]] = c
bad = 0; cnt = {}
V32 = ('if_convert', 'loop_path', 'nested_loop', 'single_loop')
for sp in sorted(glob.glob(SD + '/*.spec')):
    kv = {}
    for l in open(sp):
        if '=' in l and not l.startswith('#'):
            k, v = l.rstrip('\n').split('=', 1); kv.setdefault(k, v)
    name = os.path.basename(sp)[:-5]; K, S = re.match(r'(.+)_s(\d+)$', name).groups()
    row = ship.get(name)
    if not row: print('NOT IN SHIPPED.tsv', name); bad += 1; continue
    m = kv.get('MLIR')
    if K in V32:
        f = 'x2'; want = 'research/data/v32/specs/x2/%s_s%s.spec' % (K, S)
    else:
        f, want = form.get((K, S), ('?', '?')); f = {'u8': 'x8'}.get(f, f)
    if row[9] != want: print('SOURCE', name, row[9], 'table', want); bad += 1
    ok = {'x2': m == '-', 'x4': (m or '').startswith('cloud/fixtures/frontend_u4/%s/' % K),
          'p8': (m or '').startswith('cloud/fixtures/frontend_p8/%s/' % K),
          'x8': m == 'research/data/unroll8/fixtures/%s.mlir' % K}.get(f, False)
    if not ok: print('FORM', name, f, m); bad += 1
    if m not in ('-', None) and not os.path.isfile(os.path.join(R, m)): print('NO MLIR FILE', name, m); bad += 1
    for key in ('K', 'SEED', 'SIZES', 'SDF', 'FASM', 'BIT', 'BITCFG', 'NEXTPNR', 'ENV'):
        if not kv.get(key): print('KEY', name, key); bad += 1
    if kv.get('FASM') == '00000000': print('FASM placeholder', name); bad += 1
    if kv.get('BIT') != 'research/data/boardtool/bits/item79/%s.bit.xz' % name: print('BIT path', name, kv.get('BIT')); bad += 1
    bx = os.path.join(R, kv.get('BIT', ''))
    try:
        fl, pl = bitcfg.parse(bitcfg.load(bx))
        if hashlib.md5(pl).hexdigest() != kv['BITCFG']: print('BITCFG', name); bad += 1
        if hashlib.md5(open(bx, 'rb').read()).hexdigest() != row[4]: print('XZ md5 vs SHIPPED.tsv', name); bad += 1
        if not fl.get('a', '').startswith('/tmp/task/'): print('HEADER path', name, fl.get('a')); bad += 1
        if fl.get('b') != 'xc7z010clg400-1': print('PART', name, fl.get('b')); bad += 1
    except Exception as e:
        print('BITFILE', name, e); bad += 1
    if (K in V32) != (kv.get('NEXTPNR') == 'e5015ac1c00ecc25'): print('NEXTPNR', name, kv.get('NEXTPNR')); bad += 1
    if row[2] != kv.get('NEXTPNR'): print('NEXTPNR vs SHIPPED.tsv', name); bad += 1
    cnt[f] = cnt.get(f, 0) + 1
print('check_specs: %d specs, %d SHIPPED rows, forms %s, %d failures' % (len(glob.glob(SD + '/*.spec')), len(ship),
      ' '.join('%s %d' % kv for kv in sorted(cnt.items())), bad))
sys.exit(1 if bad else 0)
