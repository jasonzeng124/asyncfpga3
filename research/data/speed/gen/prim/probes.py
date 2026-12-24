"""probes.py -- ordering micro-probes: two sources change in the same picosecond, and a RAMB18 reads one on CLKARDCLK
and the other on ADDRARDADDR4 through equal ICBUFs (SETUP VIOLATION ADDR: the address thread ran first; HOLD: the
clock's).  Each source kind is given the same arrival time: stimulus line, LUT (1 ps sampler + resolver thread), latch
(#1 evaluation), SELMUX2_1 (sampler), FF (token queue)."""
from mknet import NL
from cases import St, ram_net, RAM_D

KINDS = ('stim', 'lut', 'lat', 'mux', 'ff', 'c4', 'celem', 'bufg')
MAJ = sum(1 << i for i in range(64) if sum((i >> k) & 1 for k in range(3)) >= 2)


def source(nl, kind, chs, k):
    """a source that changes 1000 ps after its stimulus channel chs[k] changes (stim: the channel itself, moved by the
    stimulus file); returns (net, channel, offset)"""
    if kind == 'stim':
        return nl.ch(chs[k]), chs[k], 1000
    s = nl.ch(chs[k])
    if kind == 'lut':
        return nl.lut(0xaaaaaaaaaaaaaaaa, [s, None, None, None, None, None], 876, T=[124, None, None, None, None, None], seed=5 + k), chs[k], 0
    if kind == 'lat':
        return nl.lat(nl.nvcc, s, nl.nvcc, nl.ngnd, [0, 876, 0, 0], tckq=124), chs[k], 0
    if kind == 'mux':
        return nl.mux(s, s, nl.ngnd, [876, 876, 0], T=(124, 124, 124)), chs[k], 0
    if kind == 'ff':        # CK edge: the CK copy +1, Q at TCKQ - 1 after it: TCKQ = 124 gives the same 1000
        return nl.ff(s, nl.nvcc, nl.nvcc, nl.ngnd, [876, 0, 0, 0], tckq=124, tsu=10, thd=10, seed=3 + k), chs[k], 0
    if kind == 'c4':        # O0 = S0 ^ (CIN | CYINIT), CIN = CYINIT = 0
        return nl.carry4({'S0': s, 'CIN': nl.ngnd, 'CYINIT': nl.ngnd}, {'S0': 876, 'CIN': 0, 'CYINIT': 0}, arcs={'TS0O0': 124}, outs=('O0',))['O0'], chs[k], 0
    if kind == 'celem':     # maj(A1, A2, fb) with A1 = A2: the resolver's accepted edge
        return nl.lut(MAJ, [s, s, None, None, None, None], 876, T=[124, 124, 63, None, None, None], seed=9 + k, meta=1, tloop=300, fb=4, fbic=237), chs[k], 0
    if kind == 'bufg':      # the BUFG: transport I0 -> O (an NBA), TI0O 124 after its ICBUF
        nl.bufg_d = 124; nl.bufg_in = nl.ic(s, 876)
        return nl.nclk, chs[k], 0


def probe(kc, ka, first, det='addr'):
    """kc drives CLK, ka drives ADDR4; `first` = which is created first in the netlist ('c' or 'a')"""
    nl = NL()
    order = [('c', kc, 100), ('a', ka, 101)]
    if first == 'a':
        order.reverse()
    src = {}
    for role, kind, ch in order:
        src[role] = source(nl, kind, {100: 100, 101: 101}, ch)
    if det == 'addr':
        pins = {'CLKARDCLK': src['c'][0], 'ADDRARDADDR4': src['a'][0], 'ENARDEN': nl.ch(104), 'RSTRAMARSTRAM': nl.ch(105), 'WEA0': nl.ch(106)}
    else:                   # EN is behind an XOR functor like CLK: the detector without the RAM's own bias
        pins = {'CLKARDCLK': src['c'][0], 'ENARDEN': src['a'][0], 'ADDRARDADDR4': nl.ch(104), 'RSTRAMARSTRAM': nl.ch(105), 'WEA0': nl.ch(106)}
    ram_net(nl, pins, [(k, v) for k, v in RAM_D.items()], ic=500, stagger=False)
    st = St(); t = 1000
    st.s(t, 104, 1); st.s(t, 105, 0); st.s(t, 106, 0); st.s(t, 100, 0); st.s(t, 101, 0)
    t += 6000
    for k in range(4):
        v = (k + 1) & 1
        # both sources change at t + 1000; a stim source is written at that time, the others' channels at t
        lines = []
        for role in ('c', 'a'):
            net, ch, off = src[role]
            lines.append((t + off, ch, v))
        if k >= 2:
            lines.reverse()            # same-time stimulus lines in the other order
        for e in lines:
            st.s(*e)
        t += 6000
    return nl, st.ev, t // 1000 + 3
