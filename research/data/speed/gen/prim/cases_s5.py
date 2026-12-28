"""cases_s5.py -- stage 5's primitive cases for gen_prim's harness (cases.py / harness.py copied from
$SHARED/helpers/gen_prim/keep): the registered DSP48E1 (prims.v g_reg, Dynamatic's mul_4_stage configurations) and the
RAMB18E1 port B (PORTB = 1, bd_mem2p).  Same netlist dialect and stimulus format as cases.py."""
import random
from cases import NL, St, X, Z, rand_events, ram_net, RAM_D, DSP_GR, DSP_T
import cases

TCLK = dict(TCLK_P=1000, TCLK_PCOUT=1000, TCLK_ACOUT=1000)
CTRL = ['CEA1', 'CEA2', 'CEB1', 'CEB2', 'CEP', 'RSTA', 'RSTB', 'RSTP']


def dsp_reg_cell(nl, zmux, preg, a_src, b_src, clk, ctl, pcin_src=None, tclk=TCLK, dshift=0, a_ic=None, breg=1, bcasc=0,
                 bcin_src=None, bcout=False):
    """a registered DSP48E1 (AREG = ACASCREG = BREG = BCASCREG = 1); ctl: pin -> source net (CEP / RSTP only if preg)"""
    outs = {g: [nl.n() for _ in range(w)] for g, w in (('P', 48), ('PCOUT', 48), ('ACOUT', 30)) + ((('BCOUT', 18),) if bcout else ())}
    params = [('ZMUX', zmux), ('ACASC', 0), ('XMUX', 1), ('YMUX', 1), ('ALUMODE', 0), ('AGATE', 0), ('CIN', 0), ('MUNK', 0),
              ('AREG', 1), ('ACASCREG', 1), ('BREG', breg), ('BCASCREG', breg), ('CREG', 0), ('MREG', 0), ('PREG', preg),
              ('ASEL1', 0), ('BSEL1', 0), ('CLKINV', 0)] + ([('BCASC', 1)] if bcasc else []) + \
             [(k, v + dshift) for k, v in sorted(DSP_T.items())] + sorted(tclk.items()) + \
             ([('TB_BCOUT', 777 + dshift), ('TCLK_BCOUT', 905 + dshift), ('TBCIN_BCOUT', 333 + dshift)] if bcout else []) + \
             ([('TBCIN_P', 1111 + dshift), ('TBCIN_PCOUT', 1173 + dshift), ('TBCIN_BCOUT', 333 + dshift)] if bcasc and not bcout else [])
    pt = []
    for g, w in DSP_GR:
        for i in range(w):
            p = '%s%d' % (g, i) if w > 1 or g not in ('CARRYIN',) else g
            if g == 'A':
                s = nl.ic(a_src[i], (a_ic or (lambda i: 300 + 3 * i))(i))
            elif g == 'ACIN':
                s = "1'b0"
            elif g == 'B':
                s = nl.ic(b_src[i], 310 + 5 * i)
            elif g == 'PCIN':
                s = nl.ic(pcin_src[i], 20 + i % 5) if zmux in (1, 5) else "1'b0"
            else:
                s = nl.ic(nl.ngnd, 200)
            pt.append('.%s(%s)' % (p, s))
    if bcasc:
        for i in range(18):
            pt.append('.BCIN%d(%s)' % (i, nl.ic(bcin_src[i], 2 + i % 3)))
    pt.append('.CLK(%s)' % nl.ic(clk, 300))
    for p in CTRL:
        if p in ('CEP', 'RSTP') and not preg:
            continue
        pt.append('.%s(%s)' % (p, nl.ic(ctl[p], 120 + CTRL.index(p))))
    for g in ('P', 'PCOUT', 'ACOUT') + (('BCOUT',) if bcout else ()):
        for i, n in enumerate(outs[g]):
            pt.append('.%s%d(%s)' % (g, i, n))
    nl.raw('  DSP48E1_DSP48E1 #(%s) %s (%s);' % (', '.join('.%s(%s)' % kv for kv in params), nl.name(), ', '.join(pt)))
    return outs


def c_dspreg(nets=(('dspreg_z0_z5_z1p', [(0, 0), (5, 0), (1, 1)], 1), ('dspreg_z0_z5p', [(0, 0), (5, 1)], 1)), cls='dspreg'):
    out = []
    for nm, cfgs, breg in nets:
        nl = NL()
        A = [nl.ch(4 + i) for i in range(30)]
        B = [nl.ch(34 + i) for i in range(18)]
        CK = nl.ch(52)
        C = {p: nl.ch(53 + k) for k, p in enumerate(CTRL)}
        prev = None
        cells = []
        for k, cf in enumerate(cfgs):
            z, p = cf[:2]; br, bc, bo = cf[2:] if len(cf) > 2 else (breg, 0, False)
            # cell 0: A[0] reaches the DSP in exactly the clock's ICBUF delay (same-ps races with the clock edge)
            d = dsp_reg_cell(nl, z, p, A, B, CK, C, pcin_src=prev['PCOUT'] if prev else None, dshift=7 * k,
                             a_ic=(lambda i: 300 if i == 0 else 300 + 3 * i), breg=br, bcasc=bc,
                             bcin_src=prev['BCOUT'] if bc else None, bcout=bo)
            cells.append(d); prev = d
        nl.obuf(prev['P'][47], 10)
        chA = list(range(4, 34)); chB = list(range(34, 52)); chC = {p: 53 + k for k, p in enumerate(CTRL)}
        stims = []
        for seed in range(4):
            r = random.Random(9100 + seed)
            st = St(); t = 1000
            for c in chA + chB:
                st.s(t, c, 0)
            for p, c in chC.items():
                st.s(t, c, 0 if p.startswith('RST') else 1)
            st.s(t + (500 if seed % 2 else 0), 52, 0 if seed < 2 else 1)       # clock leaves x to 0 or to 1
            t += 3000
            ck = 0 if seed < 2 else 1
            for k in range(160):
                a, b = r.getrandbits(30), r.getrandbits(18)
                mode = k % 5
                for i, c in enumerate(chA):
                    dt = 0 if mode == 0 else (i if mode == 1 else r.randint(0, 40) if mode == 2 else r.randint(0, 2500))
                    st.s(t + dt, c, (a >> i) & 1)
                for i, c in enumerate(chB):
                    dt = 0 if mode == 0 else (30 - i if mode == 1 else r.randint(0, 40) if mode == 2 else r.randint(0, 2500))
                    st.s(t + dt, c, (b >> i) & 1)
                if k % 13 == 4:
                    st.s(t + 5, chA[r.randrange(30)], X)
                if k % 11 == 3:                                   # a CE or RST pulse around the edge
                    p = r.choice(CTRL)
                    st.s(t + 900, chC[p], 1 - (0 if p.startswith('RST') else 1)); st.s(t + 2600, chC[p], 0 if p.startswith('RST') else 1)
                if k % 29 == 7:                                   # an x on a CE
                    p = r.choice(['CEA2', 'CEB2', 'CEP']); st.s(t + 900, chC[p], X); st.s(t + 2600, chC[p], 1)
                tc = t + 1500 + (0 if mode != 4 else r.randint(-2, 2))
                if mode == 4:                                     # A[0] in the same ps as the clock at the pins
                    st.s(tc, chA[0], 1 - ((a >> 0) & 1))
                if k % 37 == 9:                                   # an x clock
                    st.s(tc, 52, X); st.s(tc + 600, 52, 1); ck = 1
                else:
                    st.s(tc, 52, 1 - ck); ck = 1 - ck
                st.s(tc + 1200, 52, 1 - ck); ck = 1 - ck
                t += 3200
            stims.append(('rand%d' % seed, st.ev, t // 1000 + 8, []))
        out.append((cls, nm, nl, stims))
    return out


PA = ['CLKARDCLK', 'ENARDEN', 'RSTRAMARSTRAM'] + ['WEA%d' % i for i in range(4)] + ['ADDRARDADDR%d' % i for i in range(14)] + \
    ['DIADI%d' % i for i in range(16)] + ['DIPADIP0', 'DIPADIP1']
PB = ['CLKBWRCLK', 'ENBWREN'] + ['WEBWE%d' % i for i in range(4)] + ['ADDRBWRADDR%d' % i for i in range(14)] + \
    ['DIBDI%d' % i for i in range(16)] + ['DIPBDIP0', 'DIPBDIP1']
RAMB_D = dict(TSU_ADDRB=566, THD_ADDRB=300, TSU_DIB=400, THD_DIB=250, TSU_WEB=500, THD_WEB=200, TSU_ENB=450, THD_ENB=220)


def c_ramb():
    out = []
    CH = {p: 4 + k for k, p in enumerate(PA + PB)}
    for nm, inv in (('ramb18_pb', 0), ('ramb18_pb_inv', 1)):
        nl = NL()
        params = [(k, v) for k, v in RAM_D.items()] + [('INIT_A', "18'h2a5a5"), ('SRVAL_A', "18'h15a5a"), ('PORTB', 1)] + \
            sorted(RAMB_D.items()) + ([('IS_CLKBWRCLK_INVERTED', "1'b1"), ('IS_ENBWREN_INVERTED', "1'b1")] if inv else [])
        on = ram_net(nl, {p: nl.ch(c) for p, c in CH.items()}, params)
        nl.obuf(on['DOADO0'], 30)

        def word(st, t, base, val, nbits):
            for i in range(nbits):
                st.s(t, CH[base + str(i)], (val >> i) & 1)
        stims = []
        for start in (0, 1):                                  # port A's clock leaves x to 0 (rising = even wakes) or to 1
            st = St(); t = 1000
            st.s(t, CH['CLKARDCLK'], start); st.s(t, CH['ENARDEN'], 1); st.s(t, CH['RSTRAMARSTRAM'], 0)
            st.s(t, CH['CLKBWRCLK'], inv); st.s(t, CH['ENBWREN'], 1 ^ inv)
            word(st, t, 'WEA', 0, 4); word(st, t, 'ADDRARDADDR', 0, 14); word(st, t, 'DIADI', 0, 16); word(st, t, 'DIPADIP', 0, 2)
            word(st, t, 'WEBWE', 0, 4); word(st, t, 'ADDRBWRADDR', 0, 14); word(st, t, 'DIBDI', 0, 16); word(st, t, 'DIPBDIP', 0, 2)
            t += 3000
            cka = start
            def tick_a(st, tt):
                nonlocal cka
                if cka == 1:
                    st.s(tt - 700, CH['CLKARDCLK'], 0); cka = 0
                st.s(tt, CH['CLKARDCLK'], 1); cka = 1
            rng = random.Random(81 + start)
            for k in range(16):                                   # port B writes, port A reads back
                word(st, t, 'ADDRBWRADDR', (k * 37 % 1024) << 4 | (k & 15), 14); word(st, t, 'DIBDI', rng.getrandbits(16), 16)
                word(st, t, 'DIPBDIP', k & 3, 2); word(st, t, 'WEBWE', 15, 4)
                st.s(t + 1000, CH['CLKBWRCLK'], 1 ^ inv); st.s(t + 2500, CH['CLKBWRCLK'], inv); t += 4000
            word(st, t, 'WEBWE', 0, 4)
            for k in range(16):
                word(st, t, 'ADDRARDADDR', (k * 37 % 1024) << 4, 14); tick_a(st, t + 1000); t += 4000
            # collisions: port A access then port B write of the same word within TCLK_DO, and the reverse, both parities
            for k in range(12):
                a = (k * 53 % 1024) << 4
                word(st, t, 'ADDRARDADDR', a, 14); word(st, t, 'ADDRBWRADDR', a | (k & 3), 14); word(st, t, 'WEBWE', 15, 4)
                word(st, t, 'DIBDI', rng.getrandbits(16), 16); word(st, t, 'WEA', 15 if k % 3 == 0 else 0, 4)
                gap = [200, 600, 999, 1000, 1001, 0][k % 6]
                if k % 2:
                    tick_a(st, t + 1500); st.s(t + 1500 + gap, CH['CLKBWRCLK'], 1 ^ inv)
                else:
                    st.s(t + 1500, CH['CLKBWRCLK'], 1 ^ inv); tick_a(st, t + 1500 + gap)
                st.s(t + 3500, CH['CLKBWRCLK'], inv); word(st, t + 3600, 'WEBWE', 0, 4); word(st, t + 3600, 'WEA', 0, 4)
                t += 5000
                word(st, t, 'ADDRARDADDR', a, 14); tick_a(st, t + 1500); t += 3000   # read the word back
            # port B's windows: each class walks across its setup and hold bounds
            for cls, tsu, thd in (('ADDRBWRADDR5', 566, 300), ('DIBDI3', 400, 250), ('WEBWE1', 500, 200), ('ENBWREN', 450, 220)):
                for off in sorted(set(list(range(-tsu - 2, -tsu + 3)) + list(range(thd - 2, thd + 3)) + [0, -1, 1, -200, 100])):
                    ce = t + 1500
                    word(st, t, 'WEBWE', 15 if cls != 'WEBWE1' else 0, 4)
                    cur = (1 ^ inv) if cls == 'ENBWREN' else 0
                    st.s(t, CH[cls], cur)
                    st.s(ce, CH['CLKBWRCLK'], 1 ^ inv); st.s(ce + off, CH[cls], 1 - cur); st.s(ce + 1500, CH['CLKBWRCLK'], inv)
                    st.s(ce + 2000, CH[cls], cur)
                    t += 4500
                word(st, t, 'WEBWE', 0, 4); t += 1000
                for k in range(4):
                    word(st, t, 'ADDRARDADDR', (k * 7) << 4, 14); tick_a(st, t + 1000); t += 3000
            for xv in (X, Z):                                     # x clock, x address, partial write enable, x enable
                st.s(t, CH['CLKBWRCLK'], xv); t += 2000; st.s(t, CH['CLKBWRCLK'], 1 ^ inv); t += 2000; st.s(t, CH['CLKBWRCLK'], inv); t += 2000
                word(st, t, 'WEBWE', 15, 4)
                st.s(t, CH['ADDRBWRADDR7'], xv); st.s(t + 1000, CH['CLKBWRCLK'], 1 ^ inv); t += 2500; st.s(t, CH['CLKBWRCLK'], inv); st.s(t, CH['ADDRBWRADDR7'], 0); t += 2000
                word(st, t, 'WEBWE', 3, 4); st.s(t + 1000, CH['CLKBWRCLK'], 1 ^ inv); t += 2500; st.s(t, CH['CLKBWRCLK'], inv); word(st, t, 'WEBWE', 15, 4); t += 2000
                st.s(t, CH['ENBWREN'], xv); st.s(t + 1000, CH['CLKBWRCLK'], 1 ^ inv); t += 2500; st.s(t, CH['CLKBWRCLK'], inv); st.s(t, CH['ENBWREN'], 1 ^ inv); t += 2000
                word(st, t, 'WEBWE', 0, 4)
                for k in range(4):
                    word(st, t, 'ADDRARDADDR', (k * 37 % 1024) << 4, 14); tick_a(st, t + 1000); t += 3000
            stims.append(('walk_a%d' % start, st.ev, t // 1000 + 4, []))
        chans = sorted(CH.values())
        for seed in range(3):
            r = random.Random(6100 + seed)
            ev = rand_events(r, [c for c in chans if c not in (CH['CLKARDCLK'], CH['CLKBWRCLK'])], 0, 300000, 3000, pmx=0.01, gap=(0, 250))
            tt = 0
            while tt < 300000:
                tt += r.randint(200, 3000); ev.append((tt, CH['CLKARDCLK'], 1)); tt += r.randint(100, 2000); ev.append((tt, CH['CLKARDCLK'], 0))
            tt = 0
            while tt < 300000:
                tt += r.randint(200, 3000); ev.append((tt, CH['CLKBWRCLK'], 1)); tt += r.randint(100, 2000); ev.append((tt, CH['CLKBWRCLK'], 0))
            stims.append(('rand%d' % seed, ev, 305, []))
        out.append(('ramb18b', nm, nl, stims))
    return out


cases.ALL['dspreg'] = c_dspreg
cases.ALL['ramb18b'] = c_ramb


def c_ramb_nc():
    """negative control (netlist edit, both simulators): port B's THD_WEB 200 -> 2000 ps and TSU_ADDRB 566 -> 1600 ps"""
    out = []
    for nm, nl, stims in [(x[1], x[2], x[3]) for x in c_ramb() if x[1] == 'ramb18_pb']:
        nl.cells = [l.replace('.THD_WEB(200)', '.THD_WEB(2000)').replace('.TSU_ADDRB(566)', '.TSU_ADDRB(1600)') for l in nl.cells]
        out.append(('ramb18b_nc', nm + '_thdweb2000', nl, stims))
    return out


cases.ALL['ramb18b_nc'] = c_ramb_nc


# stage 5b: share_test_2's cells -- B unregistered (BREG = BCASCREG = 0), A registered, (ZMUX, PREG) = (0, 0) and (5, 1)
def c_dspreg_b0():
    return c_dspreg(nets=(('dspreg_b0_z0_z5p', [(0, 0), (5, 1)], 0), ('dspreg_b0_z0_z5_z1p', [(0, 0), (5, 0), (1, 1)], 0)),
                    cls='dspreg_b0')


cases.ALL['dspreg_b0'] = c_dspreg_b0


# stage 5b: the B cascade of share_test_2 -- a BREG = 0 cell's BCOUT into a BCASC = 1 cell's BCIN (through an ICBUF), and
# that cell's BCOUT into a BREG = 1 BCASC = 1 cell: (ZMUX, PREG, BREG, BCASC, BCOUT used)
def c_dspreg_bcasc():
    return c_dspreg(nets=(('dspreg_bcasc', [(0, 0, 0, 0, True), (5, 1, 0, 1, True), (5, 0, 1, 1, False)], 0),), cls='dspreg_bcasc')


cases.ALL['dspreg_bcasc'] = c_dspreg_bcasc
