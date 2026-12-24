#!/usr/bin/env python3
"""census.py -- research/data/speed/gen/census.tsv: per route the bar covers (ours: v30 headline + u8m x8 specs;
Dynamatic: the form-matched pair of each), what gen_sim.py refuses at HEAD e4b2ad8af0 and after this change."""
import re, sys, os, collections
S = sys.argv[1]
emit = {}
for l in open(S + '/emit_census.txt'):
    t = l.split()
    form, spec = t[0], t[1]
    kv = dict(x.split('=', 1) for x in t[3:] if '=' in x)
    emit[(form, spec)] = kv
dsp = {}
for l in open(S + '/dsp_census.txt'):
    form, spec, rest = l.split(' ', 2)
    dsp[(form, spec)] = rest.strip()
ddsp = {}
for l in open(S + '/dyn_dsp_census.txt'):
    fr, k, rest = l.split(' ', 2)
    ddsp[(fr, k)] = rest.strip()
dinv = {}
for l in open(S + '/dyn_inv.txt'):
    fr, k, mems, muli, mv = l.split()
    dinv[(fr, k)] = (mems.split('=', 1)[1], int(muli.split('=')[1]))
FRONT = os.environ.get('DYN38', '/orcd/scratch/orcd/012/zjason/afpga/shared/dyn38')
U8B = {'horner', 'iterative_sqrt', 'lfsrfind', 'twoloops', 'xorshift'}


def dsp_summary(txt):
    """-> (n_dsp, set of refusal words, config summary)"""
    n, bad, cfg = 0, set(), collections.Counter()
    for part in txt.split('|'):
        part = part.strip()
        if not part or 'no DSP48E1' in part:
            continue
        m = re.match(r'(\d+) (gen-ok|gen-refuses) (ZMUX=\d+) (ACASC=\d+) regs=(\S*) bad=(\S+)', part)
        if not m:
            raise SystemExit('dsp line? %r' % part)
        c = int(m.group(1)); n += c
        cfg['%s/%s%s' % (m.group(3), m.group(4), '' if m.group(5) in ('', 'none') else '/' + m.group(5))] += c
        if m.group(2) == 'gen-refuses':
            bad.update(x.split('=')[0] for x in m.group(6).split(';'))
    return n, bad, ' '.join('%dx%s' % (v, k) for k, v in sorted(cfg.items()))


rows = []
for (form, spec), kv in emit.items():
    K = kv['K']; seed = re.search(r'_s(\d+)\.spec$', spec).group(1)
    why = []
    n2p = int(kv['bd_mem2p']); nram = 2 * (int(kv['bd_mem']) + int(kv['bd_mem_ff'])) + 2 * n2p   # cells -> RAMB18 slices (32-bit words)
    ev = ['ram cells bd_mem %s bd_mem_ff %s bd_mem2p %s' % (kv['bd_mem'], kv['bd_mem_ff'], kv['bd_mem2p'])]
    if n2p:
        why.append('RAMB18 PORTB=1 (bd_mem2p, BDC_MEM_2PORT: the store on port B)')
    if (form, spec) in dsp:
        n, bad, cfg = dsp_summary(dsp[(form, spec)])
        ev.append('DSP48E1 %d: %s' % (n, cfg or '-'))
        if 'BCASC' in bad:
            why.append('DSP48E1 BCASC=1 (B_INPUT=CASCADE)')
        if bad - {'BCASC'}:
            why.append('DSP48E1 %s' % ','.join(sorted(bad - {'BCASC'})))
    else:
        ev.append('DSP48E1 0 (no multiply in the emitted kernel)')
    v = 'REFUSED: ' + '; '.join(why) if why else 'OK'
    rows.append(('ours', form, K, seed, spec, v, v, '; '.join(ev)))
    # Dynamatic's form-matched pair
    if form == 'x2':
        fr = next(f for f in ('front_v22', 'front_v20', 'front') if os.path.isdir('%s/%s/%s' % (FRONT, f, K)))
    else:
        fr = {'x4': 'front_u4', 'p8': 'front_p8', 'x8': 'front_u8b' if K in U8B else 'front_u8'}[form]
    mems, nmul = dinv[(fr, K)]
    why_h, why_a, ev = [], [], ['mems %s' % mems]
    if mems != '-':
        why_h.append('dyn38_mem.v with memories (gen_sim.py pinned the EMPTY one)')
    if K == 'image_resize' and form == 'x2':
        w = 'RAMB18 PORTB=1 and host38.py WRAP38_PORTB host (sha not the pinned dynsil_ps7.v): dynedge38_v22pb'
        why_h.append(w); why_a.append(w)
    if nmul:
        n, bad, cfg = dsp_summary(ddsp[(fr, K)])
        ev.append('muli %d -> DSP48E1 %d: %s' % (nmul, n, cfg))
        if bad:
            w = 'DSP48E1 registered (mul_4_stage: %s)' % ','.join(sorted(bad))
            why_h.append(w); why_a.append(w)
    else:
        ev.append('muli 0')
    vh = 'REFUSED: ' + '; '.join(why_h) if why_h else 'OK'
    va = 'REFUSED: ' + '; '.join(why_a) if why_a else 'OK'
    rows.append(('dynamatic', form, K, seed, '%s/%s' % (fr, K), vh, va, '; '.join(ev)))
rows.sort(key=lambda r: (r[0] != 'ours', r[2], int(r[3]), r[1]))
with open(sys.argv[2], 'w') as f:
    f.write('side\tform\tkernel\tseed\tsource\tat_head_e4b2ad8af0\twith_gen_cover\tevidence\n')
    for r in rows:
        f.write('\t'.join(r) + '\n')
c = collections.Counter()
for r in rows:
    for col, v in (('HEAD', r[5]), ('after', r[6])):
        c[(r[0], col, 'OK' if v == 'OK' else 'REFUSED')] += 1
        if v != 'OK':
            for w in v[len('REFUSED: '):].split('; '):
                c[(r[0], col, '  ' + w.split(' (')[0])] += 1
for k in sorted(c):
    print(k[0], k[1], k[2], c[k])
