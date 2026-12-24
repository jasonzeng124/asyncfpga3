#!/usr/bin/env python3
"""netparse.py -- parse one cells/gls netlist_split.v (gen.py + gsplit.py output, GLS_FID + GLS_TRANSPORT_IC
build) into a structural IR plus a per-draw delay table.

The IR is what the compiled simulator is generated from; the delay table is what a draw supplies at run time.
Structure = everything except the numbers that come from the SDF (ICBUF D, cell arcs, TLOOP, FF TCKQ/TSU/THD,
BUFG TI0O, gsplit's gs_outq output delays).  A parameter that is not given on an instance takes prims.v's /
fid_core.vh's default, and that default is a delay-table entry like any other (so a draw that sets it is honoured).

Refuses (raises) anything it does not recognise: an unknown cell type, parameter, port, or cycle-model statement.
"""
import re, sys, hashlib

LUT_DEF = 124
MUX_DEF = {'TD0OUT': 104, 'TD1OUT': 104, 'TS0OUT': 273}
CARRY_DEF = dict(
    TCINCO0=271, TCINCO1=157, TCINCO2=228, TCINCO3=114, TCINO0=222, TCINO1=334, TCINO2=239, TCINO3=313,
    TCYINITCO0=271, TCYINITCO1=157, TCYINITCO2=228, TCYINITCO3=114,
    TCYINITO0=222, TCYINITO1=334, TCYINITO2=239, TCYINITO3=313,
    TDI0CO0=100, TDI0CO1=100, TDI0CO2=100, TDI0CO3=100, TDI0O1=100, TDI0O2=100, TDI0O3=100, TDI1CO1=100,
    TDI1CO2=100, TDI1CO3=100, TDI1O2=100, TDI1O3=100, TDI2CO2=100, TDI2CO3=100, TDI2O3=100, TDI3CO3=100,
    TS0CO0=340, TS0CO1=433, TS0CO2=514, TS0CO3=489, TS0O0=223, TS0O1=400, TS0O2=520, TS0O3=584,
    TS1CO1=469, TS1CO2=558, TS1CO3=513, TS1O1=205, TS1O2=558, TS1O3=623, TS2CO2=296, TS2CO3=358,
    TS2O2=228, TS2O3=330, TS3CO3=354, TS3O3=233)
# CARRY4 fid: which input pins each output reads (prims.v GLS_FID CARRY4), in the module's order
CARRY_OUTS = ['O0', 'O1', 'O2', 'O3', 'CO0', 'CO1', 'CO2', 'CO3']
CARRY_INS = ['CIN', 'CYINIT', 'DI0', 'DI1', 'DI2', 'DI3', 'S0', 'S1', 'S2', 'S3']
CARRY_DEPS = {
    'O0': ['CIN', 'CYINIT', 'S0'],
    'O1': ['CIN', 'CYINIT', 'S0', 'S1', 'DI0'],
    'O2': ['CIN', 'CYINIT', 'S0', 'S1', 'S2', 'DI0', 'DI1'],
    'O3': ['CIN', 'CYINIT', 'S0', 'S1', 'S2', 'S3', 'DI0', 'DI1', 'DI2'],
    'CO0': ['CIN', 'CYINIT', 'S0', 'DI0'],
    'CO1': ['CIN', 'CYINIT', 'S0', 'S1', 'DI0', 'DI1'],
    'CO2': ['CIN', 'CYINIT', 'S0', 'S1', 'S2', 'DI0', 'DI1', 'DI2'],
    'CO3': ['CIN', 'CYINIT', 'S0', 'S1', 'S2', 'S3', 'DI0', 'DI1', 'DI2', 'DI3'],
}
FF_KNOWN = {'INIT', 'SRVAL', 'ASYNC', 'TCKQ', 'SEED', 'TSU', 'THD'}
LAT_KNOWN = {'INIT', 'SRVAL', 'GHIGH', 'TCKQ'}

RX_INST = re.compile(r'^\s+(\w+)\s*(#\((.*?)\))?\s+(\w+)\s*\((.*)\);\s*$')
RX_PARAM = re.compile(r"\.(\w+)\(([^()]*)\)")
RX_PORT = re.compile(r"\.(\w+)\(([^()]*)\)")


def pval(s):
    s = s.strip()
    m = re.match(r"^(\d+)'([bhd])([0-9a-fA-F_]+)$", s)
    if m:
        return int(m.group(3).replace('_', ''), {'b': 2, 'h': 16, 'd': 10}[m.group(2)])
    return int(s)


class Net:
    pass


def parse(path):
    lines = open(path).read().split('\n')
    ir = dict(sigs=[], sigidx={}, cells=[], assigns=[], model=None, lparams={}, mregs={}, ps7=None)
    sigidx = ir['sigidx']

    def sig(name):
        if name not in sigidx:
            raise ValueError('undeclared net %r' % name)
        return sigidx[name]

    i = 0
    n = len(lines)
    # header
    while i < n and not lines[i].startswith('module top'):
        i += 1
    i += 1
    model_start = None
    while i < n:
        l = lines[i]
        if l.startswith('  wire '):
            m = re.match(r'^  wire (\w+);$', l)
            if not m:
                raise ValueError('wire? %r' % l)
            sigidx[m.group(1)] = len(ir['sigs'])
            ir['sigs'].append(m.group(1))
        elif l.startswith('  localparam'):
            m = re.match(r"^  localparam \[(\d+):0\] (\w+) = (\d+)'h([0-9a-f]+);$", l)
            if not m:
                raise ValueError('localparam? %r' % l)
            ir['lparams'][m.group(2)] = (int(m.group(1)) + 1, int(m.group(4), 16))
        elif l.startswith('  reg '):
            m = re.match(r"^  reg (\w+)( = 1'b([01x]))?;$", l)
            if not m:
                if l.strip() in ('reg c4_;',):
                    ir['mregs']['c4_'] = 'x'
                else:
                    raise ValueError('reg? %r' % l)
            else:
                ir['mregs'][m.group(1)] = m.group(3) if m.group(3) else 'x'
        elif l.startswith('  assign '):
            m = re.match(r'^  assign (\w+) = (\w+);$', l)
            if not m:
                raise ValueError('assign? %r' % l)
            ir['assigns'].append((m.group(1), m.group(2)))
        elif l.startswith('  function gs_lut6'):
            model_start = i
            break
        elif l.startswith('  //') or l.strip() == '':
            pass
        elif l.startswith('endmodule'):
            break
        else:
            m = RX_INST.match(l)
            if not m:
                raise ValueError('line %d? %r' % (i + 1, l[:200]))
            typ, params, name, ports = m.group(1), m.group(3) or '', m.group(4), m.group(5)
            pd = {k: v for k, v in RX_PARAM.findall(params)}
            pt = {}
            for k, v in RX_PORT.findall(ports):
                pt[k] = v.strip()
            ir['cells'].append((typ, name, pd, pt, i + 1))
        i += 1
    if model_start is not None:
        ir['model'] = parse_model(lines[model_start:], ir)
    return ir


# ---------------------------------------------------------------------------------------------- cycle model
RX = {
    'lut': re.compile(r"^(m_n\d+) = (Lc_\d+)\[\{([^}]*)\}\]; if \(\1 === 1'bx\) \1 = gs_lut6\((.*)\);$"),
    'ffnext': re.compile(r"^(n_n\d+) = \((\w+) === 1'b1\) \? 1'b([01]) : \((\w+) \? (\w+) : (\w+)\);$"),
    'ifeq': re.compile(r"^if \((\w+) === 1'b1\) (m_n\d+) = 1'b([01]);$"),
    'mux': re.compile(r"^(m_n\d+) = (\w+) \? (\w+) : (\w+);$"),
    'c4sel': re.compile(r"^c4_ = (\w+) \? c4_ : (\w+);$"),
    'c4get': re.compile(r"^(m_n\d+) = c4_;$"),
    'c4xor': re.compile(r"^(m_n\d+) = (\w+) \^ c4_;$"),
    'c4init': re.compile(r"^c4_ = (\w+|1'b[01]) \| (1'b[01]);$"),
    'copy': re.compile(r"^(m_n\d+) = (n_n\d+);$"),
    'outq': re.compile(r"^if \(now\) (mo_n\d+) = (m_n\d+); else \1 <= #\((\d+)\) \2;$"),
    'outc': re.compile(r"^(mo_n\d+) = (m_n\d+);$"),
}


def parse_model(lines, ir):
    """the gsplit cycle model: tasks gs_comb / gs_async / gs_ocomb / gs_outq / gs_outc, the initial and the
    posedge always block; each statement into a tuple"""
    tasks = {}
    cur = None
    i = 0
    init = None
    always = None
    while i < len(lines):
        s = lines[i].strip()
        i += 1
        if s.startswith('function gs_lut6'):
            while not lines[i].strip().startswith('endfunction'):
                i += 1
            i += 1
            continue
        m = re.match(r'^task (\w+)(\(input integer now\))?; begin$', s)
        if m:
            cur = m.group(1)
            tasks[cur] = []
            continue
        if s == 'end endtask':
            cur = None
            continue
        if cur is not None:
            tasks[cur].append(parse_stmt(s, ir))
            continue
        if s.startswith('reg ') or s.startswith('assign '):
            m = re.match(r"^reg (\w+)( = 1'b([01x]))?;$", s)
            if m:
                ir['mregs'][m.group(1)] = m.group(3) if m.group(3) else 'x'
                continue
            m = re.match(r'^assign (\w+) = (\w+);$', s)
            if m:
                ir['assigns'].append((m.group(1), m.group(2)))
                continue
            raise ValueError('model decl? %r' % s)
        if s.startswith('time gs_tprev'):
            m = re.match(r'^time gs_tprev = 0, gs_half = (\d+);$', s)
            if not m:
                raise ValueError(s)
            ir['gs_half0'] = int(m.group(1))
            continue
        if s.startswith('initial begin'):
            m = re.match(r'^initial begin #(\d+); gs_comb; gs_async; gs_comb; gs_outq\(1\); gs_outc; end$', s)
            if not m:
                raise ValueError('model initial? %r' % s)
            init = int(m.group(1))
            continue
        if s.startswith('always @(posedge'):
            m = re.match(r'^always @\(posedge (n\d+)\) begin$', s)
            clk = m.group(1)
            body = []
            while True:
                t = lines[i].strip()
                i += 1
                if t == 'end':
                    break
                body.append(t)
            always = (clk, body)
            continue
        if s in ('endmodule', "`default_nettype wire", ''):
            continue
        raise ValueError('model? %r' % s)
    # the always body: fixed frame around the flop next-state / copy statements
    clk, body = always
    head = ['if (gs_tprev > 0) gs_half = ($time - gs_tprev) / 2;', 'gs_tprev = $time;', 'gs_comb;']
    if body[:3] != head:
        raise ValueError('always head %r' % body[:3])
    k = 3
    nexts = []
    while RX['ffnext'].match(body[k]):
        nexts.append(parse_stmt(body[k], ir))
        k += 1
    copies = []
    while RX['copy'].match(body[k]):
        copies.append(parse_stmt(body[k], ir))
        k += 1
    tail = ['gs_async;', 'gs_outq(0);', '#(gs_half);', 'gs_ocomb;', 'gs_outc;']
    if body[k:] != tail:
        raise ValueError('always tail %r' % body[k:])
    return dict(tasks=tasks, init=init, clk=clk, nexts=nexts, copies=copies)


def parse_stmt(s, ir):
    m = RX['lut'].match(s)
    if m:
        dst, lp, idx = m.group(1), m.group(2), [x.strip() for x in m.group(3).split(',')]
        width, init = ir['lparams'][lp]
        # check the fallback call is the same table and pins
        call = m.group(4)
        if width == 64:
            exp = '%s, {%s}' % (lp, ', '.join(idx))
        else:
            exp = '{32\'b0, %s}, {1\'b0, {%s}}' % (lp, ', '.join(idx))
        if call != exp:
            raise ValueError('lut fallback differs: %r vs %r' % (call, exp))
        if len(idx) != (6 if width == 64 else 5):
            raise ValueError('lut width %r' % s)
        return ('lut', dst, init, width, idx)   # idx MSB first: {A6..A1} / {A5..A1}
    m = RX['ffnext'].match(s)
    if m:
        return ('ffnext', m.group(1), m.group(2), int(m.group(3)), m.group(4), m.group(5), m.group(6))
    m = RX['ifeq'].match(s)
    if m:
        return ('ifeq', m.group(1), m.group(2), int(m.group(3)))
    m = RX['c4sel'].match(s)
    if m:
        return ('c4sel', m.group(1), m.group(2))
    m = RX['c4get'].match(s)
    if m:
        return ('c4get', m.group(1))
    m = RX['c4xor'].match(s)
    if m:
        return ('c4xor', m.group(1), m.group(2))
    m = RX['c4init'].match(s)
    if m:
        return ('c4init', m.group(1), m.group(2))
    m = RX['copy'].match(s)
    if m:
        return ('copy', m.group(1), m.group(2))
    m = RX['outq'].match(s)
    if m:
        return ('outq', m.group(1), m.group(2), int(m.group(3)))
    m = RX['outc'].match(s)
    if m:
        return ('outc', m.group(1), m.group(2))
    m = RX['mux'].match(s)
    if m:
        return ('mux', m.group(1), m.group(2), m.group(3), m.group(4))
    raise ValueError('model statement? %r' % s)


if __name__ == '__main__':
    import collections, time
    t0 = time.time()
    ir = parse(sys.argv[1])
    print('parsed in %.1f s' % (time.time() - t0))
    print('sigs', len(ir['sigs']), 'cells', len(ir['cells']), 'assigns', len(ir['assigns']))
    c = collections.Counter(x[0] for x in ir['cells'])
    print(c)
    md = ir['model']
    if md:
        for k, v in md['tasks'].items():
            print('task', k, len(v), collections.Counter(x[0] for x in v))
        print('nexts', len(md['nexts']), 'copies', len(md['copies']), 'clk', md['clk'], 'init', md['init'])
    # params census
    pc = collections.defaultdict(collections.Counter)
    for typ, name, pd, pt, ln in ir['cells']:
        for k in pd:
            pc[typ][k] += 1
    for t in pc:
        print(t, dict(pc[t]))
