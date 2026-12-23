"""cases_s7.py -- stage 7's primitive cases for gen_prim's harness: the COMBINATIONAL DSP48E1 with the pre-adder,
DPORT = 1 (prims.v g_dport: USE_DPORT = TRUE, INMODE = 00100, the multiplier's A operand is AD = D[24:0] + A[24:0],
25 bits, wrapping; our share_test_2 x2 routes).  Cells with DPORT 0 and 1, ACASC 0 / 1, BCASC 0 / 1 and ZMUX 0 / 1 / 5
in cascades, every D arc its own delay; operands drawn from the pre-adder's sign cases (0, +-1, +-2^24 edges, sums
that wrap or change sign) besides random words, in four timing modes, with x / z on D, A and B now and then.  A DPORT = 0
cell with its D pins driven checks that D is then a path source only.  Same netlist dialect and stimulus format as
cases.py / cases_s5.py / cases_s6.py.
Also (coordinator 2026-12-22 22:5x): the REGISTERED DSP48E1 with MREG = 1 (Dynamatic's edn_fir, gendyn_v): classes
dspreg_m and mreg_refused at the end."""
import random
from cases import NL, St, X, Z, DSP_GR, DSP_T
import cases
import cases_s5
from cases_s6 import BC_T

# every D arc its own delay (prims.v's default is 1000 for all), so a swapped group shows
D_T = dict(TD_P=1187, TD_PCOUT=1249, TD_ACOUT=1433, TD_BCOUT=1531)
M25 = (1 << 25) - 1
SIGN25 = [0, 1, M25, 1 << 24, (1 << 24) - 1, (1 << 24) + 1, M25 - 1, 2, 0x155_5555 & M25, 0x0AA_AAAA]


def dsp_dp_cell(nl, zmux, acasc, bcasc, dport, a_src, b_src, d_src=None, acin_src=None, pcin_src=None, bcin_src=None,
                dshift=0):
    """a combinational DSP48E1 (every register 0) with BCOUT connected; dport: AD = D + a_used[24:0] is the multiplier's
    A operand; d_src given with dport = 0: the D pins are driven but are a path source only"""
    outs = {g: [nl.n() for _ in range(w)] for g, w in (('P', 48), ('PCOUT', 48), ('ACOUT', 30), ('BCOUT', 18))}
    params = [('ZMUX', zmux), ('ACASC', acasc)] + ([('BCASC', 1)] if bcasc else []) + ([('DPORT', 1)] if dport else []) + \
             [(k, v + dshift) for k, v in sorted(list(DSP_T.items()) + list(BC_T.items()) + list(D_T.items()))]
    pt = []
    for g, w in DSP_GR:
        for i in range(w):
            p = '%s%d' % (g, i) if w > 1 or g not in ('CARRYIN',) else g
            if g == 'A':
                s = nl.ic(a_src[i], 300 + 3 * i) if not acasc else nl.ic(nl.ngnd, 300)
            elif g == 'ACIN':
                s = nl.ic(acin_src[i], 40 + i) if acasc else "1'b0"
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
    if d_src is not None:
        for i in range(25):
            pt.append('.D%d(%s)' % (i, nl.ic(d_src[i], 280 + 4 * i)))
    for g in ('P', 'PCOUT', 'ACOUT', 'BCOUT'):
        for i, n in enumerate(outs[g]):
            pt.append('.%s%d(%s)' % (g, i, n))
    nl.raw('  DSP48E1_DSP48E1 #(%s) %s (%s);' % (', '.join('.%s(%s)' % kv for kv in params), nl.name(), ', '.join(pt)))
    return outs


def opnd(r, k):
    """a 25-bit pre-adder operand: a sign case two times in three, else a random word"""
    return r.choice(SIGN25) if k % 3 else r.getrandbits(25)


def stim_set(chans, seeds, base):
    """chans: dict group -> channel list ('A' 30, 'B' 18, 'D' 25, 'D2' 25 optional); random operands in four timing
    modes, x / z now and then on D, A, B"""
    stims = []
    for seed in seeds:
        r = random.Random(base + seed)
        st = St(); t = 1000
        for g, cs in chans.items():
            for c in cs:
                st.s(t, c, 0)
        t += 6000
        for k in range(120):
            mode = k % 4
            vals = {'A': (r.getrandbits(5) << 25) | opnd(r, k), 'B': r.getrandbits(18), 'D': opnd(r, k + 1),
                    'D2': opnd(r, k + 2)}
            for g, cs in chans.items():
                if g in ('D', 'D2') and seed % 2 and k % 5 == 2:
                    continue                          # D holds while A moves (and the other way round below)
                if g == 'A' and seed % 2 and k % 5 == 4:
                    continue
                for i, c in enumerate(cs):
                    if mode == 0:
                        dt = 0
                    elif mode == 1:
                        dt = i if g in ('A', 'D2') else 30 - i
                    elif mode == 2:
                        dt = r.randint(0, 40)
                    else:
                        dt = r.randint(0, 3000)
                    st.s(t + dt, c, (vals[g] >> i) & 1)
            if k % 17 == 5:
                st.s(t + 10, chans['D'][r.randrange(25)], X)
            if k % 19 == 9:
                st.s(t + 12, chans['D'][r.randrange(25)], Z)
            if k % 13 == 7:
                st.s(t + 15, chans['A'][r.randrange(25)], X if seed % 2 else Z)
            if k % 23 == 11:
                st.s(t + 15, chans['B'][r.randrange(18)], X)
            t += 7000 if mode != 3 else 2500
        stims.append(('rand%d' % seed, st.ev, t // 1000 + 8, []))
    return stims


def c_dspcomb_dport():
    """n1: d1 ZMUX 0 + DPORT (A + D) -> d2 ZMUX 5, ACASC (d1's ACOUT), BCASC (d1's BCOUT), DPORT (ACIN + D2) -> d3 ZMUX 1,
    DPORT 0 with its D pins driven (a path source only).  n2: d1 ZMUX 0, DPORT 0 -> d2 ZMUX 1 + DPORT (A + D) -> d3
    ZMUX 5 + DPORT with ACASC and BCASC (d2's ACOUT / BCOUT, D2).  n3: share_test_2 x2's own configuration (ZMUX 5,
    A direct, BCASC, DPORT) twice in cascade after a ZMUX 0 cell."""
    out = []
    for nm in ('dsp_dport_z0dp_z5acbcdp_z1d', 'dsp_dport_z0_z1dp_z5acbcdp', 'dsp_dport_z0_z5bcdp_z5bcdp'):
        nl = NL()
        A = [nl.ch(4 + i) for i in range(30)]
        B = [nl.ch(34 + i) for i in range(18)]
        Dc = [nl.ch(52 + i) for i in range(25)]
        D2 = [nl.ch(77 + i) for i in range(25)]
        if nm == 'dsp_dport_z0dp_z5acbcdp_z1d':
            d1 = dsp_dp_cell(nl, 0, 0, 0, 1, A, B, d_src=Dc)
            d2 = dsp_dp_cell(nl, 5, 1, 1, 1, None, B, d_src=D2, acin_src=d1['ACOUT'], pcin_src=d1['PCOUT'],
                             bcin_src=d1['BCOUT'], dshift=7)
            d3 = dsp_dp_cell(nl, 1, 0, 0, 0, A, B, d_src=D2, pcin_src=d2['PCOUT'], dshift=-5)
        elif nm == 'dsp_dport_z0_z5bcdp_z5bcdp':
            # share_test_2 x2's DPORT cells (USE_DPORT, A direct, B_INPUT = CASCADE, OPMODE Z = 101): P = (PCIN >>> 17) +
            # (D + A) * BCIN; B pins driven too (a path source only), two such cells cascaded
            d1 = dsp_dp_cell(nl, 0, 0, 0, 0, A, B)
            d2 = dsp_dp_cell(nl, 5, 0, 1, 1, A, D2[:18], d_src=Dc, pcin_src=d1['PCOUT'], bcin_src=d1['BCOUT'], dshift=7)
            d3 = dsp_dp_cell(nl, 5, 0, 1, 1, A, B, d_src=D2, pcin_src=d2['PCOUT'], bcin_src=d2['BCOUT'], dshift=-5)
        else:
            d1 = dsp_dp_cell(nl, 0, 0, 0, 0, A, B)
            d2 = dsp_dp_cell(nl, 1, 0, 0, 1, A, B, d_src=Dc, pcin_src=d1['PCOUT'], dshift=7)
            d3 = dsp_dp_cell(nl, 5, 1, 1, 1, None, B, d_src=D2, acin_src=d2['ACOUT'], pcin_src=d2['PCOUT'],
                             bcin_src=d2['BCOUT'], dshift=-5)
        nl.obuf(d3['P'][47], 10)
        nl.obuf(d3['BCOUT'][17], 12)
        chans = {'A': list(range(4, 34)), 'B': list(range(34, 52)), 'D': list(range(52, 77)), 'D2': list(range(77, 102))}
        out.append(('dspcomb_dport', nm, nl, stim_set(chans, range(4), 18000 + 100 * len(out))))
    return out


cases.ALL['dspcomb_dport'] = c_dspcomb_dport


def c_dport_refused():
    """DPORT = 1 on a registered cell: prims.v's g_reg never reads D (dsp_model.py refuses it): the generator refuses"""
    nl = NL()
    A = [nl.ch(4 + i) for i in range(30)]; B = [nl.ch(34 + i) for i in range(18)]; Dc = [nl.ch(52 + i) for i in range(25)]
    outs = {g: [nl.n() for _ in range(w)] for g, w in (('P', 48), ('PCOUT', 48), ('ACOUT', 30))}
    pt = ['.A%d(%s)' % (i, nl.ic(A[i], 300)) for i in range(30)] + ['.B%d(%s)' % (i, nl.ic(B[i], 300)) for i in range(18)] + \
         ['.D%d(%s)' % (i, nl.ic(Dc[i], 300)) for i in range(25)] + ['.CLK(%s)' % nl.ic(nl.ch(1), 100)] + \
         ['.%s%d(%s)' % (g, i, n) for g in outs for i, n in enumerate(outs[g])]
    nl.raw('  DSP48E1_DSP48E1 #(.AREG(1), .ACASCREG(1), .BREG(1), .BCASCREG(1), .DPORT(1)) %s (%s);' % (nl.name(), ', '.join(pt)))
    return [('dport_refused', 'dsp_dport_registered', nl, [('none', [], 3, [])])]


cases.ALL['dport_refused'] = c_dport_refused


# ---- stage 7, MREG = 1: Dynamatic's edn_fir cells (AREG = ACASCREG = BREG = BCASCREG = 1, MREG = 1, PREG = 1, ZMUX 0,
# CEA2 / CEB2 / CEM / CEP driven).  cases_s5's registered cell and stimulus, with the M register's CEM / RSTM pins added.
CTRL_M = cases_s5.CTRL + ['CEM', 'RSTM']


def dsp_reg_cell_m(nl, zmux, preg, mreg, a_src, b_src, clk, ctl, pcin_src=None, dshift=0, a_ic=None):
    outs = {g: [nl.n() for _ in range(w)] for g, w in (('P', 48), ('PCOUT', 48), ('ACOUT', 30))}
    params = [('ZMUX', zmux), ('ACASC', 0), ('XMUX', 1), ('YMUX', 1), ('ALUMODE', 0), ('AGATE', 0), ('CIN', 0), ('MUNK', 0),
              ('AREG', 1), ('ACASCREG', 1), ('BREG', 1), ('BCASCREG', 1), ('CREG', 0), ('MREG', mreg), ('PREG', preg),
              ('ASEL1', 0), ('BSEL1', 0), ('CLKINV', 0)] + \
             [(k, v + dshift) for k, v in sorted(DSP_T.items())] + [('TCLK_P', 1013 + dshift), ('TCLK_PCOUT', 1071 + dshift), ('TCLK_ACOUT', 990 + dshift)]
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
    pt.append('.CLK(%s)' % nl.ic(clk, 300))
    for p in CTRL_M:
        if p in ('CEP', 'RSTP') and not preg or p in ('CEM', 'RSTM') and not mreg:
            continue
        pt.append('.%s(%s)' % (p, nl.ic(ctl[p], 120 + CTRL_M.index(p))))
    for g in ('P', 'PCOUT', 'ACOUT'):
        for i, n in enumerate(outs[g]):
            pt.append('.%s%d(%s)' % (g, i, n))
    nl.raw('  DSP48E1_DSP48E1 #(%s) %s (%s);' % (', '.join('.%s(%s)' % kv for kv in params), nl.name(), ', '.join(pt)))
    return outs


def c_dspreg_m():
    """n1 dspreg_m_z0p_x2_z5p: two edn_fir cells side by side (the second's PCOUT into a stage 5 (ZMUX 5, PREG 1) cell);
    n2 dspreg_m_z0p_z1p: an edn_fir cell whose PCOUT feeds a stage 5 (ZMUX 1, PREG 1) cell.  4 random stimuli each:
    cases_s5's (A / B at random skews around the clock, A[0] in the clock's ps, x on A, x clocks) with CE / RST pulses
    and x on every control pin including CEM / RSTM."""
    out = []
    for nm, cfgs in (('dspreg_m_z0p_x2_z5p', [(0, 1, 1), (0, 1, 1), (5, 1, 0)]), ('dspreg_m_z0p_z1p', [(0, 1, 1), (1, 1, 0)])):
        nl = NL()
        A = [nl.ch(4 + i) for i in range(30)]
        B = [nl.ch(34 + i) for i in range(18)]
        CK = nl.ch(52)
        C = {p: nl.ch(53 + k) for k, p in enumerate(CTRL_M)}
        prev = None
        for k, (z, p, m) in enumerate(cfgs):
            d = dsp_reg_cell_m(nl, z, p, m, A, B, CK, C, pcin_src=prev['PCOUT'] if prev and z else None, dshift=7 * k,
                               a_ic=(lambda i: 300 if i == 0 else 300 + 3 * i))
            prev = d
        nl.obuf(prev['P'][47], 10)
        chA = list(range(4, 34)); chB = list(range(34, 52)); chC = {p: 53 + k for k, p in enumerate(CTRL_M)}
        stims = []
        for seed in range(4):
            r = random.Random(27100 + 100 * len(out) + seed)
            st = St(); t = 1000
            for c in chA + chB:
                st.s(t, c, 0)
            for p, c in chC.items():
                st.s(t, c, 0 if p.startswith('RST') else 1)
            st.s(t + (500 if seed % 2 else 0), 52, 0 if seed < 2 else 1)
            t += 3000
            ck = 0 if seed < 2 else 1
            for k in range(160):
                a, b = r.getrandbits(30), r.getrandbits(18)
                if k % 7 == 2:                                    # the signed operands' corner values
                    a = r.choice([0, 1, (1 << 24) - 1, 1 << 24, (1 << 25) - 1, (1 << 30) - 1])
                    b = r.choice([0, 1, (1 << 17) - 1, 1 << 17, (1 << 18) - 1])
                mode = k % 5
                for i, c in enumerate(chA):
                    dt = 0 if mode == 0 else (i if mode == 1 else r.randint(0, 40) if mode == 2 else r.randint(0, 2500))
                    st.s(t + dt, c, (a >> i) & 1)
                for i, c in enumerate(chB):
                    dt = 0 if mode == 0 else (30 - i if mode == 1 else r.randint(0, 40) if mode == 2 else r.randint(0, 2500))
                    st.s(t + dt, c, (b >> i) & 1)
                if k % 13 == 4:
                    st.s(t + 5, chA[r.randrange(30)], X)
                if k % 17 == 5:
                    st.s(t + 7, chB[r.randrange(18)], X)
                if k % 5 == 3:                                    # a CE or RST pulse around the edge (CEM / RSTM half the time)
                    p = r.choice(['CEM', 'RSTM']) if r.random() < 0.5 else r.choice(CTRL_M)
                    st.s(t + 900, chC[p], 1 - (0 if p.startswith('RST') else 1)); st.s(t + 2600, chC[p], 0 if p.startswith('RST') else 1)
                if k % 19 == 7:                                   # an x on a control pin
                    p = r.choice(['CEA2', 'CEB2', 'CEP', 'CEM', 'RSTM']); st.s(t + 900, chC[p], X)
                    st.s(t + 2600, chC[p], 0 if p.startswith('RST') else 1)
                tc = t + 1500 + (0 if mode != 4 else r.randint(-2, 2))
                if mode == 4:
                    st.s(tc, chA[0], 1 - ((a >> 0) & 1))
                if k % 37 == 9:
                    st.s(tc, 52, X); st.s(tc + 600, 52, 1); ck = 1
                else:
                    st.s(tc, 52, 1 - ck); ck = 1 - ck
                st.s(tc + 1200, 52, 1 - ck); ck = 1 - ck
                t += 3200
            stims.append(('rand%d' % seed, st.ev, t // 1000 + 8, []))
        out.append(('dspreg_m', nm, nl, stims))
    return out


cases.ALL['dspreg_m'] = c_dspreg_m


def c_mreg_refused():
    """MREG = 1 outside edn_fir's configuration: PREG = 0, and B unregistered -- refused (DSP_REG_OK_M)"""
    out = []
    for nm, prm in (('mreg_preg0', '.AREG(1), .ACASCREG(1), .BREG(1), .BCASCREG(1), .MREG(1)'),
                    ('mreg_breg0', '.AREG(1), .ACASCREG(1), .MREG(1), .PREG(1)')):
        nl = NL()
        A = [nl.ch(4 + i) for i in range(30)]; B = [nl.ch(34 + i) for i in range(18)]
        outs = {g: [nl.n() for _ in range(w)] for g, w in (('P', 48), ('PCOUT', 48), ('ACOUT', 30))}
        pt = ['.A%d(%s)' % (i, nl.ic(A[i], 300)) for i in range(30)] + ['.B%d(%s)' % (i, nl.ic(B[i], 300)) for i in range(18)] + \
             ['.CLK(%s)' % nl.ic(nl.ch(1), 100)] + ['.%s%d(%s)' % (g, i, n) for g in outs for i, n in enumerate(outs[g])]
        nl.raw('  DSP48E1_DSP48E1 #(%s) %s (%s);' % (prm, nl.name(), ', '.join(pt)))
        out.append(('mreg_refused', nm, nl, [('none', [], 3, [])]))
    return out


cases.ALL['mreg_refused'] = c_mreg_refused
