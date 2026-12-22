#!/usr/bin/env python3
"""exps.py NAME... -- the T267 targeted cases (each a small netlist built with tgen.NL); prints one verdict line each
and writes cases/NAME/result.json.  `exps.py list` lists them."""
import sys, json, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from tgen import NL, case

E = {}
def exp(f):
    E[f.__name__] = f
    return f

def buf_init(k):          # LUT INIT: O = A_k (A1..A6 -> k = 1..6)
    return sum(1 << i for i in range(64) if (i >> (k - 1)) & 1)

@exp
def e2_partdepth():
    """two LUTs whose copies land in one NBA batch: X moves on A6 (root of the ?: tree, 5 .part levels in vvp),
    Y on A1 (leaf, none).  vvp wakes Y's sampler first, the generator in batch order."""
    nl = NL()
    f = nl.fclk
    x = nl.lut(buf_init(6), [None, None, None, None, None, (f, 100)], T=[124] * 6)
    y = nl.lut(buf_init(1), [(f, 100)], T=[124] * 6)
    # both outputs on to two more LUTs and an XOR of them at equal arrival
    z = nl.lut(0x6, [(x, 50), (y, 50)], T=[124, 124])
    return nl, '+FCLK_PS=2000 +TEND=20'

@exp
def e2b_partdepth_order():
    """as e2 with X's copy NBA scheduled before Y's (X's ICBUF shorter, its pin arc longer)"""
    nl = NL()
    f = nl.fclk
    x = nl.lut(buf_init(6), [None, None, None, None, None, (f, 90)], T=[None, None, None, None, None, 135])
    y = nl.lut(buf_init(1), [(f, 100)], T=[125])
    z = nl.lut(0x6, [(x, 50), (y, 50)], T=[124, 124])
    return nl, '+FCLK_PS=2000 +TEND=20'

def lutfn(fn):
    """64-bit INIT from a function of the 6 pin values (a1..a6)"""
    return sum(1 << i for i in range(64) if fn(*[(i >> k) & 1 for k in range(6)]))

def _xy_pair(nl, dx=90, dy=100, S=300, W=200):
    """X = A6 xor A5 (root pins: a deep .part chain in vvp), Y = A1 xor A2 (leaf pins); both pulse W ps from +S after
    each fclk edge (+1 sampler); X's copy NBAs are scheduled (dy - dx) ps before Y's into the same slots"""
    f = nl.fclk
    x = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a5 ^ a6), [None, None, None, None, (f, dx), (f, dx)],
               T=[None, None, None, None, S + W + 1 - dx, S + 1 - dx])
    y = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, dy), (f, dy)], T=[S + 1 - dy, S + W + 1 - dy])
    return x, y

@exp
def e2c_ram_order():
    """RAMB18 CLK from X, ADDR4 from Y (equal ICBUFs): vvp's order (Y first) gives a SETUP violation, the
    generator's (X first) a HOLD violation -- if the intra-step order differs"""
    nl = NL()
    x, y = _xy_pair(nl)
    c0, c1 = nl.const(0), nl.const(1)
    pt = {'CLKARDCLK': nl.ic(x, 50), 'ADDRARDADDR4': nl.ic(y, 50), 'ENARDEN': c1, 'RSTRAMARSTRAM': c0}
    for i in range(4):
        pt['WEA%d' % i] = c0
    for i in range(14):
        pt.setdefault('ADDRARDADDR%d' % i, c0)
    for i in range(4):
        pt['DOADO%d' % i] = nl.net()
    nl.raw('RAMB18E1_RAMB18E1', {'TCLK_DO': 500, 'TCLK_DOP': 500, 'TSU_ADDR': 20, 'THD_ADDR': 20}, pt, 'ram0')
    return nl, '+FCLK_PS=2000 +TEND=12'

@exp
def e2d_runt_order():
    """runt monitor on X and Y: both runt (200 ps) in the same ps; RUNT lines print in the samplers' order"""
    nl = NL()
    x, y = _xy_pair(nl)
    return nl, '+FCLK_PS=2000 +TEND=12', dict(rmon=([x, y], nl.ps_out('MAXIGP0ARESETN')))

@exp
def e2e_ram_order_ctl():
    """control for e2c: X on leaf pins too (A1/A2) -> both engines should agree"""
    nl = NL()
    f = nl.fclk
    S, W, dx, dy = 300, 200, 90, 100
    x = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, dx), (f, dx)], T=[S + 1 - dx, S + W + 1 - dx])
    y = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, dy), (f, dy)], T=[S + 1 - dy, S + W + 1 - dy])
    c0, c1 = nl.const(0), nl.const(1)
    pt = {'CLKARDCLK': nl.ic(x, 50), 'ADDRARDADDR4': nl.ic(y, 50), 'ENARDEN': c1, 'RSTRAMARSTRAM': c0}
    for i in range(4):
        pt['WEA%d' % i] = c0
    for i in range(14):
        pt.setdefault('ADDRARDADDR%d' % i, c0)
    for i in range(4):
        pt['DOADO%d' % i] = nl.net()
    nl.raw('RAMB18E1_RAMB18E1', {'TCLK_DO': 500, 'TCLK_DOP': 500, 'TSU_ADDR': 20, 'THD_ADDR': 20}, pt, 'ram0')
    return nl, '+FCLK_PS=2000 +TEND=12'

# ---------------------------------------------------------------- FF: clock vs data at every offset, runts, SR, CE
@exp
def e3a_ff_aperture():
    """FFs clocked by fclk (via ICBUF 200), D = fclk via ICBUF 200+k, k = -40..40: every rising edge has D moving
    k ps from CK -> setup / hold resolution draws (TSU 30 / THD 20, and the default aperture)"""
    nl = NL()
    f = nl.fclk
    qs = []
    for k in list(range(-40, 41, 1)):
        qs.append(nl.ff((f, 200), (f, 200 + k), tsu=30, thd=20, seed=1000 + k))
    for k in range(-30, 31, 3):
        qs.append(nl.ff((f, 200), (f, 200 + k), seed=2000 + k))
    return nl, '+FCLK_PS=2000 +TEND=60'

@exp
def e3a2_ff_aperture_seed7():
    """e3a with +META_SEED=7 +META_TAU_FF=200 +META_FFW=80"""
    nl, _ = E['e3a_ff_aperture']()
    return nl, '+FCLK_PS=2000 +TEND=60 +META_SEED=7 +META_TAU_FF=200 +META_FFW=80'

@exp
def e3b_ff_runt_clock():
    """CK = fclk@a xor fclk@a+w: high pulses of w = 5..140 ps on the clock pin (FF_MPW 70 / WMPW 40 law), D toggling"""
    nl = NL()
    f = nl.fclk
    for w in list(range(5, 141, 5)) + [49, 50, 51, 69, 70, 71, 89, 90, 91]:
        ck = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, 100), (f, 100 + w)], T=[124, 124])
        d = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: 1 - a1), [(f, 150)], T=[124])
        nl.ff((ck, 50), (d, 30), seed=3000 + w, tckq=99)
    return nl, '+FCLK_PS=3000 +TEND=60'

@exp
def e3b2_ff_runt_clock_mpw():
    """e3b with +FF_MPW=90 +FF_MPW_WIN=60 +META_SEED=3"""
    nl, _ = E['e3b_ff_runt_clock']()
    return nl, '+FCLK_PS=3000 +TEND=60 +FF_MPW=90 +FF_MPW_WIN=60 +META_SEED=3'

@exp
def e3c_ff_sr_ce():
    """ASYNC / sync SR pulses and CE moving near the clock, SRVAL 1, INIT 1, CE driven x at start"""
    nl = NL()
    f = nl.fclk
    rst = nl.ps_out('MAXIGP0ARESETN')
    for k in range(-30, 31, 6):
        sr = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 & (1 - a2)), [(f, 300 + k), (f, 330 + k)], T=[124, 124])
        ce = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, 260 + k), (rst, 20)], T=[124, 124])
        nl.ff((f, 400), (f, 380 + k), ce=(ce, 10), sr=(sr, 10), asyn=1, srval=1, init=1, seed=4000 + k)
        nl.ff((f, 400), (f, 380 + k), ce=(ce, 10), sr=(sr, 10), asyn=0, srval=0, init=0, seed=5000 + k)
    return nl, '+FCLK_PS=2000 +TEND=60'

@exp
def e3d_ff_same_step():
    """D pin changes exactly 1 ps after CK pin (its copy and the CK copy land in one step), and 0 / 2 ps"""
    nl = NL()
    f = nl.fclk
    for k in (-1, 0, 1, 2):
        nl.ff((f, 100), (f, 100 + k), tsu=5, thd=5, seed=6000 + k)
        nl.ff((f, 100), (f, 100 + k), tsu=1, thd=1, seed=6100 + k)
    return nl, '+FCLK_PS=2000 +TEND=40'

# ---------------------------------------------------------------- X / Z
@exp
def e5a_unconnected_pins():
    """unconnected data pins: MUX D0, CARRY4 DI0 / CIN, FF D, LAT D, LUT A3; an undriven net into a FF D and PS7 RDATA0"""
    nl = NL()
    f = nl.fclk
    m = nl.mux(None, (f, 100), (f, 150))                     # D0 unconnected: s0=0 passes D0
    c = nl.carry4({'S0': (f, 120), 'CYINIT': (f, 130)})       # DI0, CIN unconnected
    q1 = nl.ff((f, 200), None)                                # D unconnected
    l1 = nl.lat((f, 200), None)                               # D unconnected, open when CK high
    und = nl.net()                                            # a declared net nothing drives
    q2 = nl.ff((f, 200), (und, None))
    lu = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 | a3), [(f, 100)], T=[124])
    nl.ps_in('MAXIGP0RDATA0', und, None)
    nl.ps_in('MAXIGP0RDATA1', q1, 50)
    nl.ps_in('MAXIGP0RDATA2', m, 50)
    nl.ps_in('MAXIGP0RVALID', nl.ps_out('MAXIGP0ARVALID'), 50)
    nl.ps_in('MAXIGP0BVALID', nl.ps_out('MAXIGP0AWVALID'), 50)
    return nl, '+FCLK_PS=2000 +TEND=200'

@exp
def e5b_x_logic():
    """x propagation: LUT / MUX / CARRY4 / FF / LAT on nets that stay x until the reset releases (aresetn via a LUT
    with an x-select), CE x, SR x"""
    nl = NL()
    f = nl.fclk
    rst = nl.ps_out('MAXIGP0ARESETN')
    und = nl.net()
    xs = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 & a2), [(rst, 20), (f, 30)], T=[124, 124])   # x-free
    xx = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(und, 20), (f, 30)], T=[124, 124])   # always x
    m = nl.mux((f, 10), (xs, 10), (xx, 10))
    m2 = nl.mux((f, 10), (f, 10), (xx, 10))                  # x select, equal data -> defined
    c = nl.carry4({'S0': (xx, 5), 'S1': (f, 7), 'DI0': (f, 9), 'DI1': (xs, 11), 'CYINIT': (rst, 13), 'S2': (m, 3), 'DI2': (m2, 3)})
    q = nl.ff((f, 200), (xs, 10), ce=(xx, 5), sr=(c['CO1'], 5))
    q2 = nl.ff((m2, 200), (c['O2'], 10), ce=(rst, 5))
    l = nl.lat((xx, 30), (f, 10), ce=(rst, 5))
    l2 = nl.lat((f, 30), (c['CO2'], 10), sr=(xx, 5), init=1, srval=1)
    return nl, '+FCLK_PS=2000 +TEND=80'

# ---------------------------------------------------------------- time 0
@exp
def e6a_time0():
    """time-0 sources: LUT INIT constant (no pins), FF INIT 1, LAT INIT 1, PSEUDO_VCC/GND through D=0 / D=5 ICBUFs and
    straight into pins, a LUT pin straight on aresetn, a MUX / CARRY4 on constants"""
    nl = NL()
    f = nl.fclk
    c0, c1 = nl.const(0), nl.const(1)
    k1 = nl.lut(0xffffffffffffffff, [], T=[])
    k0 = nl.lut(0, [], T=[])
    q1 = nl.ff((f, 200), (k1, 10), init=1)
    q0 = nl.ff((f, 200), (k0, 0), init=1, srval=1, sr=(c0, 0))
    l1 = nl.lat((c0, 0), (f, 10), init=1)
    a = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2 ^ a3), [(c1, 0), (c1, None), (q1, 0)], T=[1, 124, 2])
    b = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 & a2), [(nl.ps_out('MAXIGP0ARESETN'), None), (l1, 3)], T=[124, 124])
    m = nl.mux((c0, 0), (c1, 0), (q0, 0), T=(1, 1, 1))
    c = nl.carry4({'CYINIT': (c1, 0), 'S0': (c0, 0), 'DI0': (c1, 0), 'S1': (c1, 5), 'DI1': (c0, 5)})
    d = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 | a2), [(c['CO0'], 0), (c['O1'], 0)], T=[1, 1])
    e = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(k1, 0), (m, 0)], T=[0, 0])
    nl.ff((f, 200), (e, 0), init=0)
    return nl, '+FCLK_PS=2000 +TEND=20'

# ---------------------------------------------------------------- LUT state nodes (FID_RESOLVE)
def celem(nl, a, b, loopD=150, tfb=200, ouse=6, tloop=None, seed=None, extra_pin=None):
    """C-element LUT: O = maj(A1, A2, A3), A3 = own output through an ICBUF (the feedback), META on"""
    o = nl.net()
    ins = [a, b, (o, loopD)] + ([extra_pin] if extra_pin else [])
    T = [124, 124, tfb] + ([110] if extra_pin else [])
    fn = (lambda a1, a2, a3, a4, a5, a6: (a1 & a2) | (a1 & a3) | (a2 & a3)) if not extra_pin else \
         (lambda a1, a2, a3, a4, a5, a6: ((a1 & a2) | (a1 & a3) | (a2 & a3)) ^ a4)
    init = lutfn(fn)
    if ouse == 5:
        init &= 0xffffffff
    nl.lut(init, ins, T=T if ouse == 6 else T, ouse=ouse, meta=1, tloop=tloop if tloop is not None else loopD + tfb,
           fb=0b000100, out=o, seed=seed)
    return o

@exp
def e4a_celem_runts():
    """C-elements whose two inputs get a common pulse of width w = 20..700 ps (TLOOP 350): runts rejected, metastable
    resolutions (both outcomes), clean edges; O6 and O5 variants"""
    nl = NL()
    f = nl.fclk
    for i, w in enumerate(list(range(20, 701, 20)) + [174, 175, 176, 199, 200, 201, 274, 275, 276, 349, 350, 351]):
        p = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 & (1 - a2)), [(f, 100), (f, 100 + w)], T=[124, 124])
        celem(nl, (p, 30), (p, 31 + (i % 3)), seed=100 + i)
        if i % 2 == 0:
            celem(nl, (p, 30), (p, 32), ouse=5, seed=300 + i)
    return nl, '+FCLK_PS=4000 +TEND=60'

@exp
def e4b_celem_seed5_x():
    """e4a with +META_SEED=5 +META_X=1 +META_TAU=300 +META_WIN=200"""
    nl, _ = E['e4a_celem_runts']()
    return nl, '+FCLK_PS=4000 +TEND=60 +META_SEED=5 +META_X=1 +META_TAU=300 +META_WIN=200'

@exp
def e4c_celem_init():
    """e4a with +META_INIT=1 +META_INIT_T=3000 (state nodes power up 1; x evaluations hold until 3 ns)"""
    nl, _ = E['e4a_celem_runts']()
    return nl, '+FCLK_PS=4000 +TEND=60 +META_INIT=1 +META_INIT_T=3000'

@exp
def e4d_celem_off_level():
    """e4a with +META_OFF=1 +FID_LEVEL_PS=3 (resolver off: plain transport loops)"""
    nl, _ = E['e4a_celem_runts']()
    return nl, '+FCLK_PS=4000 +TEND=30 +META_OFF=1 +FID_LEVEL_PS=3'

@exp
def e4e_celem_break():
    """C-element with a 4th input XORed in that moves during a resolution (BREAK / FOLD paths)"""
    nl = NL()
    f = nl.fclk
    for i, w in enumerate(range(160, 260, 4)):
        p = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 & (1 - a2)), [(f, 100), (f, 100 + w)], T=[124, 124])
        celem(nl, (p, 30), (p, 31), seed=500 + i, extra_pin=(f, 100 + w + 30 + (i * 7) % 90))
    return nl, '+FCLK_PS=4000 +TEND=60 +META_TAU=400'

# ---------------------------------------------------------------- research's uncaught negative control
@exp
def e9_nc_samp():
    """a LUT sampler and a latch (TCKQ 1: its pin copy lands one NBA round later) firing in the same ps: the order
    of their outputs is the same in vvp and gen, and swapped by NC_SAMP_INACT; a runt monitor on both turns the order
    into the order of RUNT lines"""
    nl = NL()
    f = nl.fclk
    c0, c1 = nl.const(0), nl.const(1)
    p = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, 100), (f, 300)], T=[124, 124])   # 200 ps pulses
    x = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: 1 - a1), [(p, 50)], T=[51])                      # copy at +100
    l = nl.lat((c1, 0), (c1, 0), ce=(c1, 0), sr=(p, 100), tckq=1)                                      # sr copy at +100, round 2
    return nl, '+FCLK_PS=2000 +TEND=12', dict(rmon=([x, l], nl.ps_out('MAXIGP0ARESETN')))

@exp
def e9b_nc_samp_mux():
    """a MUX (its FID_SAMPLE drives OUT directly, no resolver hop) and a latch (copy one NBA round later) changing in
    the same ps: vvp and gen move the MUX first; NC_SAMP_INACT moves the latch first.  Runt monitor on both (RUNT line
    order) and both outputs on to a LUT through equal ICBUFs (w-net order)"""
    nl = NL()
    f = nl.fclk
    c0, c1 = nl.const(0), nl.const(1)
    p = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, 100), (f, 300)], T=[124, 124])   # 200 ps pulses
    m = nl.mux((c0, 0), (c1, 0), (p, 50), T=(104, 104, 51))                                         # s0 copy at +100
    l = nl.lat((c1, 0), (c1, 0), ce=(c1, 0), sr=(p, 100), tckq=1)                                    # sr copy at +100, round 2
    z = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(m, 40), (l, 40)], T=[124, 124])
    return nl, '+FCLK_PS=2000 +TEND=12', dict(rmon=([m, l], nl.ps_out('MAXIGP0ARESETN')))

@exp
def e2f_ram_we_mem():
    """F3 with a lasting value: RAMB18 CLK (from X) rises and all four WE pins (from W = NOR of the Y pins) fall in the
    same ps, CLK's pin NBA first.  vvp: the we block runs first -> SETUP WE violation, may_wr = 0 -> no write, no
    poison (mem[0] keeps 0).  gen: the clk thread runs first with we already 0000 (rt_ext.c ram_in updates the class
    at once) -> clean read, then the we thread -> HOLD WE violation -> poison(e_a): mem[0] = x.  The f-fall edges
    (WE = 0, nothing moving) read mem[0] cleanly: DO = 0 in vvp, x in gen."""
    nl = NL()
    f = nl.fclk
    S, W, dx, dy = 300, 200, 90, 100
    x = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, dx), (f, dx)], T=[S + 1 - dx, S + W + 1 - dx])
    w = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: 1 - (a1 | a2)), [(f, dy), (f, dy)], T=[S + 1 - dy, S + W + 1 - dy])
    c0, c1 = nl.const(0), nl.const(1)
    pt = {'CLKARDCLK': nl.ic(x, 50), 'ENARDEN': c1, 'RSTRAMARSTRAM': c0}
    for i in range(4):
        pt['WEA%d' % i] = nl.ic(w, 50)
    for i in range(14):
        pt['ADDRARDADDR%d' % i] = c0
    for i in range(4):
        pt['DIADI%d' % i] = c1
        pt['DOADO%d' % i] = nl.net()
    nl.raw('RAMB18E1_RAMB18E1', {'TCLK_DO': 500, 'TCLK_DOP': 500, 'TSU_WE': 20, 'THD_WE': 20}, pt, 'ram0')
    return nl, '+FCLK_PS=2000 +TEND=12'

def _dsp(nl, a_src, b_src, params, zmux=0):
    """a DSP48E1 in the one configuration gen ports (P = A*B, ZMUX 0, ACASC 0; tie-offs as on tm18's c_000003);
    a_src / b_src: {bit: (net, D)}; every other A / B / C / OPMODE / ALUMODE / CARRYINSEL / CARRYIN pin from a
    constant through its own ICBUF (OPMODE = 0000101: X = Y = M, Z = 0)"""
    c0, c1 = nl.const(0), nl.const(1)
    pt = {}
    for i in range(30):
        s, d = a_src.get(i, (c0, 20))
        pt['A%d' % i] = nl.ic(s, d)
        pt['ACIN%d' % i] = "1'b0"
    for i in range(18):
        s, d = b_src.get(i, (c0, 20))
        pt['B%d' % i] = nl.ic(s, d)
    for i in range(48):
        pt['C%d' % i] = nl.ic(c0, 20)
        pt['PCIN%d' % i] = "1'b0"
    for i, v in enumerate([1, 0, 1, 0, 0, 0]):
        pt['OPMODE%d' % i] = nl.ic(c1 if v else c0, 20)
    pt['OPMODE6'] = "1'b0"
    pt['ALUMODE0'], pt['ALUMODE1'], pt['ALUMODE2'], pt['ALUMODE3'] = nl.ic(c0, 20), nl.ic(c0, 20), "1'b0", "1'b0"
    pt['CARRYINSEL0'], pt['CARRYINSEL1'], pt['CARRYINSEL2'] = nl.ic(c0, 20), nl.ic(c0, 20), "1'b0"
    pt['CARRYIN'] = nl.ic(c0, 20)
    outs = {}
    for o, w in (('P', 48), ('PCOUT', 48), ('ACOUT', 30)):
        for i in range(w):
            outs['%s%d' % (o, i)] = pt['%s%d' % (o, i)] = nl.net()
    pd = {'ZMUX': zmux, 'ACASC': 0}
    pd.update(params)
    nl.raw('DSP48E1_DSP48E1', pd, pt, 'dsp0')
    return outs

DSP_T = {'TA_ACOUT': 335, 'TA_P': 1354, 'TA_PCOUT': 1416, 'TALUMODE_P': 797, 'TB_P': 1282, 'TB_PCOUT': 1344,
         'TC_P': 657, 'TCARRYIN_P': 597, 'TCARRYINSEL_P': 729, 'TOPMODE_P': 872}

@exp
def e8a_dsp_pulses():
    """DSP48E1 (P = A*B): A0 gets a 50 ps pulse and B1 a 30 ps pulse in the same ps (both narrower than TA_P 1354 /
    TB_P 1282: modpath glitches, min-over-latest-sources), A1 a square wave and B0 the same square 50 ps later (B's
    shorter path makes the later input's event land first)"""
    nl = NL()
    f = nl.fclk
    p = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, 100), (f, 100)], T=[301, 351])
    q = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, 100), (f, 100)], T=[301, 331])
    sq = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1), [(f, 10)], T=[124])
    _dsp(nl, {0: (p, 30), 1: (sq, 1000)}, {0: (sq, 1050), 1: (q, 30)}, DSP_T)
    return nl, '+FCLK_PS=6000 +TEND=40'

@exp
def e8b_dsp_same_ps():
    """e8a with the A square and the B square in the same ps (A path 1354, B path 1282: min = 1282 for both), and
    TA_P < TB_P on the PCOUT side"""
    nl = NL()
    f = nl.fclk
    sq = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1), [(f, 10)], T=[124])
    p = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, 100), (f, 100)], T=[301, 302])   # 1 ps pulse
    T = dict(DSP_T); T['TA_PCOUT'] = 900
    _dsp(nl, {0: (sq, 1000), 2: (p, 0), 3: (sq, 1000)}, {0: (sq, 1000), 2: (sq, 0)}, T)
    return nl, '+FCLK_PS=6000 +TEND=40'

@exp
def e7a_big_delays():
    """delays at and beyond gen's 2^16-slot wheel (rt.c WB 16: events >= 65536 ps ahead go to the overflow list):
    ICBUF D 65535 / 65536 / 65537 / 131071 / 131072 / 200003, LUT arc 70000, MUX arc 65536, FF TCKQ 66000, LAT TCKQ
    65537; and two NBAs for one far time scheduled from different steps (one via the overflow list, one directly)"""
    nl = NL()
    f = nl.fclk
    sq = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1), [(f, 10)], T=[124])
    outs = []
    for D in (65535, 65536, 65537, 131071, 131072, 200003):
        outs.append(nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1), [(sq, D)], T=[124]))
    outs.append(nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(sq, 5), (f, 70)], T=[70000, 124]))
    outs.append(nl.mux((sq, 3), (f, 3), (sq, 65530), T=(104, 104, 65536)))
    outs.append(nl.ff((f, 100), (sq, 30000), tckq=66000))
    outs.append(nl.lat((sq, 100), (f, 40000), tckq=65537))
    # same far time from two steps: X = sq via 70000 (overflow when scheduled), Y = a copy of sq delayed by 69990
    # (a LUT with arc 69990) then an ICBUF of 10 -> both land on one ps, X scheduled first
    y = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1), [(sq, 0)], T=[69990])
    nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(sq, 70000), (y, 9)], T=[124, 124])
    nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(y, 10), (sq, 70000)], T=[124, 124])
    return nl, '+FCLK_PS=300000 +TEND=2000'

@exp
def e7b_negative_delay():
    """ICBUF D = -5 (an unsigned huge delay in vvp?) and a LUT arc of -50 (clipped to 0 by fid_core.vh / rt.c)"""
    nl = NL()
    f = nl.fclk
    nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1), [(f, -5)], T=[124])
    nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, 10), (f, 20)], T=[-50, 124])
    nl.mux((f, 3), (f, 3), (f, 7), T=(-3, 0, -1))
    nl.ff((f, 100), (f, 30), tckq=-7)
    return nl, '+FCLK_PS=2000 +TEND=12'

@exp
def e7c_real_delay():
    """ICBUF D = 100.5 (a real-valued parameter; vvp rounds #100.5 to 101 at 1 ps precision)"""
    nl = NL()
    f = nl.fclk
    nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1), [(f, '100.5')], T=[124])
    return nl, '+FCLK_PS=2000 +TEND=12'

def _ram_we(tsu, thd):
    nl, plus = E['e2f_ram_we_mem']()
    cells = []
    for typ, pd, pt, name in nl.cells:
        if typ == 'RAMB18E1_RAMB18E1':
            pd = dict(pd); pd['TSU_WE'] = tsu; pd['THD_WE'] = thd
        cells.append((typ, pd, pt, name))
    nl.cells = cells
    return nl, plus

@exp
def e2g_ram_we_tsu0():
    """e2f with TSU_WE = 0, THD_WE = 20: vvp's order (we block first) checks nothing -> no RAMB18 line, a clean read;
    gen's (clk first) -> HOLD VIOLATION + poison.  gate_verdict.py fails every batch on any "RAMB18 " line"""
    return _ram_we(0, 20)

@exp
def e2h_ram_we_thd0():
    """e2f with TSU_WE = 20, THD_WE = 0: vvp -> SETUP VIOLATION (q = x); gen -> no line at all"""
    return _ram_we(20, 0)

if __name__ == '__main__':
    names = sys.argv[1:] or list(E)
    if names == ['list']:
        for k, f in E.items():
            print(k, '-', (f.__doc__ or '').split('\n')[0])
        sys.exit()
    for n in names:
        r = E[n]()
        nl, plus = r[0], r[1]
        kw = r[2] if len(r) > 2 else {}
        res = case(n, nl, plus, **kw)
        print('%-28s %s' % (n, res.get('verdict') or res.get('gen') or res.get('vvp')))
        for k in ('default', 'faithful'):
            if k in res and res[k]['verdict'] != 'SAME':
                print('   %s: L1 %d L2 %d L3 %d/%d  first %s' % (k, res[k]['L1_nets_diff'], res[k]['L2_nets_diff'],
                      res[k]['L3_steps_diff'], res[k]['L3_steps'], [x for x in res[k]['L1_first'] + res[k]['L2_first'] + res[k]['L3_first']
                      if not x.startswith('(%d,' % max(res[k]['last_t_v'] or 0, res[k]['last_t_g'] or 0))][:2]))
        if not res.get('log_same', True):
            print('   log vvp', res.get('log_v'), '\n   log gen', res.get('log_g'))
