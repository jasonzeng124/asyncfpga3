"""cases.py -- the per-class cases of the primitive differential harness: small netlists (mknet.NL) and adversarial
stimuli.  A case = (class, name, NL, [(tag, events, tend_ns, plusargs)]).  Events are (t_ps, channel, value 0/1/2=x/3=z).
Delays are chosen distinct per arc so that a wrong stride or a swapped arc shows; pulses are swept around each delay
(d-1, d, d+1), with same-time events, x / z inputs, glitch trains and seeded random runs."""
import random
from mknet import NL

X, Z = 2, 3


class St:
    def __init__(self):
        self.ev = []

    def s(self, t, ch, v):
        self.ev.append((t, ch, v))

    def pulse(self, t, ch, w, on, off):
        self.s(t, ch, on); self.s(t + w, ch, off)


def widths(*ds):
    out = set([0, 1, 2])
    for d in ds:
        for k in (-1, 0, 1):
            if d + k >= 0:
                out.add(d + k)
    return sorted(out)


def rand_events(rng, chans, t0, t1, n, vals=(0, 1), pmx=0.0, gap=(1, 200)):
    ev = []; t = t0
    while len(ev) < n and t < t1:
        t += rng.randint(*gap)
        ch = rng.choice(chans)
        v = X if rng.random() < pmx else rng.choice(vals)
        ev.append((t, ch, v))
        if rng.random() < 0.15:          # same-time events on other channels
            for _ in range(rng.randint(1, 3)):
                ev.append((t, rng.choice(chans), X if rng.random() < pmx else rng.choice(vals)))
    return ev


def train(rng, chans, t0, t1, spacing=(1, 30)):
    """a glitch train: toggles on random channels every 1-30 ps (the storm's spacing)"""
    ev = []; t = t0; st = {c: 0 for c in chans}
    while t < t1:
        t += rng.randint(*spacing)
        c = rng.choice(chans); st[c] ^= 1
        ev.append((t, c, st[c]))
    return ev


# ------------------------------------------------------------------------------------------------- ICBUF
def c_icbuf():
    out = []
    Ds = [0, 1, 2, 37, 300, 2683]
    nl = NL()
    for k, D in enumerate(Ds):
        src = nl.ch(100 + k)
        nl.lut(0xaaaaaaaaaaaaaaaa, [src, None, None, None, None, None], D, T=[63] + [None] * 5)   # collapsed path
        nl.obuf(src, D)                                                                           # plain path
    stims = []
    st = St(); t = 1000
    for k, D in enumerate(Ds):
        st.s(t, 100 + k, 0)
    t += 5000
    for k, D in enumerate(Ds):
        for w in widths(D, D + 63, 63):
            for on, off in ((1, 0), (X, 0), (Z, 0)):
                st.pulse(t, 100 + k, w, on, off); t += max(2 * w, 50) + 3000
    stims.append(('sweep', st.ev, t // 1000 + 5, []))
    # same-time on every channel, edges 1 ps apart, trains of edges closer than D
    st = St(); t = 1000
    for rep in range(30):
        for k in range(len(Ds)):
            st.s(t, 100 + k, rep & 1)
        t += 1 + (rep % 5)
    for k in range(len(Ds)):
        for j in range(40):
            st.s(t + j * (1 + j % 3), 100 + k, j & 1)
    stims.append(('sametime', st.ev, (t + 400) // 1000 + 5, []))
    st = St()
    for k in range(len(Ds)):
        st.s(0, 100 + k, k & 1)         # time-0 lines (applied inside the stimulus initial)
    st.s(1, 100, 1); st.s(1, 101, X)
    stims.append(('time0', st.ev, 6, []))
    for seed in range(4):
        rng = random.Random(seed)
        stims.append(('rand%d' % seed, rand_events(rng, [100 + k for k in range(len(Ds))], 0, 200000, 1500, pmx=0.05, gap=(0, 120)), 205, []))
    out.append(('icbuf', 'icbuf6', nl, stims))
    return out


# ------------------------------------------------------------------------------------------------- LUT
def lut_fn_stims(chans, T, icd, tag, seeds=4, plus=()):
    stims = []
    st = St(); t = 1000
    for c in chans:
        st.s(t, c, 0)
    t += 3000
    arr = [icd[j] + T[j] for j in range(len(chans))]
    for j, c in enumerate(chans):
        for w in widths(T[j], arr[j], *[abs(arr[j] - a) for a in arr]):
            st.pulse(t, c, w, 1, 0); t += 2 * w + 1500
            st.pulse(t, c, w, X, 0); t += 2 * w + 1500
    # pairs changing at once and 1 ps apart (the hazards the arrival order implies)
    for j in range(len(chans)):
        for k in range(j + 1, len(chans)):
            for dt in (0, 1, abs(arr[j] - arr[k]), abs(arr[j] - arr[k]) + 1):
                st.s(t, chans[j], 1); st.s(t + dt, chans[k], 1); t += 1500
                st.s(t, chans[j], 0); st.s(t + dt, chans[k], 0); t += 1500
    stims.append((tag + 'sweep', st.ev, t // 1000 + 3, list(plus)))
    for seed in range(seeds):
        rng = random.Random(1000 + seed)
        stims.append((tag + 'rand%d' % seed, rand_events(rng, chans, 0, 300000, 3000, pmx=0.03, gap=(0, 150)), 305, list(plus)))
    rng = random.Random(77)
    stims.append((tag + 'train', train(rng, chans, 1000, 60000), 62, list(plus)))
    return stims


def c_lut():
    out = []
    # a 6-input function, distinct per-pin arcs including 0 and 1 (the copy delay clips at 0), distinct ICBUFs
    rng = random.Random(5)
    for name, init, ouse, T in (('lut6_rand', rng.getrandbits(64), 6, [124, 63, 90, 1, 0, 200]),
                                ('lut6_xor', 0x6996966996696996, 6, [70, 71, 72, 73, 74, 75]),
                                ('lut5_o5', rng.getrandbits(64), 5, [68, 70, 0, 2, 64, None])):
        nl = NL()
        n = 6 if ouse == 6 else 5
        chans = [100 + j for j in range(n)]
        icd = [300, 301, 450, 299, 37, 1200][:n]
        o = nl.lut(init, [nl.ch(c) for c in chans] + [None] * (6 - n), icd, T=T, ouse=ouse, seed=3)
        nl.obuf(o, 100)
        stims = lut_fn_stims(chans, [t if t is not None else 124 for t in T][:n], icd, '')
        stims += lut_fn_stims(chans, [t if t is not None else 124 for t in T][:n], icd, 'lv7_', seeds=1, plus=['+FID_LEVEL_PS=7'])
        out.append(('lut', name, nl, stims))
    # constants: INIT all ones (defined at time 0 with x pins), pins tied through D=0 / D>0 ICBUFs, a pin-less LUT
    nl = NL()
    a = nl.ch(100)
    nl.lut(0xffffffffffffffff, [a, a, None, None, None, None], [5, 9])
    nl.lut(0x0, [a, None, None, None, None, None], 5)
    nl.lut(0xaaaaaaaaaaaaaaaa, [nl.nvcc, None, None, None, None, None], 0)
    nl.lut(0xaaaaaaaaaaaaaaaa, [nl.ngnd, None, None, None, None, None], 2683)
    nl.lut(0x8888888888888888, [a, nl.nvcc, None, None, None, None], [300, 0])
    nl.lut(0xfffffffffffffffe, [None] * 6, 0)
    nl.lut(0xffffffff00000000, [None] * 5 + [nl.nvcc], 1, ouse=6)
    st = St(); st.pulse(500, 100, 300, 1, 0); st.s(3000, 100, X); st.s(4000, 100, 1)
    st0 = St(); st0.s(0, 100, 1); st0.s(1, 100, 0); st0.s(2, 100, 1)
    out.append(('lut', 'lut_const', nl, [('basic', st.ev, 8, []), ('time0', st0.ev, 6, []), ('none', [], 6, [])]))
    out += c_lut_meta()
    return out


def celem_stims(a, b, tloop, win, tag, plus):
    """C-element runts: a rises with b=1 (output rises), then a falls p ps after it reaches the cell, p swept across the
    runt window; then the same for falling runts; then BREAK / FOLD pokes during a resolution"""
    st = St(); t = 1000
    st.s(t, a, 0); st.s(t, b, 0); t += 4000
    for p in range(max(0, tloop - win - 6), tloop + 6):
        st.s(t, b, 1); st.s(t, a, 1); st.s(t + p, a, 0); t += 3000
        st.s(t, b, 0); t += 3000
    for p in range(max(0, tloop - win - 6), tloop + 6, 2):     # falling runts: settle at 1, then a 0-pulse of both
        st.s(t, a, 1); st.s(t, b, 1); t += 3000
        st.s(t, a, 0); st.s(t, b, 0); st.s(t + p, a, 1); st.s(t + p, b, 1); t += 3000
        st.s(t, a, 0); st.s(t, b, 0); t += 3000
    for p in range(tloop - win // 2, tloop + 2, 3):            # pokes while resolving: x (fold) and a drive (break)
        for poke, pv in ((X, X), (1, 1), (0, 0)):
            st.s(t, b, 1); st.s(t, a, 1); st.s(t + p, a, 0)
            st.s(t + p + 20, a, poke); st.s(t + p + 20, b, pv); st.s(t + p + 200, a, 0); st.s(t + p + 200, b, 0); t += 4000
    return (tag, st.ev, t // 1000 + 3, list(plus))


def c_lut_meta():
    out = []
    # C-element maj(A1, A2, A3=fb): INIT bit i = maj of i's bits 0..2, replicated
    maj = 0
    for i in range(64):
        b = [(i >> k) & 1 for k in range(3)]
        if sum(b) >= 2:
            maj |= 1 << i
    for name, ouse, tl, fbic, T3 in (('celem6', 6, 263, 200, 63), ('celem5_o5', 5, 576, 500, 76)):
        nl = NL()
        a, b = nl.ch(100), nl.ch(101)
        T = [63, 70, T3, None, None, None]
        o = nl.lut(maj, [a, b, None, None, None, None], [300, 320], T=T, ouse=ouse, seed=11, meta=1, tloop=tl, fb=4, fbic=fbic)
        nl.obuf(o, 50)
        win = 150
        stims = []
        # the runt sweep is driven at the pins: p measured at the cell (equal ICBUF + arc offsets: a 300+63, b 320+70)
        for seed in (0, 1, 5):
            stims.append(celem_stims(100, 101, tl, win, 's%d' % seed, ['+META_SEED=%d' % seed]))
        stims.append(celem_stims(100, 101, tl, win, 'x', ['+META_X=1', '+META_SEED=2']))
        stims.append(celem_stims(100, 101, tl, 60, 'tw', ['+META_TAU=40', '+META_WIN=60', '+META_SEED=3']))
        stims.append(celem_stims(100, 101, tl, win, 'init1', ['+META_INIT=1', '+META_INIT_T=20000']))
        stims.append(celem_stims(100, 101, tl, win, 'off', ['+META_OFF=1']))
        rng = random.Random(9)
        stims.append(('rand', rand_events(rng, [100, 101], 0, 400000, 4000, pmx=0.02, gap=(0, 400)), 405, ['+META_SEED=4']))
        stims.append(('train', train(rng, [100, 101], 1000, 80000, spacing=(1, 300)), 82, ['+META_SEED=6']))
        out.append(('lut', name, nl, stims))
    # a LUT latch: o = A2 ? A1 : fb(A3)  (gate high transparent), plus an initial value from META_INIT
    lat = 0
    for i in range(64):
        d, g, q = i & 1, (i >> 1) & 1, (i >> 2) & 1
        if (d if g else q):
            lat |= 1 << i
    nl = NL()
    d, g = nl.ch(100), nl.ch(101)
    o = nl.lut(lat, [d, g, None, None, None, None], [400, 380], T=[90, 64, 66, None, None, None], seed=21, meta=1, tloop=411, fb=4, fbic=345)
    nl.obuf(o, 50)
    stims = []
    st = St(); t = 1000; st.s(t, 100, 0); st.s(t, 101, 1); t += 3000; st.s(t, 101, 0); t += 3000
    for p in range(240, 430, 1):        # d pulse while open, closing p ps later (the gate-close race)
        st.s(t, 101, 1); st.s(t + 1000, 100, 1); st.s(t + 1000 + p, 101, 0); t += 4000
        st.s(t, 101, 1); st.s(t + 1000, 100, 0); st.s(t + 1000 + p, 101, 0); t += 4000
    for seed in (0, 3):
        stims.append(('close%d' % seed, list(st.ev), t // 1000 + 3, ['+META_SEED=%d' % seed]))
    rng = random.Random(13)
    stims.append(('rand', rand_events(rng, [100, 101], 0, 400000, 4000, pmx=0.02, gap=(0, 400)), 405, ['+META_INIT=0']))
    out.append(('lut', 'lutlatch', nl, stims))
    return out


# ------------------------------------------------------------------------------------------------- MUXF7 / F8
def c_mux():
    out = []
    nl = NL()
    d0, d1, s = nl.ch(100), nl.ch(101), nl.ch(102)
    o = nl.mux(d0, d1, s, [300, 310, 290], T=(97, 98, 155))
    nl.obuf(o, 10)
    stims = lut_fn_stims([100, 101, 102], [97, 98, 155], [300, 310, 290], '')
    st = St(); t = 1000                       # x select with equal / unequal data (Kleene)
    for v0, v1 in ((0, 0), (1, 1), (0, 1), (1, 0), (X, 1), (Z, Z)):
        st.s(t, 100, v0); st.s(t, 101, v1); st.s(t + 500, 102, X); st.s(t + 1500, 102, 1); st.s(t + 2500, 102, Z); st.s(t + 3500, 102, 0); t += 5000
    stims.append(('xsel', st.ev, t // 1000 + 3, []))
    out.append(('mux', 'selmux', nl, stims))
    # F7 / F8 as on a slice: 4 LUTs -> 2 F7 -> 1 F8 (selects from channels)
    nl = NL()
    ins = [nl.ch(100 + j) for j in range(6)]
    sel = [nl.ch(106), nl.ch(107), nl.ch(108)]
    rng = random.Random(3)
    L = [nl.lut(rng.getrandbits(64), ins, [200 + 7 * j for j in range(6)], T=[60 + j + 5 * k for j in range(6)], seed=k + 1) for k in range(4)]
    f7a = nl.mux(L[0], L[1], sel[0], [0, 0, 400], T=(97, 104, 155))
    f7b = nl.mux(L[2], L[3], sel[1], [0, 1, 410], T=(110, 98, 166))
    f8 = nl.mux(f7a, f7b, sel[2], [0, 0, 420], T=(120, 121, 180))
    nl.obuf(f8, 10)
    chans = list(range(100, 109))
    stims = []
    for seed in range(4):
        r = random.Random(2000 + seed)
        stims.append(('rand%d' % seed, rand_events(r, chans, 0, 300000, 3000, pmx=0.03, gap=(0, 150)), 305, []))
    stims.append(('train', train(random.Random(31), chans, 1000, 60000), 62, []))
    out.append(('mux', 'f7f8', nl, stims))
    return out


# ------------------------------------------------------------------------------------------------- CARRY4
C4_ARCS = sorted(['TCINCO0', 'TCINCO1', 'TCINCO2', 'TCINCO3', 'TCINO0', 'TCINO1', 'TCINO2', 'TCINO3', 'TCYINITCO0', 'TCYINITCO1',
                  'TCYINITCO2', 'TCYINITCO3', 'TCYINITO0', 'TCYINITO1', 'TCYINITO2', 'TCYINITO3', 'TDI0CO0', 'TDI0CO1', 'TDI0CO2',
                  'TDI0CO3', 'TDI0O1', 'TDI0O2', 'TDI0O3', 'TDI1CO1', 'TDI1CO2', 'TDI1CO3', 'TDI1O2', 'TDI1O3', 'TDI2CO2', 'TDI2CO3',
                  'TDI2O3', 'TDI3CO3', 'TS0CO0', 'TS0CO1', 'TS0CO2', 'TS0CO3', 'TS0O0', 'TS0O1', 'TS0O2', 'TS0O3', 'TS1CO1', 'TS1CO2',
                  'TS1CO3', 'TS1O1', 'TS1O2', 'TS1O3', 'TS2CO2', 'TS2CO3', 'TS2O2', 'TS2O3', 'TS3CO3', 'TS3O3'])
C4_IN = ['CIN', 'CYINIT', 'DI0', 'DI1', 'DI2', 'DI3', 'S0', 'S1', 'S2', 'S3']


def c4_stims(chan, tag, plus=()):
    """chan: pin -> channel.  Each input toggled alone with the others set so that it reaches every output it can
    (S=1 propagates the carry; DI matters where S=0), then pulses around each of its arcs, then random runs"""
    stims = []
    st = St(); t = 1000
    def setall(vals):
        for p, v in vals.items():
            if p in chan:
                st.s(t, chan[p], v)
    for p in C4_IN:
        if p not in chan:
            continue
        for ctx in ({'S0': 1, 'S1': 1, 'S2': 1, 'S3': 1}, {'S0': 0, 'S1': 1, 'S2': 0, 'S3': 1}, {'S0': 0, 'S1': 0, 'S2': 0, 'S3': 0}):
            base = {q: 0 for q in C4_IN}; base.update(ctx)
            if p in base: base[p] = 0
            setall(base); t += 3000
            for w in (0, 1, 2, 100, 157, 158, 228, 300):
                st.pulse(t, chan[p], w, 1, 0); t += 2 * w + 2500
            st.pulse(t, chan[p], 400, X, 0); t += 3000
    stims.append((tag + 'walk', st.ev, t // 1000 + 3, list(plus)))
    chans = sorted(chan.values())
    for seed in range(4):
        r = random.Random(3000 + seed)
        stims.append((tag + 'rand%d' % seed, rand_events(r, chans, 0, 300000, 3000, pmx=0.03, gap=(0, 150)), 305, list(plus)))
    stims.append((tag + 'train', train(random.Random(41), chans, 1000, 60000), 62, list(plus)))
    return stims


def c_carry():
    out = []
    arcs = {a: 101 + 3 * i for i, a in enumerate(C4_ARCS)}     # all 52 distinct: a wrong arc stride shows
    # (1) every input from a channel, every output used
    nl = NL()
    chan = {p: 100 + j for j, p in enumerate(C4_IN)}
    res = nl.carry4({p: nl.ch(c) for p, c in chan.items()}, {p: 200 + 11 * j for j, p in enumerate(C4_IN)}, arcs=arcs)
    for o in ('O3', 'CO3'):
        nl.obuf(res[o], 5)
    out.append(('carry4', 'c4_all', nl, c4_stims(chan, '')))
    # (2) CYINIT tied to GND via an ICBUF, CIN from a channel; only CO3 and O1 used; default arcs (no parameters)
    nl = NL()
    chan2 = {p: 100 + j for j, p in enumerate(C4_IN) if p != 'CYINIT'}
    ins = {p: nl.ch(c) for p, c in chan2.items()}; ins['CYINIT'] = nl.ngnd
    res = nl.carry4(ins, 150, arcs=None, outs=('O1', 'CO3'))
    out.append(('carry4', 'c4_partial_default', nl, c4_stims(chan2, '')))
    # (3) a chain: CO3 -> ICBUF -> CIN of a second CARRY4 (as on a route), CIN of the first from the CYINIT constant
    nl = NL()
    chan3 = {p: 100 + j for j, p in enumerate(C4_IN) if p not in ('CIN',)}
    i1 = {p: nl.ch(c) for p, c in chan3.items()}
    r1 = nl.carry4(i1, 120, arcs=arcs)
    i2 = {p: nl.ch(c) for p, c in chan3.items() if p not in ('CYINIT',)}; i2['CIN'] = r1['CO3']
    r2 = nl.carry4(i2, 0, arcs={a: v + 1 for a, v in arcs.items()})
    out.append(('carry4', 'c4_chain', nl, c4_stims(chan3, '')))
    return out


# ------------------------------------------------------------------------------------------------- FF
def ff_stims(ck, d, ce, sr, tsu, thd, tag, plus=(), period=2000, async_=0):
    """CK period `period`; per cycle the D (then CE, then SR) edge walks 1 ps across [-tsu-4, thd+4] around the edge as
    the FF's copies see it (CK copy +1, D/CE/SR copies +0: the ICBUFs are equal); then runt clock pulses (high and
    low) across the minimum-pulse band; then random runs"""
    stims = []
    st = St(); t = 1000
    st.s(t, ce, 1); st.s(t, sr, 0); st.s(t, d, 0); st.s(t, ck, 0); t += period
    v = 0
    for pin, base in ((d, None), (ce, 1), (sr, 0)):
        for off in range(-tsu - 4, thd + 5):
            te = t + period // 2                       # rising CK at te
            st.s(te - period // 2, ck, 0)
            st.s(te, ck, 1)
            if pin == d:
                v ^= 1; st.s(te + off - 1, d, v)       # the D copy lands 1 ps before CK's: off = D - CK at the node
            else:
                st.s(t, d, v ^ 1)
                st.s(te + off - 1, pin, 1 - base); st.s(te + period // 2 + 200, pin, base)
                v ^= 1
            t += period
        st.s(t, ck, 0); t += period
    for w in range(30, 112):                            # high runts
        st.s(t, d, (w & 1)); st.s(t + 400, ck, 1); st.s(t + 400 + w, ck, 0); t += period
    for w in range(30, 112):                            # low runts before a rise
        st.s(t, ck, 1); st.s(t + 600, d, (w & 1)); st.s(t + 900, ck, 0); st.s(t + 900 + w, ck, 1); t += period
        st.s(t, ck, 0); t += period
    for xv in (X, Z):                                   # x clock edges and x inputs
        st.s(t, ck, xv); t += 1000; st.s(t, ck, 1); t += 1000; st.s(t, ck, 0); t += 1000
        st.s(t, d, xv); st.s(t + 500, ck, 1); t += 1000; st.s(t, ck, 0); st.s(t + 200, d, 0); t += 1000
        st.s(t, sr, xv); t += 500; st.s(t, ck, 1); t += 1000; st.s(t, ck, 0); st.s(t, sr, 0); t += 1000
        st.s(t, ce, xv); st.s(t + 300, d, 1); st.s(t + 600, ck, 1); t += 1000; st.s(t, ck, 0); st.s(t, ce, 1); t += 1000
    stims.append((tag + 'walk', st.ev, t // 1000 + 3, list(plus)))
    for seed in range(3):
        r = random.Random(4000 + seed)
        ev = rand_events(r, [d, ce, sr], 0, 400000, 3000, pmx=0.02, gap=(0, 300))
        tt = 0
        while tt < 400000:                              # a jittered clock under the random data
            tt += r.randint(300, 2500); ev.append((tt, ck, 1)); tt += r.randint(40, 1500); ev.append((tt, ck, 0))
        stims.append((tag + 'rand%d' % seed, ev, 405, list(plus) + ['+META_SEED=%d' % seed]))
    return stims


def c_ff():
    out = []
    for name, init, srval, async_ in (('fdre', 0, 0, 0), ('fdse', 1, 1, 0), ('fdce', 0, 0, 1), ('fdpe', 1, 1, 1)):
        for tsu, thd in ((109, 262), (None, None)):
            nl = NL()
            ck, d, ce, sr = nl.ch(100), nl.ch(101), nl.ch(102), nl.ch(103)
            q = nl.ff(ck, d, ce, sr, 500, init=init, srval=srval, async_=async_, tckq=190, tsu=tsu, thd=thd, seed=7)
            nl.lut(0x6666666666666666, [q, d, None, None, None, None], [100, 600], seed=2)
            nl.obuf(q, 20)
            a, b = (tsu or 25), (thd or 25)
            stims = ff_stims(100, 101, 102, 103, a, b, '', async_=async_)
            stims += ff_stims(100, 101, 102, 103, a, b, 'p_', plus=['+META_SEED=3', '+META_TAU_FF=200', '+META_FFW=80', '+FF_MPW=95', '+FF_MPW_WIN=60'], async_=async_)[:1]
            stims += ff_stims(100, 101, 102, 103, a, b, 'off_', plus=['+FF_MPW=0'], async_=async_)[:1]
            out.append(('ff', '%s_%s' % (name, 'sdf' if tsu else 'dflt'), nl, stims))
    return out


# ------------------------------------------------------------------------------------------------- latch
def c_lat():
    out = []
    for name, ghigh, init, srval in (('ldce_g1', 1, 0, 0), ('ldpe_g0', 0, 1, 1)):
        nl = NL()
        ck, d, ce, sr = nl.ch(100), nl.ch(101), nl.ch(102), nl.ch(103)
        q = nl.lat(ck, d, ce, sr, [400, 380, 350, 330], init=init, srval=srval, ghigh=ghigh, tckq=181)
        nl.lut(0x6666666666666666, [q, d, None, None, None, None], [100, 600], seed=2)
        nl.obuf(q, 20)
        ck, d, ce, sr = 100, 101, 102, 103             # the stimulus channels of those nets
        op, cl = ghigh, 1 - ghigh
        st = St(); t = 1000
        st.s(t, ce, 1); st.s(t, sr, 0); st.s(t, ck, cl); st.s(t, d, 0); t += 2000
        for off in range(-25, 26):                      # D moves `off` ps from the gate closing (at the node)
            st.s(t, ck, op); st.s(t + 500, d, 1); st.s(t + 1000, ck, cl); st.s(t + 1000 + off + 20, d, 0); t += 2500
            st.s(t, ck, op); st.s(t + 500, d, 0); st.s(t + 1000, ck, cl); st.s(t + 1000 + off + 20, d, 1); t += 2500
        for w in (0, 1, 2, 179, 180, 181, 182, 400):    # D pulses while open, gate pulses
            st.s(t, ck, op); st.pulse(t + 300, d, w, 1, 0); st.s(t + 1500, ck, cl); t += 2500
            st.pulse(t, ck, w, op, cl); t += 2500
        for xv in (X, Z):
            st.s(t, ck, xv); t += 1000; st.s(t, ck, cl); t += 1000
            st.s(t, ce, xv); t += 1000; st.s(t, ck, op); t += 1000; st.s(t, ce, 1); st.s(t, ck, cl); t += 1000
            st.s(t, sr, xv); t += 1000; st.s(t, sr, 1); t += 1000; st.s(t, sr, 0); t += 1000
            st.s(t, ck, op); st.s(t, d, xv); t += 1000; st.s(t, ck, cl); t += 1000
        stims = [('walk', st.ev, t // 1000 + 3, [])]
        for seed in range(3):
            r = random.Random(5000 + seed)
            stims.append(('rand%d' % seed, rand_events(r, [100, 101, 102, 103], 0, 300000, 3000, pmx=0.03, gap=(0, 200)), 305, []))
        stims.append(('train', train(random.Random(51), [100, 101, 102, 103], 1000, 60000), 62, []))
        out.append(('latch', name, nl, stims))
    return out


# ------------------------------------------------------------------------------------------------- RAMB18E1 port A
RAM_D = dict(TCLK_DO=1800, TCLK_DOP=1700, TSU_ADDR=566, THD_ADDR=300, TSU_DI=400, THD_DI=250, TSU_WE=500, THD_WE=200,
             TSU_EN=450, THD_EN=220, TSU_RST=380, THD_RST=260)


def ram_net(nl, chans, params, ic=150, stagger=True):
    """chans: dict pin -> source net; returns the 18 output nets"""
    outs = ['DOADO%d' % i for i in range(16)] + ['DOPADOP0', 'DOPADOP1']
    on = {o: nl.n() for o in outs}
    ps = ', '.join('.%s(%s)' % kv for kv in params)
    pt = ', '.join('.%s(%s)' % (p, nl.ic(s, ic + (k % 7 if stagger else 0))) for k, (p, s) in enumerate(chans.items()))
    pt += ', ' + ', '.join('.%s(%s)' % (o, on[o]) for o in outs)
    nl.raw('  RAMB18E1_RAMB18E1 #(%s) %s (%s);' % (ps, nl.name(), pt))
    return on


def c_ram():
    out = []
    pins = ['CLKARDCLK', 'ENARDEN', 'RSTRAMARSTRAM'] + ['WEA%d' % i for i in range(4)] + ['ADDRARDADDR%d' % i for i in range(14)] + \
        ['DIADI%d' % i for i in range(16)] + ['DIPADIP0', 'DIPADIP1']
    CH = {p: 4 + k for k, p in enumerate(pins)}         # channels 4.. (FCLKCLK0..3 left to the BUFG)
    nl = NL()
    params = [(k, v) for k, v in RAM_D.items()] + [('INIT_A', "18'h2a5a5"), ('SRVAL_A', "18'h15a5a")]
    on = ram_net(nl, {p: nl.ch(c) for p, c in CH.items()}, params)
    nl.obuf(on['DOADO0'], 30)
    def word(st, t, base, val, nbits):
        for i in range(nbits):
            st.s(t, CH[base + str(i)], (val >> i) & 1)
    stims = []
    st = St(); t = 1000
    st.s(t, CH['CLKARDCLK'], 0); st.s(t, CH['ENARDEN'], 1); st.s(t, CH['RSTRAMARSTRAM'], 0)
    word(st, t, 'WEA', 0, 4); word(st, t, 'ADDRARDADDR', 0, 14); word(st, t, 'DIADI', 0, 16); word(st, t, 'DIPADIP', 0, 2)
    t += 3000
    rng = random.Random(8)
    for k in range(16):                                   # clean writes then reads
        word(st, t, 'ADDRARDADDR', (k * 37 % 1024) << 4 | (k & 15), 14); word(st, t, 'DIADI', rng.getrandbits(16), 16)
        word(st, t, 'DIPADIP', k & 3, 2); word(st, t, 'WEA', 15, 4); st.s(t + 1000, CH['CLKARDCLK'], 1); st.s(t + 2500, CH['CLKARDCLK'], 0); t += 4000
    word(st, t, 'WEA', 0, 4)
    for k in range(16):
        word(st, t, 'ADDRARDADDR', (k * 37 % 1024) << 4, 14); st.s(t + 1000, CH['CLKARDCLK'], 1); st.s(t + 2500, CH['CLKARDCLK'], 0); t += 4000
    # each class's edge walks across its setup and hold windows (1 ps steps near the bounds)
    for cls, tsu, thd in (('ADDRARDADDR5', 566, 300), ('DIADI3', 400, 250), ('WEA1', 500, 200), ('ENARDEN', 450, 220),
                          ('RSTRAMARSTRAM', 380, 260)):
        for off in sorted(set(list(range(-tsu - 3, -tsu + 4)) + list(range(thd - 3, thd + 4)) + [0, -1, 1, -200, 100])):
            ce = t + 1500
            if cls == 'DIADI3':
                word(st, t, 'WEA', 15, 4)
            else:
                word(st, t, 'WEA', 0, 4)
            cur = 1 if cls == 'ENARDEN' else 0
            st.s(t, CH[cls], cur)
            st.s(ce, CH['CLKARDCLK'], 1); st.s(ce + off, CH[cls], 1 - cur); st.s(ce + 1500, CH['CLKARDCLK'], 0)
            st.s(ce + 2000, CH[cls], cur)
            t += 4500
        word(st, t, 'WEA', 0, 4); t += 1000
    for xv in (X, Z):                                     # x clock, x address, partial write enable, x enable / reset
        st.s(t, CH['CLKARDCLK'], xv); t += 2000; st.s(t, CH['CLKARDCLK'], 1); t += 2000; st.s(t, CH['CLKARDCLK'], 0); t += 2000
        st.s(t, CH['ADDRARDADDR7'], xv); st.s(t + 1000, CH['CLKARDCLK'], 1); t += 2500; st.s(t, CH['CLKARDCLK'], 0); st.s(t, CH['ADDRARDADDR7'], 0); t += 2000
        word(st, t, 'WEA', 3, 4); st.s(t + 1000, CH['CLKARDCLK'], 1); t += 2500; st.s(t, CH['CLKARDCLK'], 0); word(st, t, 'WEA', 0, 4); t += 2000
        st.s(t, CH['ENARDEN'], xv); st.s(t + 1000, CH['CLKARDCLK'], 1); t += 2500; st.s(t, CH['CLKARDCLK'], 0); st.s(t, CH['ENARDEN'], 1); t += 2000
        st.s(t, CH['RSTRAMARSTRAM'], xv); st.s(t + 1000, CH['CLKARDCLK'], 1); t += 2500; st.s(t, CH['CLKARDCLK'], 0); st.s(t, CH['RSTRAMARSTRAM'], 0); t += 2000
    st.s(t, CH['RSTRAMARSTRAM'], 1); st.s(t + 1000, CH['CLKARDCLK'], 1); t += 2500; st.s(t, CH['CLKARDCLK'], 0); st.s(t, CH['RSTRAMARSTRAM'], 0); t += 2000
    stims.append(('walk', st.ev, t // 1000 + 4, []))
    chans = sorted(CH.values())
    for seed in range(3):
        r = random.Random(6000 + seed)
        ev = rand_events(r, [c for c in chans if c != CH['CLKARDCLK']], 0, 300000, 2500, pmx=0.01, gap=(0, 250))
        tt = 0
        while tt < 300000:
            tt += r.randint(200, 3000); ev.append((tt, CH['CLKARDCLK'], 1)); tt += r.randint(100, 2000); ev.append((tt, CH['CLKARDCLK'], 0))
        stims.append(('rand%d' % seed, ev, 305, []))
    out.append(('ramb18', 'ramb18_a', nl, stims))
    # refused: PORTB = 1
    nl2 = NL()
    ram_net(nl2, {p: nl2.ch(c) for p, c in list(CH.items())[:5]}, params + [('PORTB', 1)])
    out.append(('ramb18', 'ramb18_portb_refused', nl2, [('none', [], 3, [])]))
    return out


# ------------------------------------------------------------------------------------------------- DSP48E1
DSP_GR = [('A', 30), ('ACIN', 30), ('B', 18), ('C', 48), ('PCIN', 48), ('OPMODE', 7), ('ALUMODE', 4), ('CARRYINSEL', 3), ('CARRYIN', 1)]
DSP_T = dict(TA_ACOUT=335, TA_P=1354, TA_PCOUT=1416, TALUMODE_ACOUT=2290, TALUMODE_P=797, TALUMODE_PCOUT=858, TB_ACOUT=3850,
             TB_P=1282, TB_PCOUT=1344, TC_ACOUT=2020, TC_P=657, TC_PCOUT=719, TCARRYIN_ACOUT=1610, TCARRYIN_P=597,
             TCARRYIN_PCOUT=660, TCARRYINSEL_ACOUT=2110, TCARRYINSEL_P=729, TCARRYINSEL_PCOUT=790, TOPMODE_ACOUT=2520,
             TOPMODE_P=872, TOPMODE_PCOUT=935, TACIN_ACOUT=301, TACIN_P=1290, TACIN_PCOUT=1350, TPCIN_P=500, TPCIN_PCOUT=561)


def dsp_cell(nl, zmux, acasc, a_src, b_src, acin_src=None, pcin_src=None, extra=(), dshift=0):
    outs = {}
    for g, w in (('P', 48), ('PCOUT', 48), ('ACOUT', 30)):
        outs[g] = [nl.n() for _ in range(w)]
    params = [('ZMUX', zmux), ('ACASC', acasc)] + [(k, v + dshift) for k, v in sorted(DSP_T.items())] + list(extra)
    pt = []
    for g, w in DSP_GR:
        for i in range(w):
            p = '%s%d' % (g, i) if w > 1 or g not in ('CARRYIN',) else g
            if g == 'A':
                s = nl.ic(a_src[i], 300 + 3 * i) if not acasc else "1'b0"
                if acasc: s = nl.ic(nl.ngnd, 300)
            elif g == 'ACIN':
                s = nl.ic(acin_src[i], 40 + i) if acasc else "1'b0"
            elif g == 'B':
                s = nl.ic(b_src[i], 310 + 5 * i)
            elif g == 'PCIN':
                s = nl.ic(pcin_src[i], 20 + i % 5) if zmux in (1, 5) else "1'b0"
            else:
                s = nl.ic(nl.ngnd, 200)
            pt.append('.%s(%s)' % (p, s))
    for g in ('P', 'PCOUT', 'ACOUT'):
        for i, n in enumerate(outs[g]):
            pt.append('.%s%d(%s)' % (g, i, n))
    nl.raw('  DSP48E1_DSP48E1 #(%s) %s (%s);' % (', '.join('.%s(%s)' % kv for kv in params), nl.name(), ', '.join(pt)))
    return outs


def c_dsp():
    out = []
    nl = NL()
    A = [nl.ch(4 + i) for i in range(30)]
    B = [nl.ch(34 + i) for i in range(18)]
    d1 = dsp_cell(nl, 0, 0, A, B)
    d2 = dsp_cell(nl, 5, 1, None, B, acin_src=d1['ACOUT'], pcin_src=d1['PCOUT'], dshift=7)
    d3 = dsp_cell(nl, 1, 0, A, B, pcin_src=d2['PCOUT'], dshift=-5)
    nl.obuf(d3['P'][47], 10)
    chA = list(range(4, 34)); chB = list(range(34, 52))
    stims = []
    for seed in range(3):
        r = random.Random(7000 + seed)
        st = St(); t = 1000
        for c in chA + chB:
            st.s(t, c, 0)
        t += 6000
        for k in range(120):
            a, b = r.getrandbits(30), r.getrandbits(18)
            mode = k % 4
            for i, c in enumerate(chA):
                dt = 0 if mode == 0 else (i if mode == 1 else r.randint(0, 40) if mode == 2 else r.randint(0, 3000))
                st.s(t + dt, c, (a >> i) & 1)
            for i, c in enumerate(chB):
                dt = 0 if mode == 0 else (30 - i if mode == 1 else r.randint(0, 40) if mode == 2 else r.randint(0, 3000))
                st.s(t + dt, c, (b >> i) & 1)
            if k % 17 == 5:
                st.s(t + 10, chA[r.randrange(30)], X)
            t += 7000 if mode != 3 else 2000
        stims.append(('rand%d' % seed, st.ev, t // 1000 + 8, []))
    out.append(('dsp48e1', 'dsp_chain_z0_z5acasc_z1', nl, stims))
    for nm, extra in (('dsp_zmux3_refused', [('ZMUX', 3)]), ('dsp_preg_refused', [('PREG', 1)])):
        nl2 = NL()
        A2 = [nl2.ch(4 + i) for i in range(30)]; B2 = [nl2.ch(34 + i) for i in range(18)]
        if extra[0][0] == 'ZMUX':
            dsp_cell(nl2, 3, 0, A2, B2, pcin_src=None)
        else:
            dsp_cell(nl2, 0, 0, A2, B2, extra=extra)
        out.append(('dsp48e1', nm, nl2, [('none', [], 3, [])]))
    return out


# ------------------------------------------------------------------------------------------------- buffers, constants
def c_buf():
    out = []
    nl = NL(bufg_d=43)
    nl.bufg_in = nl.ic(nl.ch(0), 250)
    q = nl.ff(nl.nclk, nl.ch(101), nl.nvcc, nl.ngnd, [80, 300, 0, 2683], tckq=190, tsu=109, thd=262, seed=4)
    nl.lut(0xaaaaaaaaaaaaaaaa, [nl.nclk, None, None, None, None, None], 60)
    nl.obuf(nl.nclk, 0)
    nl.obuf(q, 5)
    nl.lut(0x8888888888888888, [nl.nvcc, nl.ngnd, None, None, None, None], [0, 0])
    st = St(); t = 500
    st.s(t, 101, 0)
    for w in widths(43, 250, 293) + [30, 31, 29]:
        st.pulse(t, 0, w, 1, 0); st.s(t + 120, 101, (w & 1)); t += 2 * w + 2000
    for rep in range(200):                          # a clock with a jittered period, D toggling
        st.s(t, 0, 1); st.s(t + 700 + rep % 13, 0, 0); st.s(t + 300 + (rep * 7) % 500, 101, rep & 1); t += 1500 + (rep * 37) % 400
    st.s(t, 0, X); st.s(t + 500, 0, 1); st.s(t + 1000, 0, Z); st.s(t + 1500, 0, 0); t += 3000
    st0 = St(); st0.s(0, 0, 0); st0.s(0, 101, 1); st0.s(1, 0, 1)
    out.append(('buf_const', 'bufg_obuf_const', nl, [('walk', st.ev, t // 1000 + 3, []), ('time0', st0.ev, 6, []), ('none', [], 6, [])]))
    return out


# ------------------------------------------------------------------------------------------------- mixed storm / random
def rand_mixed(seed, nin=8, nlut=24, ncel=4, nmux=3, nc4=1, nff=3, nlat=2):
    """a random mixed netlist: LUT DAG + C-elements (feedback LUTs) + muxes + a carry + FFs + latches, ICBUF delays
    20-900 ps; every net observable through the trace"""
    r = random.Random(seed)
    nl = NL()
    srcs = [nl.ch(100 + k) for k in range(nin)]
    pool = list(srcs)
    maj = sum(1 << i for i in range(64) if sum((i >> k) & 1 for k in range(3)) >= 2)
    for k in range(nlut):
        pins = [r.choice(pool) if r.random() < 0.8 else None for _ in range(6)]
        if all(p is None for p in pins): pins[0] = r.choice(pool)
        T = [r.randint(1, 140) for _ in range(6)]
        pool.append(nl.lut(r.getrandbits(64), pins, [r.randint(20, 900) for _ in range(6)], T=T, seed=k + 1,
                           ouse=r.choice((6, 6, 6, 5))))
    for k in range(ncel):
        a, b = r.choice(pool), r.choice(pool)
        T3 = r.randint(55, 80); fbic = r.randint(150, 600)
        pool.append(nl.lut(maj, [a, b, None, None, None, None], [r.randint(20, 900), r.randint(20, 900)], T=[r.randint(55, 80), r.randint(55, 80), T3, None, None, None],
                           seed=100 + k, meta=1, tloop=fbic + T3, fb=4, fbic=fbic))
    for k in range(nmux):
        pool.append(nl.mux(r.choice(pool), r.choice(pool), r.choice(pool), [r.randint(0, 500) for _ in range(3)],
                           T=(r.randint(90, 130), r.randint(90, 130), r.randint(150, 280))))
    for k in range(nc4):
        ins = {p: r.choice(pool) for p in C4_IN}
        res = nl.carry4(ins, {p: r.randint(20, 600) for p in C4_IN}, arcs={a: r.randint(60, 600) for a in C4_ARCS})
        pool += [res['O2'], res['CO3']]
    for k in range(nff):
        pool.append(nl.ff(r.choice(pool), r.choice(pool), r.choice(pool + [nl.nvcc]), r.choice(pool + [nl.ngnd]),
                          [r.randint(20, 900) for _ in range(4)], init=k & 1, srval=k & 1, async_=r.randint(0, 1),
                          tckq=r.randint(150, 250), tsu=r.choice((None, r.randint(50, 150))), thd=r.choice((None, r.randint(50, 300))), seed=200 + k))
    for k in range(nlat):
        pool.append(nl.lat(r.choice(pool), r.choice(pool), r.choice(pool + [nl.nvcc]), r.choice(pool + [nl.ngnd]),
                           [r.randint(20, 900) for _ in range(4)], init=k & 1, ghigh=r.randint(0, 1), tckq=r.randint(150, 250)))
    for k in range(4):       # a second layer reading the sequential outputs
        pool.append(nl.lut(r.getrandbits(64), [r.choice(pool[-12:]) for _ in range(6)], [r.randint(20, 900) for _ in range(6)], T=[r.randint(1, 140) for _ in range(6)], seed=300 + k))
    return nl, [100 + k for k in range(nin)]


def c_mixed(nnet=6):
    out = []
    for s in range(nnet):
        nl, chans = rand_mixed(s)
        r = random.Random(9000 + s)
        stims = []
        for k in range(3):
            stims.append(('rand%d' % k, rand_events(r, chans, 0, 1000000, 6000, pmx=0.01, gap=(0, 400)), 1005, ['+META_SEED=%d' % k]))
        stims.append(('storm', train(r, chans, 1000, 100000, spacing=(1, 30)), 102, ['+META_SEED=9']))
        stims.append(('storm_x', train(r, chans, 1000, 50000, spacing=(1, 30)) + [(60000, chans[0], X), (70000, chans[0], 1)], 102, ['+META_X=1']))
        out.append(('mixed', 'mixed%d' % s, nl, stims))
    return out


def c_zpins():
    """pins left unconnected (z) on a MUX and a CARRY4: not on any route checked (every pin connected there)"""
    out = []
    nl = NL()
    o = nl.mux(nl.ch(100), None, nl.ch(102), [300, 0, 290], T=(97, 98, 155))
    st = St(); st.s(1000, 100, 0); st.s(1000, 102, 0); st.s(3000, 102, 1); st.s(5000, 102, X); st.s(7000, 100, 3); st.s(9000, 102, 0)
    out.append(('zpins', 'mux_d1_open', nl, [('walk', st.ev, 12, [])]))
    nl = NL()
    ins = {p: nl.ch(100 + j) for j, p in enumerate(C4_IN) if p in ('CIN', 'S0', 'S1', 'S2', 'S3')}
    nl.carry4(ins, 150, arcs=None)
    st = St(); t = 1000
    for p in ('CIN', 'S0', 'S1', 'S2', 'S3'):
        st.s(t, 100 + C4_IN.index(p), 0)
    t += 2000
    for k in range(4):
        st.s(t, 106 + k, 1); t += 2000
    st.s(t, 100, 1); t += 2000
    out.append(('zpins', 'c4_di_open', nl, [('walk', st.ev, t // 1000 + 2, [])]))
    return out


def c_order():
    """an ordering probe: one stimulus edge reaches a LUT (T=124) and a latch held open (TCKQ=124) through equal ICBUFs,
    so the LUT's 1 ps sampler and the latch's #1 evaluation fire in the same picosecond, in the order their pin copies
    were scheduled; their outputs reach a RAMB18's ADDR and CLK pins through equal ICBUFs, so the RAM sees an address
    change and a clock edge in one time step, in that same order: SETUP VIOLATION if the address thread runs first,
    HOLD if the clock's does.  A swapped queue order anywhere on the way shows in the printed lines and in DO."""
    out = []
    for name, lut_first in (('probe_lut_first', 1), ('probe_lat_first', 0)):
        nl = NL()
        s = nl.ch(100)
        g, ce, sr = nl.ch(101), nl.ch(102), nl.ch(103)
        def mklut():
            return nl.lut(0xaaaaaaaaaaaaaaaa, [s, None, None, None, None, None], 100, T=[124, None, None, None, None, None], seed=5)
        def mklat():
            return nl.lat(g, s, ce, sr, [50, 100, 50, 50], tckq=124)
        if lut_first:
            lo = mklut(); lq = mklat()
        else:
            lq = mklat(); lo = mklut()
        CH = {'ENARDEN': 104, 'RSTRAMARSTRAM': 105, 'WEA0': 106}
        pins = {'CLKARDCLK': lq, 'ADDRARDADDR4': lo, 'ENARDEN': nl.ch(104), 'RSTRAMARSTRAM': nl.ch(105), 'WEA0': nl.ch(106)}
        on = ram_net(nl, pins, [(k, v) for k, v in RAM_D.items()] + [('INIT_A', "18'h00001")], ic=500, stagger=False)
        st = St(); t = 1000
        st.s(t, 101, 1); st.s(t, 102, 1); st.s(t, 103, 0); st.s(t, 104, 1); st.s(t, 105, 0); st.s(t, 106, 0); st.s(t, 100, 0)
        t += 5000
        for k in range(6):
            st.s(t, 100, 1); t += 5000; st.s(t, 100, 0); t += 5000
        out.append(('order', name, nl, [('edges', st.ev, t // 1000 + 3, [])]))
    return out


ALL = dict(order=c_order, zpins=c_zpins, icbuf=c_icbuf, lut=c_lut, mux=c_mux, carry4=c_carry, ff=c_ff, latch=c_lat, ramb18=c_ram, dsp48e1=c_dsp,
           buf_const=c_buf, mixed=c_mixed)
