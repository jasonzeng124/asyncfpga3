"""cases_s6.py -- stage 6's primitive cases for gen_prim's harness: the COMBINATIONAL DSP48E1 with BCASC = 1
(B_INPUT = CASCADE: b_used = BCIN; our gather / memsum routes, a ZMUX 0 cell whose BCOUT feeds a ZMUX 5 cell's BCIN).
Same netlist dialect and stimulus format as cases.py / cases_s5.py."""
import random
from cases import NL, St, X, Z, DSP_GR, DSP_T
import cases

# every BCIN / BCOUT arc its own delay (prims.v's default is 1000 for all of them), so a swapped group shows
BC_T = dict(TB_BCOUT=777, TBCIN_BCOUT=333, TBCIN_P=1111, TBCIN_PCOUT=1173, TBCIN_ACOUT=1418, TA_BCOUT=1502, TACIN_BCOUT=1621,
            TPCIN_BCOUT=1709, TC_BCOUT=1811, TOPMODE_BCOUT=1903, TALUMODE_BCOUT=1999, TCARRYINSEL_BCOUT=2087,
            TCARRYIN_BCOUT=2141)


def dsp_comb_cell(nl, zmux, acasc, bcasc, a_src, b_src, acin_src=None, pcin_src=None, bcin_src=None, dshift=0, b_ic=None):
    """a combinational DSP48E1 (every register 0) with BCOUT connected; bcasc: b_used = BCIN (B still drives its paths)"""
    outs = {g: [nl.n() for _ in range(w)] for g, w in (('P', 48), ('PCOUT', 48), ('ACOUT', 30), ('BCOUT', 18))}
    params = [('ZMUX', zmux), ('ACASC', acasc)] + ([('BCASC', 1)] if bcasc else []) + \
             [(k, v + dshift) for k, v in sorted(list(DSP_T.items()) + list(BC_T.items()))]
    pt = []
    for g, w in DSP_GR:
        for i in range(w):
            p = '%s%d' % (g, i) if w > 1 or g not in ('CARRYIN',) else g
            if g == 'A':
                s = nl.ic(a_src[i], 300 + 3 * i) if not acasc else nl.ic(nl.ngnd, 300)
            elif g == 'ACIN':
                s = nl.ic(acin_src[i], 40 + i) if acasc else "1'b0"
            elif g == 'B':
                s = nl.ic(b_src[i], (b_ic or (lambda i: 310 + 5 * i))(i))
            elif g == 'PCIN':
                s = nl.ic(pcin_src[i], 20 + i % 5) if zmux in (1, 5) else "1'b0"
            else:
                s = nl.ic(nl.ngnd, 200)
            pt.append('.%s(%s)' % (p, s))
    if bcasc:
        for i in range(18):
            pt.append('.BCIN%d(%s)' % (i, nl.ic(bcin_src[i], 2 + i % 3)))
    for g in ('P', 'PCOUT', 'ACOUT', 'BCOUT'):
        for i, n in enumerate(outs[g]):
            pt.append('.%s%d(%s)' % (g, i, n))
    nl.raw('  DSP48E1_DSP48E1 #(%s) %s (%s);' % (', '.join('.%s(%s)' % kv for kv in params), nl.name(), ', '.join(pt)))
    return outs


def c_dspcomb_bcasc():
    """d1: ZMUX 0 (B from B); d2: ZMUX 5, BCASC (memsum / gather's pair), its B pins driven too (path sources only);
    d3: ZMUX 1, ACASC, BCASC from d2's BCOUT.  Random operands in four timing modes, x on A / B now and then."""
    out = []
    nl = NL()
    A = [nl.ch(4 + i) for i in range(30)]
    B = [nl.ch(34 + i) for i in range(18)]
    B2 = [nl.ch(52 + i) for i in range(18)]          # d2's own B pins: not its operand
    d1 = dsp_comb_cell(nl, 0, 0, 0, A, B)
    d2 = dsp_comb_cell(nl, 5, 0, 1, A, B2, pcin_src=d1['PCOUT'], bcin_src=d1['BCOUT'], dshift=7,
                       b_ic=lambda i: 250 + 7 * i)
    d3 = dsp_comb_cell(nl, 1, 1, 1, None, B, acin_src=d2['ACOUT'], pcin_src=d2['PCOUT'], bcin_src=d2['BCOUT'], dshift=-5)
    nl.obuf(d3['P'][47], 10)
    nl.obuf(d3['BCOUT'][17], 12)
    chA = list(range(4, 34)); chB = list(range(34, 52)); chB2 = list(range(52, 70))
    stims = []
    for seed in range(4):
        r = random.Random(16000 + seed)
        st = St(); t = 1000
        for c in chA + chB + chB2:
            st.s(t, c, 0)
        t += 6000
        for k in range(110):
            a, b, b2 = r.getrandbits(30), r.getrandbits(18), r.getrandbits(18)
            mode = k % 4
            for i, c in enumerate(chA):
                dt = 0 if mode == 0 else (i if mode == 1 else r.randint(0, 40) if mode == 2 else r.randint(0, 3000))
                st.s(t + dt, c, (a >> i) & 1)
            for i, c in enumerate(chB):
                dt = 0 if mode == 0 else (30 - i if mode == 1 else r.randint(0, 40) if mode == 2 else r.randint(0, 3000))
                st.s(t + dt, c, (b >> i) & 1)
            if seed >= 2 or k % 3 == 0:              # d2's B pins: a path source whose wake can be the latest one
                for i, c in enumerate(chB2):
                    dt = r.choice((0, 1, 500, 1200, 1500, 2000)) if mode != 3 else r.randint(0, 3000)
                    st.s(t + dt, c, (b2 >> i) & 1)
            if k % 17 == 5:
                st.s(t + 10, chA[r.randrange(30)], X)
            if k % 13 == 7:
                st.s(t + 15, chB[r.randrange(18)], X if seed % 2 else Z)
            t += 7000 if mode != 3 else 2000
        stims.append(('rand%d' % seed, st.ev, t // 1000 + 8, []))
    out.append(('dspcomb_bcasc', 'dsp_bcasc_z0_z5bc_z1acbc', nl, stims))
    return out


cases.ALL['dspcomb_bcasc'] = c_dspcomb_bcasc


def c_zpins_ok():
    """open pins that stage 6 ACCEPTS because z there acts exactly as x: a SELMUX2_1 select, CARRY4 CIN / CYINIT / S
    (OR / XOR operands and MUXZ selects; the data pins DI are connected).  zpins (cases.py: open D1 / DI) is refused."""
    out = []
    C4 = cases.C4_IN
    nl = NL()
    o = nl.mux(nl.ch(100), nl.ch(101), None, [300, 310, 0], T=(97, 98, 155))
    nl.obuf(o, 5)
    st = St(); t = 1000
    for a, b in ((0, 0), (1, 1), (0, 1), (1, 0), (X, X), (Z, Z), (Z, 0), (1, Z), (1, 1), (Z, Z), (0, 0)):
        st.s(t, 100, a); st.s(t, 101, b); t += 2000
    out.append(('zpins_ok', 'mux_s0_open', nl, [('walk', st.ev, t // 1000 + 2, [])]))
    for nm, opn in (('c4_cin_cyinit_open', ('CIN', 'CYINIT')), ('c4_s1_s3_open', ('S1', 'S3'))):
        nl = NL()
        ins = {p: nl.ch(100 + j) for j, p in enumerate(C4) if p not in opn}
        nl.carry4(ins, {p: 150 + 7 * j for j, p in enumerate(C4)}, arcs=None)
        stims = []
        for seed in range(2):
            r = random.Random(17000 + seed)
            st = St(); t = 1000
            for j, p in enumerate(C4):
                if p not in opn:
                    st.s(t, 100 + j, 0)
            t += 2000
            for k in range(60):
                for j, p in enumerate(C4):
                    if p not in opn and r.random() < 0.5:
                        st.s(t + r.choice((0, 0, 3, 40)), 100 + j, r.choice((0, 1, 0, 1, X, Z)) if seed else r.choice((0, 1)))
                t += r.choice((300, 900, 2500))
            stims.append(('rand%d' % seed, st.ev, t // 1000 + 3, []))
        out.append(('zpins_ok', nm, nl, stims))
    return out


cases.ALL['zpins_ok'] = c_zpins_ok
