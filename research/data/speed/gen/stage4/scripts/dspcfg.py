#!/usr/bin/env python3
"""dspcfg.py SYNTH.json -> one line per distinct DSP48E1 configuration (yosys's mapped cells, before pnr), as
cells/gls/gen.py's dsp_config would derive it (dsp_model.config on the constant control pins), and whether
research/data/speed/gen/ext.py's DSP_STRUCT_OK accepts it.  Control pins not constant -> 'nonconst'."""
import json, sys, collections
sys.path.insert(0, sys.argv[2])            # cells/gls
sys.path.insert(0, sys.argv[3])            # research/data/speed/gen
import dsp_model, ext
j = json.load(open(sys.argv[1]))
cnt = collections.Counter()
for mn, m in j['modules'].items():
    for cn, c in m.get('cells', {}).items():
        if c['type'] != 'DSP48E1':
            continue
        P, C = c.get('parameters', {}), c['connections']
        def iv(v):
            if isinstance(v, int): return v
            return int(v, 2) if isinstance(v, str) and v and set(v) <= set('01') else v
        inv = {}
        for k, v in P.items():
            if k.startswith('IS_') and k.endswith('_INVERTED'):
                inv[k[3:-9]] = iv(v)
        def word(g, n):
            bits = C.get(g, [])
            w = 0
            for i, b in enumerate(bits[:n]):
                if b not in ('0', '1'):
                    return None
                w |= int(b) << i
            invv = inv.get(g, 0)
            return w ^ (invv if isinstance(invv, int) else 0)
        op, al, im, cs, ci = word('OPMODE', 7), word('ALUMODE', 4), word('INMODE', 5), word('CARRYINSEL', 3), word('CARRYIN', 1)
        rp, pins, rwhy = dsp_model.reg_config({k: iv(P.get(k, 0)) for k in dsp_model.REGS + dsp_model.REGS_REFUSED})
        key = []
        if None in (op, al, im, cs, ci):
            key.append('nonconst-ctl')
            cnt[tuple(key)] += 1
            continue
        dport = P.get('USE_DPORT', 'FALSE') == 'TRUE'
        bcasc = P.get('B_INPUT', 'DIRECT') == 'CASCADE'
        acasc = 1 if P.get('A_INPUT', 'DIRECT') == 'CASCADE' else 0
        cfg, why = dsp_model.config(op, al, im, cs, ci, rp if dsp_model.registered(rp) else None, dport=dport, bcasc=bcasc,
                                    bcout=any(b not in ('0', '1', 'x') for b in C.get('BCOUT', [])))
        st = {k: cfg.get(k, 0) for k in ('ZMUX', 'XMUX', 'YMUX', 'ALUMODE', 'AGATE', 'CIN', 'MUNK', 'DPORT', 'BCASC')}
        st.update({k: rp[k] for k in dsp_model.REGS})
        st['ACASC'] = acasc
        bad = sorted('%s=%s' % (k, v) for k, v in st.items() if k in ext.DSP_STRUCT_OK and v not in ext.DSP_STRUCT_OK[k])
        # operand bits yosys ties to constants (in a route they arrive through routed GND/VCC nets: horner's do)
        rd = cfg['reads']
        tied = sum(1 for g in (['ACIN' if acasc else 'A'] + ['B'] + (['PCIN'] if 'PCIN' in rd else []))
                   for b in C.get(g, []) if b in ('0', '1'))
        k = ('gen-refuses' if (bad or why or rwhy) else 'gen-ok', 'ZMUX=%d' % st['ZMUX'], 'ACASC=%d' % acasc,
             'regs=' + ','.join('%s%d' % (r[0] + r[1:].replace('REG', '').replace('CASC', 'c'), rp[r]) for r in dsp_model.REGS if rp[r]) or 'none',
             'bad=' + (';'.join(bad + why + rwhy) or '-'))
        cnt[k] += 1
for k, v in sorted(cnt.items()):
    print(v, ' '.join(k))
if not cnt:
    print(0, 'no DSP48E1')
