#!/usr/bin/env python3
"""gen_sim.py -- generate the compiled simulator's route part from one netlist_split.v.

  gen_sim.py code   NETLIST_SPLIT.V OUTDIR      -> OUTDIR/net_gen.c (structure tables + the cycle model in C) and
                                                  OUTDIR/delays.bin for this netlist's own delays
  gen_sim.py delays NETLIST_SPLIT.V OUT.bin     -> only the delay table (another draw of the same route); refuses
                                                  if the structure differs from ... (the hash is checked at load)

The delay table is int32[N_DLY] after a 64-byte structure hash and a uint32 count.  Layout (DB_* in net_gen.c):
ICBUF D | LUT 7 per cell (T1..T6 of the used output, TLOOP) | MUX 3 | CARRY4 52 (sorted arc names) | FF 3 (TCKQ,
TSU, THD) | LAT 1 (TCKQ) | BUFG 1 (TI0O) | gsplit gs_outq delays.  Anything a parameter leaves at its default is
in the table with the default value, so a draw is free to set it.
"""
import sys, os, re, hashlib, struct, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import netparse
import ext
from netparse import CARRY_DEF, CARRY_DEPS, CARRY_OUTS, CARRY_INS, FF_KNOWN, LAT_KNOWN

C4_ARCS = sorted(CARRY_DEF)
C4_ARC_IDX = {a: i for i, a in enumerate(C4_ARCS)}

PS_OUT = ['FCLKCLK0', 'FCLKCLK1', 'FCLKCLK2', 'FCLKCLK3'] + ['MAXIGP0ARADDR%d' % i for i in range(32)] + \
    ['MAXIGP0ARESETN'] + ['MAXIGP0ARID%d' % i for i in range(12)] + ['MAXIGP0ARVALID'] + \
    ['MAXIGP0AWADDR%d' % i for i in range(32)] + ['MAXIGP0AWID%d' % i for i in range(12)] + \
    ['MAXIGP0AWVALID', 'MAXIGP0BREADY', 'MAXIGP0RREADY'] + ['MAXIGP0WDATA%d' % i for i in range(32)] + \
    ['MAXIGP0WSTRB%d' % i for i in range(4)] + ['MAXIGP0WVALID']
PS_IN = ['MAXIGP0ACLK', 'MAXIGP0ARREADY', 'MAXIGP0AWREADY'] + ['MAXIGP0BID%d' % i for i in range(12)] + \
    ['MAXIGP0BVALID'] + ['MAXIGP0RDATA%d' % i for i in range(32)] + ['MAXIGP0RID%d' % i for i in range(12)] + \
    ['MAXIGP0RVALID', 'MAXIGP0WREADY']


DYN_HOST_SHA = '7ff8d4dde7fc161ed013e002793cbf5b251190116d1f4454ed6fd6686adfe2bf'   # host38.py's dynsil_ps7.v (fibcall_s1)
# the same host under research/data/validation/dyn/wide_args.patch (DYN38_WIDE_ARGS=1; xbingcd/expint): call j's words
# at vmem[vs*j ..] with vs = max(2, NWORDS) instead of vmem[2*j ..]; it differs from DYN_HOST_SHA by that stride only
# (gen_dyn_wide.patch; bench_dyn.c's DYN_WIDE)
DYN_HOST_WIDE_SHA = '08166748be43a0e27733bd1d0dc12d530a1721d5019db84aa1cc3ffc9fe4f82c'   # fibcall_s1, wide_args.patch
DYN_MEM_SHA = '98db54eb77ba8291a387a24ff62785aadddc947e53b72bfdb195e3fa07925651'    # dyn38_mem.v with empty fill / dump; since
# coverage (2026-12-22) the sha256 of any dyn38_mem.v's SKELETON (its per-slice table lines removed, ext.dynmem_parse)


def build(ir, rmon=None, kwin=None):
    """-> (struct description list, delays list, C code pieces)"""
    S = []          # structure records (hashed)
    D = []          # delays
    cells = ir['cells']
    by = collections.defaultdict(list)
    for c in cells:
        by[c[0]].append(c)
    unknown = set(by) - {'ICBUF', 'SLICE_LUTX', 'SELMUX2_1', 'CARRY4', 'SLICE_FFX', 'SLICE_LATX', 'BUFGCTRL',
                         'IOB33_OUTBUF', 'PAD', 'PSEUDO_VCC', 'PSEUDO_GND', 'PS7_PS7', 'RAMB18E1_RAMB18E1',
                         'DSP48E1_DSP48E1'}
    if unknown:
        raise SystemExit('cell types not covered: %s' % sorted(unknown))
    # RAMB18E1 (prims.v's model, port A; ext.py) -- refused above until listed
    if len(by['BUFGCTRL']) != 1 or len(by['PS7_PS7']) != 1:
        raise SystemExit('expected one BUFGCTRL and one PS7_PS7')
    # ---- z sources (gen_prim's bug 4; stage 6).  An open input pin is z in vvp from time 0 (the models' `initial #0`
    # copies deliver it), here x.  Where z is only a select or an OR / XOR operand (LUT pins, SELMUX2_1 S0, CARRY4
    # CIN / CYINIT / S) it acts exactly as x, and the RAMB18 reads an open pin as z here too.  Where it is a value that
    # flows on (an ICBUF's I, a mux's data pins, a flip-flop's or latch's pins, the clock buffer, an output buffer) vvp
    # carries z where this model carries x, so those pins open, or a 1'bz on any pin, are refused.  gen.py's netlists
    # connect every one of them to an ICBUF output or a 0 / 1 constant (checked on d1, bs1, hor2s, fibcall and every
    # route of stage 6).
    zpins = {'ICBUF': ['I'], 'SELMUX2_1': ['D0', 'D1'], 'CARRY4': ['DI%d' % i for i in range(4)], 'BUFGCTRL': ['I0'],
             'SLICE_FFX': ['CK', 'D', 'CE', 'SR'], 'SLICE_LATX': ['CK', 'D', 'CE', 'SR'], 'IOB33_OUTBUF': ['IN']}
    for typ, name, pd, pt, ln in cells:
        zp = sorted(p for p, n in pt.items() if n and n.replace(' ', '').lower() == "1'bz")
        op = [p for p in zpins.get(typ, []) if not pt.get(p)]
        if zp or op:
            raise SystemExit('%s %s: %s: a z source (vvp carries z where this model carries x): not covered'
                             % (typ, name, ('pins tied to 1\'bz %s' % zp) if zp else 'open input pins %s' % op))
    # the other z source: a net some pin reads that nothing drives (output pins per prims.v / PS_OUT, the model's
    # assigns).  None on the 37 routed netlists of stage 6 (stage6/scripts/undriven.py); refused rather than modelled.
    OUTP = {'ICBUF': {'O'}, 'SLICE_LUTX': {'O5', 'O6'}, 'SELMUX2_1': {'OUT'}, 'SLICE_FFX': {'Q'}, 'SLICE_LATX': {'Q'},
            'CARRY4': {'O%d' % i for i in range(4)} | {'CO%d' % i for i in range(4)}, 'BUFGCTRL': {'O'},
            'IOB33_OUTBUF': {'OUT'}, 'PAD': set(), 'PSEUDO_VCC': {'Y'}, 'PSEUDO_GND': {'Y'}, 'PS7_PS7': set(PS_OUT)}
    ORX = {'DSP48E1_DSP48E1': re.compile(r'^(ACOUT|BCOUT|PCOUT|P)\d+$'),
           'RAMB18E1_RAMB18E1': re.compile(r'^(DOADO|DOPADOP|DOBDO|DOPBDOP)\d+$')}
    isout = lambda typ, p: p in OUTP[typ] if typ in OUTP else bool(ORX[typ].match(p))
    drv = {"1'b0", "1'b1"} | set(a for a, b in ir['assigns'])
    for typ, name, pd, pt, ln in cells:
        drv.update(n for p, n in pt.items() if n and isout(typ, p))
    for typ, name, pd, pt, ln in cells:
        und = sorted(p for p, n in pt.items() if n and not isout(typ, p) and n not in drv)
        if und:
            raise SystemExit('%s %s: pins %s read a net nothing drives (z in vvp, x here): not covered' % (typ, name, und[:4]))
    # ---- signals: every declared net that something drives or reads, plus the two literal constants
    used = set()
    for typ, name, pd, pt, ln in cells:
        for p, s in pt.items():
            if s:
                used.add(s)
    for a, b in ir['assigns']:
        used.add(a)
    md = ir['model']
    has_model = md is not None
    if not has_model:
        # netlist_baked.v (no gsplit: Dynamatic's host, ps7_master.v): every clocked cell at gate level; the empty model
        # below compiles to empty functions that are never scheduled (HAS_MODEL 0)
        if ir.get('mregs') or [a for a in ir['assigns']]:
            raise SystemExit('no gsplit model but model registers / assigns present')
        md = {'tasks': {}, 'nexts': [], 'copies': [], 'clk': None, 'init': 0}
    # the host: ps7_bench.v (+ tb_ps.v; bench.c) beside a gsplit model; research/tools/dyn38's dynsil_ps7.v + dyn38_mem.v
    # (bench_dyn.c) on netlist_baked.v, the one host file checked (pinned), its memory module empty
    host = os.environ.get('GENSIM_HOST', 'ps7_bench')
    dyn_wide = 0
    if host == 'dyn38':
        if has_model:
            raise SystemExit('GENSIM_HOST=dyn38 on a gsplit netlist')
        fn = os.environ.get('GENSIM_DYN_HOST')
        hsha = hashlib.sha256(open(fn, 'rb').read()).hexdigest() if fn else None
        if hsha == DYN_HOST_WIDE_SHA:
            dyn_wide = 1
        elif hsha != DYN_HOST_SHA:
            raise SystemExit('GENSIM_DYN_HOST: not the checked file (%s)' % fn)
        if not os.environ.get('GENSIM_DYN_MEM'):
            raise SystemExit('GENSIM_DYN_MEM: no dyn38_mem.v given')
    elif not has_model and os.environ.get('GENSIM_VCD') != '1':
        # ps7_bench.v on the whole netlist_baked.v is covered for fullstack_dump.sh's whole_dump.sh only (GENSIM_VCD=1:
        # research/data/speed/gen/vcd/README.md); the judges run the split
        raise SystemExit('a netlist without the gsplit model: only GENSIM_HOST=dyn38 (dynsil_ps7.v) and the GENSIM_VCD=1 '
                         'whole-netlist dump are covered')
    def mrefs(st):
        for x in st[1:]:
            if isinstance(x, str):
                yield x
            elif isinstance(x, list):
                yield from x
    for t, sts in md['tasks'].items():
        for st in sts:
            for x in mrefs(st):
                if re.match(r'^n\d+$', x):
                    used.add(x)
    for st in md['nexts']:
        for x in mrefs(st):
            if re.match(r'^n\d+$', x):
                used.add(x)
    if has_model:
        used.add(md['clk'])
    if rmon:
        used.update(rmon['nets']); used.add(rmon['busy'])
    if kwin:
        used.update((kwin['req'], kwin['done'], kwin['ack']))
    sigs = [s for s in ir['sigs'] if s in used] + ["1'b0", "1'b1"]
    sid = {s: i for i, s in enumerate(sigs)}
    for s in used:
        if s not in sid:
            raise SystemExit('reference to an undeclared net %r' % s)
    S.append(('sigs', tuple(sigs)))
    fo = collections.defaultdict(list)     # sig -> [(kind, id)]
    FO_IC, FO_PIN, FO_BUF, FO_MCLK, FO_BCLK = 1, 2, 3, 4, 5

    # ---- ICBUF
    ics = by['ICBUF']
    ic_in, ic_out = [], []
    for k, (typ, name, pd, pt, ln) in enumerate(ics):
        if set(pd) != {'D'} or set(pt) != {'I', 'O'}:
            raise SystemExit('ICBUF %s: params/ports %s %s' % (name, pd, pt))
        ic_in.append(sid[pt['I']]); ic_out.append(sid[pt['O']])
        fo[pt['I']].append((FO_IC, k))
        D.append(netparse.pval(pd['D']))
    S.append(('ic', tuple(ic_in), tuple(ic_out)))
    DB_LUT = len(D)

    # ---- pins (pin-copy threads)
    pins = []   # (type, cell, k, sig)
    PT = dict(LUT=1, MUX=2, C4=3, FF=4, LAT=5, BUFG=6)
    def addpin(t, cell, k, s):
        if not s:
            return
        pins.append((PT[t], cell, k, sid[s]))
        fo[s].append((FO_PIN, len(pins) - 1))

    # ---- LUT
    luts = by['SLICE_LUTX']
    lut_init, lut_out, lut_flags, lut_fb, lut_seed = [], [], [], [], []
    LKNOWN = {'INIT', 'SEED', 'OUSE', 'META6', 'META5', 'TLOOP6', 'TLOOP5', 'FB6', 'FB5'} | \
        {'TA%dO6' % k for k in range(1, 7)} | {'TA%dO5' % k for k in range(1, 6)}
    for k, (typ, name, pd, pt, ln) in enumerate(luts):
        if set(pd) - LKNOWN:
            raise SystemExit('LUT %s: params not covered %s' % (name, set(pd) - LKNOWN))
        if 'OUSE' in pd:
            ouse = int(pd['OUSE'])
        else:
            # netlist_baked.v (no gsplit) leaves OUSE at 0: prims.v instantiates FID_LUT6, i.e. FID_LUT6_O6 plus an O5
            # half (b1..b5 copies, f5, sampler s5, resolver r5 with its own seed 2*SEED, EN5 = 0).  With O5
            # unconnected that half is a side branch: it reads A1..A5 and writes only its own regs and O5, so its
            # events (appended to FIFO queues) cannot reorder or change the O6 half's -- the cell is FID_LUT6_O6.
            # (FID_LUT6_O5 is likewise FID_LUT6 without the O6 half: an O5-only cell is FID_LUT6_O5.)
            outs_c = [o for o in ('O5', 'O6') if pt.get(o)]
            if len(outs_c) != 1:
                raise SystemExit('LUT %s: OUSE 0 (FID_LUT6) with outputs %s: not covered' % (name, outs_c))
            ouse = int(outs_c[0][1])
            other = '5' if ouse == 6 else '6'
            if pd.get('META' + other) or pd.get('TLOOP' + other) or pd.get('FB' + other):
                raise SystemExit('LUT %s: OUSE 0, the unused half has META/TLOOP/FB: not covered' % name)
        if ouse not in (5, 6):
            raise SystemExit('LUT %s: OUSE %d not covered (only one-output cells)' % (name, ouse))
        o = 'O%d' % ouse
        if set(pt) - {'A1', 'A2', 'A3', 'A4', 'A5', 'A6', o}:
            raise SystemExit('LUT %s: ports %s' % (name, sorted(pt)))
        init = netparse.pval(pd['INIT'])
        meta = int(netparse.pval(pd.get('META%d' % ouse, '0')))
        fb = netparse.pval(pd.get('FB%d' % ouse, '0'))
        other = 5 if ouse == 6 else 6
        if netparse.pval(pd.get('META%d' % other, '0')) or netparse.pval(pd.get('FB%d' % other, '0')):
            raise SystemExit('LUT %s: the unused output has a resolver' % name)
        if meta and not fb:
            raise SystemExit('LUT %s: resolver without its feedback pin (fid_core.vh $finish)' % name)
        tl = netparse.pval(pd.get('TLOOP%d' % ouse, '0'))
        if ouse == 6:
            T = [netparse.pval(pd.get('TA%dO6' % j, '124')) for j in range(1, 7)]
        else:
            T = [netparse.pval(pd.get('TA%dO5' % j, '124')) for j in range(1, 6)] + [0]
        D.extend(T + [tl])
        lut_init.append(init if ouse == 6 else (init & 0xffffffff))
        lut_out.append(sid[pt[o]] if pt.get(o) else 0xffffffff)
        lut_flags.append((1 if ouse == 5 else 0) | (2 if meta else 0))
        lut_fb.append(fb)
        lut_seed.append(netparse.pval(pd['SEED']))
        # FID_LUT6_O6: always @(A1..A6); FID_LUT6_O5: always @(A1..A5)
        for j in range(1, 7 if ouse == 6 else 6):
            addpin('LUT', k, j - 1, pt.get('A%d' % j))
        S.append(('lut', k, init, ouse, meta, fb, lut_seed[-1], tuple(pt.get('A%d' % j) for j in range(1, 7)), pt.get(o)))
    DB_MUX = len(D)

    # ---- MUX
    muxs = by['SELMUX2_1']
    mux_out = []
    for k, (typ, name, pd, pt, ln) in enumerate(muxs):
        if set(pd) - set(netparse.MUX_DEF) or set(pt) - {'D0', 'D1', 'S0', 'OUT'}:
            raise SystemExit('MUX %s: %s %s' % (name, pd, pt))
        D.extend(netparse.pval(pd.get(p, str(netparse.MUX_DEF[p]))) for p in ('TD0OUT', 'TD1OUT', 'TS0OUT'))
        mux_out.append(sid[pt['OUT']] if pt.get('OUT') else 0xffffffff)
        for j, p in enumerate(('D0', 'D1', 'S0')):
            addpin('MUX', k, j, pt.get(p))
        S.append(('mux', k, pt.get('D0'), pt.get('D1'), pt.get('S0'), pt.get('OUT')))
    DB_C4 = len(D)

    # ---- CARRY4
    c4s = by['CARRY4']
    c4_out, c4_used = [], []
    for k, (typ, name, pd, pt, ln) in enumerate(c4s):
        if set(pd) - set(CARRY_DEF) or set(pt) - set(CARRY_INS) - set(CARRY_OUTS):
            raise SystemExit('CARRY4 %s: %s %s' % (name, pd, pt))
        D.extend(netparse.pval(pd.get(a, str(CARRY_DEF[a]))) for a in C4_ARCS)
        u = 0
        for o, on in enumerate(CARRY_OUTS):
            s = pt.get(on)
            c4_out.append(sid[s] if s else 0xffffffff)
            if s:
                u |= 1 << o
        c4_used.append(u)
        for j, p in enumerate(CARRY_INS):
            addpin('C4', k, j, pt.get(p))
        S.append(('c4', k, tuple(pt.get(p) for p in CARRY_INS + CARRY_OUTS)))
    DB_FF = len(D)

    # ---- FF
    ffs = by['SLICE_FFX']
    ff_out, ff_init, ff_srval, ff_async, ff_seed = [], [], [], [], []
    for k, (typ, name, pd, pt, ln) in enumerate(ffs):
        if set(pd) - FF_KNOWN or set(pt) - {'CK', 'D', 'CE', 'SR', 'Q'}:
            raise SystemExit('FF %s: %s %s' % (name, pd, pt))
        D.extend([netparse.pval(pd.get('TCKQ', '100')), netparse.pval(pd.get('TSU', '0')), netparse.pval(pd.get('THD', '0'))])
        ff_out.append(sid[pt['Q']]); ff_init.append(netparse.pval(pd.get('INIT', "1'b0")))
        ff_srval.append(netparse.pval(pd.get('SRVAL', "1'b0"))); ff_async.append(netparse.pval(pd.get('ASYNC', "1'b0")))
        ff_seed.append(netparse.pval(pd.get('SEED', '1')))
        for j, p in enumerate(('CK', 'D', 'CE', 'SR')):
            addpin('FF', k, j, pt.get(p))
        S.append(('ff', k, ff_init[-1], ff_srval[-1], ff_async[-1], ff_seed[-1], tuple(pt.get(p) for p in ('CK', 'D', 'CE', 'SR', 'Q'))))
    DB_LAT = len(D)

    # ---- LAT
    lats = by['SLICE_LATX']
    lat_out, lat_init, lat_srval, lat_ghigh = [], [], [], []
    for k, (typ, name, pd, pt, ln) in enumerate(lats):
        if set(pd) - LAT_KNOWN or set(pt) - {'CK', 'D', 'CE', 'SR', 'Q'}:
            raise SystemExit('LAT %s: %s %s' % (name, pd, pt))
        D.append(netparse.pval(pd.get('TCKQ', '100')))
        lat_out.append(sid[pt['Q']]); lat_init.append(netparse.pval(pd.get('INIT', "1'b0")))
        lat_srval.append(netparse.pval(pd.get('SRVAL', "1'b0"))); lat_ghigh.append(netparse.pval(pd.get('GHIGH', "1'b1")))
        for j, p in enumerate(('CK', 'D', 'CE', 'SR')):
            addpin('LAT', k, j, pt.get(p))
        S.append(('lat', k, lat_init[-1], lat_srval[-1], lat_ghigh[-1], tuple(pt.get(p) for p in ('CK', 'D', 'CE', 'SR', 'Q'))))
    DB_BUFG = len(D)

    # ---- BUFG (only I0 is read; prims.v fid model)
    typ, name, pd, pt, ln = by['BUFGCTRL'][0]
    if set(pd) - {'TI0O'}:
        raise SystemExit('BUFG params %s' % pd)
    D.append(netparse.pval(pd.get('TI0O', '200')))
    bufg_out = sid[pt['O']]
    addpin('BUFG', 0, 0, pt.get('I0'))
    S.append(('bufg', pt.get('I0'), pt.get('O')))
    DB_OUTQ = len(D)

    # ---- OUTBUF / PAD / constants
    consts = [(sid["1'b0"], 0), (sid["1'b1"], 1)]
    for typ, name, pd, pt, ln in by['IOB33_OUTBUF']:
        if pt.get('IN') and pt.get('OUT'):
            fo[pt['IN']].append((FO_BUF, sid[pt['OUT']]))
        S.append(('obuf', pt.get('IN'), pt.get('OUT')))
    for typ, name, pd, pt, ln in by['PSEUDO_VCC'] + by['PSEUDO_GND']:
        consts.append((sid[pt['Y']], 1 if typ == 'PSEUDO_VCC' else 0))
        S.append(('const', typ, pt['Y']))
    for typ, name, pd, pt, ln in by['PAD']:
        S.append(('pad', pt.get('PAD')))

    # ---- PS7
    typ, name, pd, pt, ln = by['PS7_PS7'][0]
    bad = set(pt) - set(PS_OUT) - set(PS_IN)
    if bad:
        raise SystemExit('PS7 ports not covered: %s' % sorted(bad))
    psmap = {p: (sid[pt[p]] if pt.get(p) else 0xffffffff) for p in PS_OUT + PS_IN}
    if pt.get('MAXIGP0ACLK'):
        fo[pt['MAXIGP0ACLK']].append((FO_BCLK, 0))
    S.append(('ps7', tuple(sorted(pt.items()))))

    # ---- assigns (the model's mo_ regs)
    mo2sig = {}
    for a, b in ir['assigns']:
        if not b.startswith('mo_'):
            raise SystemExit('assign %s = %s not covered' % (a, b))
        mo2sig[b] = sid[a]
    if has_model:
        fo[md['clk']].append((FO_MCLK, 0))

    # ---- model
    mregs = ir.get('mregs') or {}
    mnames = sorted([r for r in mregs if r.startswith('m_')], key=lambda x: int(x[3:]))
    nnames = sorted([r for r in mregs if r.startswith('n_')], key=lambda x: int(x[3:]))
    mi = {r: i for i, r in enumerate(mnames)}
    ni = {r: i for i, r in enumerate(nnames)}
    def ex(x):
        if x == 'c4_':
            return 'c4_'
        if x == "1'b0":
            return 'V0'
        if x == "1'b1":
            return 'V1'
        if x in mi:
            return 'M[%d]' % mi[x]
        if x in ni:
            return 'NN[%d]' % ni[x]
        if re.match(r'^n\d+$', x):
            return 'val[%d]' % sid[x]
        raise SystemExit('model operand %r' % x)
    # ---- GENSIM_VCD=1 (research/tools/eventgraph/fullstack_dump.sh): the binary can write vvp's $dumpvars(1, tb_ps.dut)
    # VCD.  Every model register assignment then notes a change as vvp's value-change callback does (vcd_layout).
    # Unset, every statement below is the text it always was (net_gen.c byte-identical).
    vcd = vcd_layout(ir, sigs, sid, consts, by, mi, ni, mo2sig, has_model, host) if os.environ.get('GENSIM_VCD') == '1' else None
    def A(d, e):   # one blocking assignment `d = e;` of the model (d a register name)
        if vcd is None:
            return '%s = %s;' % (ex(d), e)
        return 'VSET(%s, %du, %s);' % (ex(d), vcd['var'][d], e)
    code = []
    outq_k = [0]
    def stmt(st):
        k = st[0]
        if k == 'lut':
            _, d, init, width, idx = st
            args = ', '.join(ex(x) for x in idx)
            call = ('lut6v(0x%016xULL, %s)' if width == 64 else 'lut5v(0x%08xULL, %s)') % (init, args)
            if vcd is not None:
                # gsplit's `m = Lc[{pins}]; if (m === 1'bx) m = gs_lut6(Lc, {pins});`: two assignments, the first x when
                # a pin is x / z (vvp: a select with an unknown index), so a register can go x and back within one step
                return 'VLUT(%s, %du, ((%s) < 2), %s);' % (ex(d), vcd['var'][d], ' | '.join(ex(x) for x in idx), call)
            return A(d, call)
        if k == 'ffnext':
            _, d, x, kv, c, a, b = st
            return A(d, '(%s == V1) ? %s : k_tern(%s, %s, %s)' % (ex(x), 'V1' if kv else 'V0', ex(c), ex(a), ex(b)))
        if k == 'ifeq':
            _, x, d, kv = st
            return 'if (%s == V1) %s' % (ex(x), A(d, 'V1' if kv else 'V0'))
        if k == 'mux':
            _, d, c, a, b = st
            return A(d, 'k_tern(%s, %s, %s)' % (ex(c), ex(a), ex(b)))
        if k == 'c4sel':
            return A('c4_', 'k_tern(%s, c4_, %s)' % (ex(st[1]), ex(st[2])))
        if k == 'c4get':
            return A(st[1], 'c4_')
        if k == 'c4xor':
            return A(st[1], 'k_xor(%s, c4_)' % ex(st[2]))
        if k == 'c4init':
            return A('c4_', 'k_or(%s, %s)' % (ex(st[1]), ex(st[2])))
        if k == 'copy':
            return A(st[1], ex(st[2]))
        if k == 'outq':
            _, mo, m, dl = st
            D.append(dl)
            j = outq_k[0]; outq_k[0] += 1
            return 'if (nowf) set_sig(%d, %s); else nba(DLY[DB_OUTQ + %d], K_SIG_, %d, %s);' % (mo2sig[mo], ex(m), j, mo2sig[mo], ex(m))
        if k == 'outc':
            return 'set_sig(%d, %s);' % (mo2sig[st[1]], ex(st[2]))
        raise SystemExit('stmt %r' % (st,))
    model_c = []
    for t in ('gs_comb', 'gs_async', 'gs_ocomb', 'gs_outq', 'gs_outc'):
        sts = md['tasks'].get(t, [])
        if t == 'gs_outq':
            model_c.append('static void gs_outq(int nowf) {')
        else:
            model_c.append('static void %s(void) {' % t)
        for st in sts:
            model_c.append('    ' + stmt(st))
            S.append(('m', t, tuple(x for x in st if not (st[0] == 'outq' and isinstance(x, int)))))
        model_c.append('}')
    model_c.append('static void gs_nexts(void) {')
    for st in md['nexts']:
        model_c.append('    ' + stmt(st)); S.append(('m', 'nx', st))
    for st in md['copies']:
        model_c.append('    ' + stmt(st)); S.append(('m', 'cp', st))
    model_c.append('}')
    model_c.append('static void model_init_regs(void) {')
    for r in mnames:
        if mregs[r] in '01':
            model_c.append('    M[%d] = V%s;' % (mi[r], mregs[r]))
        else:
            model_c.append('    M[%d] = VX;' % mi[r])
    model_c.append('    for (int i = 0; i < %d; i++) NN[i] = VX;' % len(nnames))
    model_c.append('    c4_ = VX;')
    model_c.append('}')
    S.append(('mregs', tuple((r, mregs[r]) for r in mnames)))
    S.append(('model', md['clk'], md['init'], ir.get('gs_half0')))
    if has_model and ir.get('gs_half0') is None:
        raise SystemExit('no gs_half')

    # ---- RAMB18E1 (port A) -- after every other section, so that a route without RAMs keeps its layout and hash
    rams = ext.ram_cells(cells)
    DB_RAM = len(D)
    ram_pin, ram_outs, ram_st = [], [], []
    FO_RAM, FO_RMON, FO_RBUSY, FO_KWIN = 7, 8, 9, 12
    for r, (name, st, dl, cls, outs, pb) in enumerate(rams):
        D.extend(dl)
        flat = []
        for c, nets in enumerate(cls):
            for n in nets:
                flat.append(sid[n] if n else 0xffffffff)
            for n in dict.fromkeys(x for x in nets if x):
                fo[n].append((FO_RAM, r * 8 + c))
        ram_pin.append(flat)
        ram_outs.append([sid[n] if n else 0xffffffff for n in outs])
        ram_st.append((name, st['IS_CLKARDCLK_INVERTED'], st['IS_ENARDEN_INVERTED'], st['IS_RSTRAMARSTRAM_INVERTED'], st['INIT_A'], st['SRVAL_A']))
        S.append(('ram', ram_st[-1], tuple(tuple(c) for c in cls), tuple(outs)))
    # ---- stage 5: RAMB18E1 port B (PORTB = 1); a route without one keeps its layout and hash
    DB_RAMB = len(D)
    FO_RAMB = 11
    ramb_idx, ramb_pin, ramb_inv = [], [], []
    for r, (name, st, dl, cls, outs, pb) in enumerate(rams):
        if pb is None:
            ramb_idx.append(255)
            continue
        ramb_idx.append(len(ramb_pin))
        invc, inve, dlb, clsb = pb
        D.extend(dlb)
        flat = []
        for c, nets in enumerate(clsb):
            for n in nets:
                flat.append(sid[n] if n else 0xffffffff)
            for n in dict.fromkeys(x for x in nets if x):
                fo[n].append((FO_RAMB, r * 8 + c))
        ramb_pin.append(flat)
        ramb_inv.append(invc | inve << 1)
        S.append(('ramb', r, invc, inve, tuple(tuple(c) for c in clsb)))
    # ---- DSP48E1 (ext.dsp_cells: the checked configuration only); 48 specify-path delays per cell
    dsps = ext.dsp_cells(cells)
    DB_DSP = len(D)
    FO_DSP = 10
    dsp_pin, dsp_outs, dsp_cfg, dsp_ctlo = [], [], [], []
    for k, (name, zmux, acasc, dpins, douts, dl, preg, bcx) in enumerate(dsps):
        bcasc, dport = bcx & 1, bcx >> 1 & 1
        D.extend(dl)
        dsp_pin.append([sid[n] if n else 0xffffffff for n in dpins[:233]])
        dsp_outs.append([sid[n] if n else 0xffffffff for n in douts])
        # bit 5: prims.v's g_reg (stage 5: AREG = BREG = 1 ...), bit 6: PREG
        # bit 7 (stage 5b): BREG = BCASCREG = 0, b2 = b_used
        # bit 8 in a combinational cell (stage 6): BCASC = 1, b_used = BCIN
        # bit 9 in a combinational cell (stage 7): DPORT = 1, the multiplier's A operand is D + a_used[24:0]
        # bit 10 in a registered cell (stage 7): MREG = 1, mv = the var mr
        dsp_cfg.append(zmux | acasc << 4 | ((1 << 5 | (preg & 1) << 6 | (preg >> 1 & 1) << 7 | (preg >> 2 & 1) << 8 | (preg >> 3 & 1) << 10) if preg >= 0 else bcasc << 8 | dport << 9))
        dsp_ctlo.append(sum(1 << c for c, n in enumerate(dpins[233:]) if not n))     # unconnected CE / RST pins (z)
        for i, n in enumerate(dpins):
            if n:
                fo[n].append((FO_DSP, k * 256 + i))
        # a combinational cell keeps stage 3's hash term (+ 'bcasc' with BCASC = 1, stage 6; + 'dport' with DPORT = 1, stage 7);
        # a registered one stage 5's (+ 'mreg' with MREG = 1, stage 7)
        S.append(('dsp', name, zmux, acasc, tuple(dpins[:233]), tuple(douts)) + ((('reg', preg & 1, tuple(dpins[233:])) + (('b0',) if preg >= 0 and preg >> 1 & 1 else ()) + (('bcasc',) if preg >= 0 and preg >> 2 & 1 else ()) + (('mreg',) if preg >= 0 and preg >> 3 & 1 else ()),) if preg >= 0 else (('bcasc',) if bcasc else ()) + (('dport',) if dport else ())))
    # the runtime's ordering argument needs: every input pin a constant or an ICBUF's var (`reg o = 1'bx`, whose
    # time-0 store uses up vvp's needs_init) read by this DSP pin alone; every output driven by the DSP alone
    icset = set(pt['O'] for typ, name, pd, pt, ln in ics)
    cset = {"1'b0", "1'b1"} | set(pt['Y'] for typ, name, pd, pt, ln in by['PSEUDO_VCC'] + by['PSEUDO_GND'])
    for k, (name, zmux, acasc, dpins, douts, dl, preg, bcx) in enumerate(dsps):
        bcasc, dport = bcx & 1, bcx >> 1 & 1
        # stage 7: with the pre-adder D is an operand too (the sum's port 0: an open D pin is z, a tie-off unchecked)
        used = {'ACIN' if acasc else 'A', 'BCIN' if bcasc else 'B'} | ({'PCIN'} if zmux else set()) | ({'D'} if dport else set())
        for i, n in enumerate(dpins):
            if not n and ext.DSP_PIN_GROUP[i] in used:
                # an open operand pin is z: a_used / b_used pass it to ACOUT / BCOUT in vvp, x here (stage 6)
                raise SystemExit('DSP48E1 %s: operand pin %d (%s) open: not covered' % (name, i, ext.DSP_PIN_GROUP[i]))
            if n in cset and ext.DSP_PIN_GROUP[i] in used:
                # a tie-off on an operand: vvp propagates it in its init phase, gensim at time 0 -- same values, but the
                # order of the resulting modpath events against time-0 events has not been checked on any route
                raise SystemExit('DSP48E1 %s: operand pin %d (%s) tied to %s: not covered' % (name, i, ext.DSP_PIN_GROUP[i], n))
            if n and n not in cset:
                if n not in icset or [f for f in fo[n] if f[0] != FO_DSP] or len(fo[n]) != 1:
                    raise SystemExit('DSP48E1 %s: input pin %d net %s is not an ICBUF output read by this pin alone' % (name, i, n))
        for n in douts:
            if n and (n in icset or n in cset):
                raise SystemExit('DSP48E1 %s: output net %s has another driver' % (name, n))
    # ---- dyn38_mem.v's slices (GENSIM_HOST=dyn38): call j's arrays into / out of these RAMs' mem (bench_dyn.c)
    dm = []
    if host == 'dyn38':
        _, dm = ext.dynmem_parse(os.environ['GENSIM_DYN_MEM'], DYN_MEM_SHA, [r[0] for r in rams])
        if dm:      # a route without memories keeps its hash
            S.append(('dynmem', tuple(dm)))
    # ---- the runt monitor (runt_mon.v beside the netlist): TLMAX is this corner's, so it is a delay
    DB_RMON = len(D)
    if rmon:
        D.append(rmon['tlmax'])
        for k, n in enumerate(rmon['nets']):
            fo[n].append((FO_RMON, k))
        fo[rmon['busy']].append((FO_RBUSY, 0))
        S.append(('rmon', rmon['skel'], rmon['busy'], tuple(rmon['nets']), tuple(rmon['ck']), tuple(rmon['cn']), tuple(rmon['nm'])))
    # ---- the kernel-window monitor (kwin_mon.v beside the netlist; cells/gls/ps/gen_kwin_mon.py): no delay, one wake per
    # net (a route without it keeps its hash)
    if kwin:
        fo[kwin['req']].append((FO_KWIN, 0))
        fo[kwin['done']].append((FO_KWIN, 1))
        fo[kwin['ack']].append((FO_KWIN, 2))
        S.append(('kwin', kwin['skel'], kwin['req'], kwin['done'], kwin['ack']))
    if host != 'ps7_bench':
        S.append(('host', host) + (('wide',) if dyn_wide else ()))
    h = hashlib.sha256(repr(S).encode()).hexdigest()
    lay = dict(N_IC=len(ics), DB_LUT=DB_LUT, DB_MUX=DB_MUX, DB_C4=DB_C4, DB_FF=DB_FF, DB_LAT=DB_LAT, DB_BUFG=DB_BUFG,
               DB_OUTQ=DB_OUTQ, DB_RAM=DB_RAM, DB_RAMB=DB_RAMB, DB_DSP=DB_DSP, DB_RMON=DB_RMON, N_DLY=len(D))
    data = dict(sigs=sigs, fo=fo, sid=sid, ic_in=ic_in, ic_out=ic_out, pins=pins, lut_init=lut_init, lut_out=lut_out,
                lut_flags=lut_flags, lut_fb=lut_fb, lut_seed=lut_seed, mux_out=mux_out, c4_out=c4_out, c4_used=c4_used,
                ff_out=ff_out, ff_init=ff_init, ff_srval=ff_srval, ff_async=ff_async, ff_seed=ff_seed, lat_out=lat_out,
                lat_init=lat_init, lat_srval=lat_srval, lat_ghigh=lat_ghigh, bufg_out=bufg_out, consts=consts,
                psmap=psmap, model_c=model_c, nm=len(mnames), nn=len(nnames), gs_half0=ir.get('gs_half0') or 0, has_model=has_model, host=host, dyn_wide=dyn_wide,
                gs_init=md['init'], ram_pin=ram_pin, ram_outs=ram_outs, ram_st=ram_st, ramb_idx=ramb_idx, ramb_pin=ramb_pin, ramb_inv=ramb_inv, rmon=rmon, kwin=kwin, dsp_pin=dsp_pin, dsp_outs=dsp_outs, dsp_cfg=dsp_cfg, dsp_ctlo=dsp_ctlo, dm=dm, vcd=vcd)
    return h, D, lay, data


# ---------------------------------------------------------------------------------------------- GENSIM_VCD
VK_SIG, VK_PARAM, VK_M, VK_NN, VK_MO, VK_C4, VK_GH, VK_GT, VK_ALIAS = range(9)


def vcd_bits(v, w):
    """iverilog's VCD vector text: the value in binary, leading zeros stripped down to one (sys_vcd.c truncate_bitvec)"""
    s = format(v, '0%db' % w).lstrip('0')
    return s or '0'


def vcd_layout(ir, sigs, sid, consts, by, mi, ni, mo2sig, has_model, host):
    """The variables iverilog 12's $dumpvars(1, tb_ps.dut) writes for this netlist, in its order (checked against vvp's
    dump.vcd byte for byte on the routes of research/data/speed/gen/vcd/):
      - wires: every declared net something connects (iverilog's nodangle drops the rest: gen_sim.py's `used` set).  The
        nets whose driver vvp resolves at once (a functor of the dut scope, written before the scope's .net lines) come
        first in name order: the model's `assign n = mo_n` targets (a BUFZ), the constant-driven nets (PSEUDO_GND /
        PSEUDO_VCC, the PS7 model's FCLKCLK1-3) and the DSP48E1 outputs with a specify path (P, PCOUT, ACOUT, BCOUT: the
        dut scope's BUFT after the path; prims.v's only specify block compiled with GLS_FID + GLS_TRANSPORT_IC); then
        every other net (its driver a functor of the cell's scope, read later: vvp resolves those last-in first-out) in
        reverse name order;
      - parameters (the model's Lc_ LUT tables), in name order;
      - registers (m_ / n_ / mo_ / c4_ and the time variables gs_half / gs_tprev), in name order.
    The whole netlist (netlist_baked.v, no gsplit model: whole_dump.sh) has only nets, under the same rules.
    Identifiers are iverilog's: each variable a new one (a counter in base 94, least significant digit first, from '!'),
    except a variable on a nexus that already has one.  That happens to `mo_n` when net n is named by a hierarchical
    reference (fullstack_dump.sh's keep.v: tb_ps.dut.<bridge_i.mem_busy's net>; GENSIM_VCD_XMR lists them): iverilog then
    compiles `assign n = mo_n` to n being mo_n's own net (no BUFZ), so $var mo_n repeats n's identifier, takes no new
    one, and is written once, as n (checkpoint and changes).  A hierarchically named net driven otherwise: refused."""
    if host != 'ps7_bench':
        raise SystemExit('GENSIM_VCD: only the ps7_bench host is covered')
    wires = [s for s in sigs if s not in ("1'b0", "1'b1")]
    first = set(a for a, b in ir['assigns'])
    first |= set(sigs[c[0]] for c in consts) - {"1'b0", "1'b1"}
    ps = by['PS7_PS7'][0][3]
    first |= set(ps[p] for p in ('FCLKCLK1', 'FCLKCLK2', 'FCLKCLK3') if ps.get(p))
    for typ, name, pd, pt, ln in by.get('DSP48E1_DSP48E1', ()):
        first |= set(x for p, x in pt.items() if re.sub(r'\d+$', '', p) in ('P', 'PCOUT', 'ACOUT', 'BCOUT'))
    order = sorted(w for w in wires if w in first) + sorted((w for w in wires if w not in first), reverse=True)
    vs = [('wire', 1, w, VK_SIG, sid[w]) for w in order]
    lp = ir['lparams']
    pnames = sorted(lp)
    vs += [('parameter', lp[p][0], p, VK_PARAM, k) for k, p in enumerate(pnames)]
    mregs = ir.get('mregs') or {}
    asg = dict(ir['assigns'])
    alias = {}                                  # mo_ register -> the hierarchically named net it is
    for x in os.environ.get('GENSIM_VCD_XMR', '').split():
        if x not in sid or asg.get(x) not in mregs or not asg[x].startswith('mo_'):
            raise SystemExit('GENSIM_VCD: hierarchical reference to %s, a net the model does not drive: not covered' % x)
        alias[asg[x]] = x
    sig_of_mo = {}
    for r in mregs:
        if r.startswith('mo_'):
            if r not in mo2sig:
                raise SystemExit('GENSIM_VCD: register %s drives no net (not modelled)' % r)
            sig_of_mo[r] = mo2sig[r]
    for r in sorted(list(mregs) + (['gs_half', 'gs_tprev'] if has_model else [])):
        if r in mi: vs.append(('reg', 1, r, VK_M, mi[r]))
        elif r in ni: vs.append(('reg', 1, r, VK_NN, ni[r]))
        elif r in alias: vs.append(('reg', 1, r, VK_ALIAS, None))
        elif r in sig_of_mo: vs.append(('reg', 1, r, VK_MO, sig_of_mo[r]))
        elif r == 'c4_': vs.append(('reg', 1, r, VK_C4, 0))
        elif r == 'gs_half': vs.append(('reg', 64, r, VK_GH, 0))
        elif r == 'gs_tprev': vs.append(('reg', 64, r, VK_GT, 0))
        else: raise SystemExit('GENSIM_VCD: register %s not covered' % r)
    var = {v[2]: k for k, v in enumerate(vs)}
    vs = [v if v[3] != VK_ALIAS else v[:4] + (var[alias[v[2]]],) for v in vs]   # VK_ALIAS: idx = the net's variable
    sig2var = [0xffffffff] * len(sigs)
    sig2mo = [0xffffffff] * len(sigs)
    for k, v in enumerate(vs):
        if v[3] == VK_SIG: sig2var[v[4]] = k
        elif v[3] == VK_MO: sig2mo[v[4]] = k
    pval = [vcd_bits(lp[p][1], lp[p][0]) for p in pnames]
    return dict(vs=vs, var=var, sig2var=sig2var, sig2mo=sig2mo, pval=pval)


def vcd_code(v, nsig):
    """net_gen.c's GENSIM_VCD block: the variable table and the model's change-noting assignments (rt.c writes the file)"""
    vs = v['vs']
    o = ['#define GENSIM_VCD 1', '#define VCD_NV %du' % len(vs), '#define VCD_NP %du' % len(v['pval'])]
    o.append(arr('vcd_kind', 'uint8_t', [x[3] for x in vs], per=32))
    o.append(arr('vcd_idx', 'uint32_t', [x[4] for x in vs], fmt='%du'))
    o.append(arr('vcd_width', 'uint8_t', [x[1] for x in vs], per=32))
    o.append(arr('vcd_sig2var', 'uint32_t', v['sig2var'], fmt='%du'))
    o.append(arr('vcd_sig2mo', 'uint32_t', v['sig2mo'], fmt='%du'))
    o.append('static const char *const vcd_name[%d] = {' % len(vs))
    for i in range(0, len(vs), 16):
        o.append('  ' + ', '.join('"%s"' % x[2] for x in vs[i:i + 16]) + ',')
    o.append('};')
    o.append('static const char *const vcd_pval[%d] = {' % max(1, len(v['pval'])))
    for i in range(0, len(v['pval']), 8):
        o.append('  ' + ', '.join('"%s"' % x for x in v['pval'][i:i + 8]) + ',')
    o.append('};')
    o.append('static void vcd_note(uint32_t k);')
    o.append('#define VSET(l, k, e) do { v4 v_ = (e); if (v_ != (l)) { (l) = v_; vcd_note(k); } } while (0)')
    o.append('#define VLUT(l, k, known, e) do { VSET(l, k, (known) ? (e) : VX); if ((l) == VX) VSET(l, k, e); } while (0)')
    return o


def arr(name, ctype, xs, per=16, fmt='%d'):
    out = ['static const %s %s[%d] = {' % (ctype, name, max(1, len(xs)))]
    for i in range(0, len(xs), per):
        out.append('  ' + ', '.join(fmt % x for x in xs[i:i + per]) + ',')
    if not xs:
        out.append('  0')
    out.append('};')
    return '\n'.join(out)


def write_code(h, D, lay, d, outdir):
    o = []
    o.append('// AUTO-GENERATED by gen_sim.py -- the route part of the compiled GLS simulator')
    o.append('#define STRUCT_HASH "%s"' % h)
    for k, v in lay.items():
        o.append('#define %s %du' % (k, v))
    N = dict(N_SIG=len(d['sigs']), N_PIN=len(d['pins']), N_LUT=len(d['lut_init']), N_MUX=len(d['mux_out']),
             N_C4=len(d['c4_used']), N_FF=len(d['ff_out']), N_LAT=len(d['lat_out']), N_CONST=len(d['consts']))
    for k, v in N.items():
        o.append('#define %s %du' % (k, v))
    o.append('#define N_C4ARC %du' % len(C4_ARCS))
    o.append('#define SAMP_MUX0 (N_LUT * 4)')
    o.append('#define SAMP_C40 (SAMP_MUX0 + N_MUX)')
    o.append('#define GS_HALF0 %dULL' % d['gs_half0'])
    o.append('#define HAS_MODEL %d' % (1 if d['has_model'] else 0))
    if d['host'] == 'dyn38':
        o.append('#define HOST_DYN38 1')
        if d['dyn_wide']:
            o.append('#define DYN_WIDE 1')
    o.append('#define GS_INIT_T %dULL' % d['gs_init'])
    o.append('enum { FO_IC = 1, FO_PIN = 2, FO_BUF = 3, FO_MCLK = 4, FO_BCLK = 5, FO_NET = 6, FO_RAM = 7, FO_RMON = 8, FO_RBUSY = 9, FO_DSP = 10, FO_RAMB = 11, FO_KWIN = 12 };')
    o.append('enum { PT_LUT = 1, PT_MUX = 2, PT_C4 = 3, PT_FF = 4, PT_LAT = 5, PT_BUFG = 6 };')
    o.append('enum { LF_O5 = 1, LF_META = 2 };')
    # fanout CSR; a net's ICBUF threads become ONE FO_NET entry (at the first ICBUF's place): they are woken by the
    # same change, appended back to back and run back to back in vvp, so one event running them in order is the same
    start, acts = [], []
    nstart, nic = [], []
    for s in d['sigs']:
        start.append(len(acts))
        nstart.append(len(nic))
        seen = False
        for kind, i in d['fo'].get(s, []):
            if kind == 1:
                nic.append(i)
                if not seen:
                    acts.append((6 << 26) | d['sid'][s])
                    seen = True
            else:
                acts.append((kind << 26) | i)
    start.append(len(acts))
    nstart.append(len(nic))
    o.append(arr('net_ic_start', 'uint32_t', nstart))
    o.append(arr('net_ic', 'uint32_t', nic))
    # the pin thread reading each ICBUF's output (none for a PS7 input), and whether the ICBUF + that thread may be
    # collapsed into the pin-copy NBA (consumers that are pure functions behind a 1 ps sampler: LUT, MUX, CARRY4, LAT)
    rd = {}
    for p_i, (pt, cell, k, sg) in enumerate(d['pins']):
        rd.setdefault(sg, []).append(p_i)
    icp, icc = [], []
    for k, w in enumerate(d['ic_out']):
        r = rd.get(w, [])
        if len(r) > 1:
            raise SystemExit('w-net read by %d pins' % len(r))
        if r:
            icp.append(r[0]); icc.append(1 if d['pins'][r[0]][0] in (1, 2, 3, 5) else 0)
        else:
            icp.append(0xffffffff); icc.append(0)
    o.append(arr('ic_pin', 'uint32_t', icp, fmt='%du'))
    o.append(arr('ic_coll', 'uint8_t', icc, per=32))
    o.append(arr('fo_start', 'uint32_t', start))
    o.append(arr('fo_act', 'uint32_t', acts, fmt='%du'))
    o.append(arr('ic_in', 'uint32_t', d['ic_in']))
    o.append(arr('ic_out', 'uint32_t', d['ic_out']))
    o.append(arr('pin_type', 'uint8_t', [p[0] for p in d['pins']], per=32))
    o.append(arr('pin_cell', 'uint32_t', [p[1] for p in d['pins']]))
    o.append(arr('pin_k', 'uint8_t', [p[2] for p in d['pins']], per=32))
    o.append(arr('pin_sig', 'uint32_t', [p[3] for p in d['pins']]))
    o.append(arr('lut_init', 'uint64_t', d['lut_init'], per=6, fmt='0x%016xULL'))
    o.append(arr('lut_out', 'uint32_t', d['lut_out'], fmt='%du'))
    o.append(arr('lut_flags', 'uint8_t', d['lut_flags'], per=32))
    o.append(arr('lut_fb', 'uint8_t', d['lut_fb'], per=32))
    o.append(arr('lut_seed', 'uint32_t', d['lut_seed']))
    o.append(arr('mux_out', 'uint32_t', d['mux_out'], fmt='%du'))
    o.append(arr('c4_out', 'uint32_t', d['c4_out'], fmt='%du'))
    o.append(arr('c4_used', 'uint8_t', d['c4_used']))
    # c4_arc[in][out]
    rows = []
    for p in CARRY_INS:
        row = []
        for on in CARRY_OUTS:
            row.append(C4_ARC_IDX['T%s%s' % (p, on)] if p in CARRY_DEPS[on] else -1)
        rows.append('{' + ', '.join(str(x) for x in row) + '}')
    o.append('static const int8_t c4_arc[10][8] = {' + ', '.join(rows) + '};')
    o.append(arr('ff_out', 'uint32_t', d['ff_out']))
    o.append(arr('ff_init', 'uint8_t', d['ff_init']))
    o.append(arr('ff_srval', 'uint8_t', d['ff_srval']))
    o.append(arr('ff_async', 'uint8_t', d['ff_async']))
    o.append(arr('ff_seed', 'uint32_t', d['ff_seed']))
    o.append(arr('lat_out', 'uint32_t', d['lat_out']))
    o.append(arr('lat_init', 'uint8_t', d['lat_init']))
    o.append(arr('lat_srval', 'uint8_t', d['lat_srval']))
    o.append(arr('lat_ghigh', 'uint8_t', d['lat_ghigh']))
    o.append('static const uint32_t bufg_out = %d;' % d['bufg_out'])
    o.append(arr('const_sig', 'uint32_t', [c[0] for c in d['consts']]))
    o.append(arr('const_val', 'uint8_t', [c[1] for c in d['consts']]))
    pm = d['psmap']
    def ps(name, ports):
        o.append(arr(name, 'uint32_t', [pm[p] for p in ports], fmt='%du'))
    ps('ps_fclk', ['FCLKCLK%d' % i for i in range(4)])
    ps('ps_araddr', ['MAXIGP0ARADDR%d' % i for i in range(32)])
    ps('ps_awaddr', ['MAXIGP0AWADDR%d' % i for i in range(32)])
    ps('ps_wdata', ['MAXIGP0WDATA%d' % i for i in range(32)])
    ps('ps_arid', ['MAXIGP0ARID%d' % i for i in range(12)])
    ps('ps_awid', ['MAXIGP0AWID%d' % i for i in range(12)])
    ps('ps_wstrb', ['MAXIGP0WSTRB%d' % i for i in range(4)])
    ps('ps_bid', ['MAXIGP0BID%d' % i for i in range(12)])
    ps('ps_rid', ['MAXIGP0RID%d' % i for i in range(12)])
    ps('ps_rdata', ['MAXIGP0RDATA%d' % i for i in range(32)])
    for p, n in [('MAXIGP0ARESETN', 'ps_aresetn'), ('MAXIGP0ARVALID', 'ps_arvalid'), ('MAXIGP0AWVALID', 'ps_awvalid'),
                 ('MAXIGP0BREADY', 'ps_bready'), ('MAXIGP0RREADY', 'ps_rready'), ('MAXIGP0WVALID', 'ps_wvalid'),
                 ('MAXIGP0BVALID', 'ps_bvalid'), ('MAXIGP0RVALID', 'ps_rvalid'), ('MAXIGP0ACLK', 'ps_aclk')]:
        o.append('static const uint32_t %s = %du;' % (n, pm[p]))
    # names (trace)
    o.append('static const char *const SIGN[%d] = {' % len(d['sigs']))
    for i in range(0, len(d['sigs']), 16):
        o.append('  ' + ', '.join('"%s"' % s.replace("'", "") for s in d['sigs'][i:i + 16]) + ',')
    o.append('};')
    o.append('static inline const char *sig_name(uint32_t s) { return SIGN[s]; }')
    # RAMB18E1
    o.append('#define N_RAM %du' % len(d['ram_pin']))
    o.append(arr('ram_pin', 'uint32_t', [x for r in d['ram_pin'] for x in r] or [0], fmt='%du'))
    o.append(arr('ram_outs', 'uint32_t', [x for r in d['ram_outs'] for x in r] or [0], fmt='%du'))
    o.append(arr('ram_inv', 'uint8_t', [r[1] | r[2] << 1 | r[3] << 2 for r in d['ram_st']] or [0]))
    o.append(arr('ram_initv', 'uint32_t', [r[4] for r in d['ram_st']] or [0]))
    o.append(arr('ram_srval', 'uint32_t', [r[5] for r in d['ram_st']] or [0]))
    o.append('#define N_RAMB %du' % len(d['ramb_pin']))
    o.append(arr('ramb_idx', 'uint8_t', d['ramb_idx'] or [255]))
    o.append(arr('ramb_pin', 'uint32_t', [x for r in d['ramb_pin'] for x in r] or [0], fmt='%du'))
    o.append(arr('ramb_inv', 'uint8_t', d['ramb_inv'] or [0]))
    o.append('static const char *const RAM_NAME[%d] = {%s};' % (max(1, len(d['ram_st'])), ', '.join('"%s"' % r[0] for r in d['ram_st']) or '0'))
    # DSP48E1
    o.append('#define N_DSP %du' % len(d['dsp_pin']))
    o.append(arr('dsp_pin', 'uint32_t', [x for r in d['dsp_pin'] for x in r] or [0], fmt='%du'))
    o.append(arr('dsp_outs', 'uint32_t', [x for r in d['dsp_outs'] for x in r] or [0], fmt='%du'))
    o.append(arr('dsp_cfg', 'uint16_t', d['dsp_cfg'] or [0]))
    o.append(arr('dsp_ctlo', 'uint16_t', d['dsp_ctlo'] or [0]))
    # dyn38_mem.v's slices (bench_dyn.c): memref name, slice, RAM, the source lines of its $readmemh / $writememh
    dm = d['dm']
    o.append('#define DM_N %du' % len(dm))
    o.append('static const char *const dm_name[%d] = {%s};' % (max(1, len(dm)), ', '.join('"%s"' % x[0] for x in dm) or '0'))
    o.append(arr('dm_k', 'uint32_t', [x[1] for x in dm] or [0]))
    o.append(arr('dm_ram', 'uint32_t', [x[2] for x in dm] or [0]))
    o.append(arr('dm_fline', 'uint32_t', [x[3] for x in dm] or [0]))
    o.append(arr('dm_dline', 'uint32_t', [x[4] for x in dm] or [0]))
    # runt monitor
    rm = d['rmon']
    o.append('#define RM_N %du' % (rm['nn'] if rm else 0))
    o.append('#define RM_NC %du' % (rm['nc'] if rm else 0))
    if not rm:
        o.append('static const uint32_t rm_net[1] = {0}; static const uint8_t rm_ck[1] = {0}; static const uint32_t rm_busy = 0;')
        o.append('static const char *const rm_cn[1] = {0}; static const char *const rm_nm[1] = {0};')
    if rm:
        o.append(arr('rm_net', 'uint32_t', [d['sid'][n] for n in rm['nets']], fmt='%du'))
        o.append(arr('rm_ck', 'uint8_t', rm['ck'], per=32))
        o.append('static const uint32_t rm_busy = %du;' % d['sid'][rm['busy']])
        o.append('static const char *const rm_cn[%d] = {%s};' % (rm['nc'], ', '.join('"%s"' % c for c in rm['cn'])))
        o.append('static const char *const rm_nm[%d] = {' % rm['nn'])
        for x in rm['nm']:
            o.append('  "%s",' % x.replace('\\', '\\\\').replace('"', '\\"'))
        o.append('};')
    # kernel-window monitor (kwin_mon.v)
    kw = d['kwin']
    o.append('#define KW_ON %d' % (1 if kw else 0))
    o.append('static const uint32_t kw_net[3] = {%du, %du, %du};' % ((d['sid'][kw['req']], d['sid'][kw['done']], d['sid'][kw['ack']]) if kw else (0, 0, 0)))
    # model
    tab = list(o)     # the tables alone, for the split pair below
    o.append('static v4 M[%d], NN[%d], c4_;' % (max(1, d['nm']), max(1, d['nn'])))
    o.append('static v4 *val; static int32_t *DLY;')
    o.append('static void set_sig(uint32_t s, v4 v);')
    o.append('static inline v4 k_tern(v4 c, v4 a, v4 b); static inline v4 k_or(v4 a, v4 b); static inline v4 k_xor(v4 a, v4 b);')
    o.append('static inline v4 lut6v(uint64_t, v4, v4, v4, v4, v4, v4); static inline v4 lut5v(uint64_t, v4, v4, v4, v4, v4);')
    o.append('static inline void nba(uint64_t d, uint32_t code, uint32_t a, uint32_t b);')
    o.append('enum { K_SIG_ = 1 };')
    if d['vcd'] is not None:
        o.extend(vcd_code(d['vcd'], len(d['sigs'])))
    o.extend(d['model_c'])
    os.makedirs(outdir, exist_ok=True)
    with open(os.path.join(outdir, 'net_gen.c'), 'w') as f:
        f.write('\n'.join(o) + '\n')
    # genfast (2026-12-23): the same program as two translation units, for gensim.sh.  gcc's time on a split route is
    # the cycle model (the bench harness: 33 of 34 s at -O1 on digitsum), and the model's text is the same on every rung
    # and draw of a route (only lut_init / the delays differ), so gensim.sh compiles model_gen.c ONCE per text (an object
    # keyed by it) and only net_tab.c (net_gen.c without the model's bodies: tables + prototypes) per structure.
    # net_gen.c above is unchanged (other recipes compile it alone).  Not written for the VCD build or a netlist without
    # the model (Dynamatic's host): nothing to share there.
    for f in ('net_tab.c', 'model_gen.c'):
        if os.path.exists(os.path.join(outdir, f)):
            os.remove(os.path.join(outdir, f))
    if d['has_model'] and d['vcd'] is None:
        protos = ['void gs_comb(void);', 'void gs_async(void);', 'void gs_ocomb(void);', 'void gs_outq(int nowf);',
                  'void gs_outc(void);', 'void gs_nexts(void);', 'void model_init_regs(void);']
        tab += ['#define GS_MODEL_SPLIT 1', 'extern v4 M[], NN[], c4_;', 'v4 *val; int32_t *DLY;',
                'static void set_sig(uint32_t s, v4 v);',
                'static inline void nba(uint64_t d, uint32_t code, uint32_t a, uint32_t b);',
                'enum { K_SIG_ = 1 };'] + protos
        m = ['// AUTO-GENERATED by gen_sim.py -- the gsplit cycle model of net_gen.c as its own translation unit',
             '// (gensim.sh: gcc -c -DGS_MODEL_TU rt.c; rt.c includes this file and its 4-state helpers, nothing else)',
             '#define HAS_MODEL 1', '#define GENSIM_VCD 0', '#define DB_OUTQ %du' % lay['DB_OUTQ'],
             'v4 M[%d], NN[%d], c4_;' % (max(1, d['nm']), max(1, d['nn'])),
             'extern v4 *val; extern int32_t *DLY;',
             'void gsx_set_sig(uint32_t s, v4 v); void gsx_nba(uint64_t d, uint32_t code, uint32_t a, uint32_t b);',
             '#define set_sig gsx_set_sig', '#define nba gsx_nba',
             'static inline v4 k_tern(v4 c, v4 a, v4 b); static inline v4 k_or(v4 a, v4 b); static inline v4 k_xor(v4 a, v4 b);',
             'static inline v4 lut6v(uint64_t, v4, v4, v4, v4, v4, v4); static inline v4 lut5v(uint64_t, v4, v4, v4, v4, v4);',
             'enum { K_SIG_ = 1 };'] + protos
        for l in d['model_c']:
            if l.startswith('static void gs_') or l.startswith('static void model_init_regs('):
                l = l[len('static '):]
            m.append(l)
        with open(os.path.join(outdir, 'net_tab.c'), 'w') as f:
            f.write('\n'.join(tab) + '\n')
        with open(os.path.join(outdir, 'model_gen.c'), 'w') as f:
            f.write('\n'.join(m) + '\n')


def write_delays(h, D, path):
    with open(path, 'wb') as f:
        f.write(h.encode()[:64].ljust(64, b'\0'))
        f.write(struct.pack('<I', len(D)))
        f.write(struct.pack('<%di' % len(D), *D))


if __name__ == '__main__':
    mode, net, out = sys.argv[1:4]
    ir = netparse.parse(net)
    h, D, lay, data = build(ir, ext.monitors_beside(net), ext.kwin_beside(net))
    if mode == 'code':
        write_code(h, D, lay, data, out)
        write_delays(h, D, os.path.join(out, 'delays.bin'))
        print('hash %s  sigs %d  pins %d  delays %d' % (h[:16], len(data['sigs']), len(data['pins']), len(D)))
    elif mode == 'delays':
        write_delays(h, D, out)
        print('hash %s  delays %d -> %s' % (h[:16], len(D), out))
    else:
        raise SystemExit('mode?')
