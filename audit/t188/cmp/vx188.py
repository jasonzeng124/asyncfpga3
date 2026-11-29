#!/usr/bin/env python3
"""T188, auditor's own extractor (written for this audit; does not import formal's or bdc's code).
Reads bdc's emitted kernel Verilog (top module bdc_quadrec + its bdc_fused_* / bdc_amerge* modules) and formal's Lean
file (`chanNames`, `rules`), builds the token-level graph of each, and compares them unit by unit:
  * bd_link / bd_pipe are taken as token-level identities (parameters and reset state are listed, not modelled);
  * fork / join+steer (= cond_br) / mux / sink / amerge (+ its result/index fork) / fused cells / assign-units
    (constants, extui/extsi reshapes) become rules over channel names (n7_u -> link -> n7 = Lean "7", n0__3 = "0#3");
  * every data wire a unit reads is traced back (through copies and links) to the unit that produced the token's request,
    so a data wire crossed between channels is reported even when the request wiring is right;
  * compute units are compared by evaluation (edge values x edge values + random vectors) of the Verilog datapath against
    the Lean expression under formal's Ops semantics re-implemented here (GcdHwLib.lean Ops.*).
Usage: vx188.py KERNEL.v LEANFILE [--dump]      exit 0 iff every unit matches 1:1."""
import re, sys, random

DUMP = '--dump' in sys.argv
V = re.sub(r'//[^\n]*', '', open(sys.argv[1]).read())
LF = open(sys.argv[2]).read()
mods = {m.group(1): m.group(0) for m in re.finditer(r'\bmodule\s+(\w+)\b.*?\bendmodule\b', V, re.S)}
TOPN = [k for k in mods if k.startswith('bdc_') and not k.startswith(('bdc_fused_', 'bdc_amerge'))]
assert len(TOPN) == 1, TOPN
top = mods[TOPN[0]]
problems = []
def bad(msg): problems.append(msg)

# ---------------------------------------------------------------- Verilog expression evaluator (value, width)
def lex(s):
    toks = re.findall(r"\d+'[hHbBdD][0-9a-fA-F_xXzZ]+|\d+|[A-Za-z_]\w*|==|!=|<=|>=|<<|>>|&&|\|\||[{}()\[\]:,?~^&|+\-<>!]", s)
    return toks
def lit(t):
    m = re.match(r"(\d+)'([hHbBdD])([0-9a-fA-F_]+)$", t)
    if not m: return None
    w = int(m.group(1)); b = {'h': 16, 'b': 2, 'd': 10}[m.group(2).lower()]
    return int(m.group(3).replace('_', ''), b) & ((1 << w) - 1), w
class P:
    def __init__(s, toks, env, widths): s.t, s.i, s.env, s.W = toks, 0, env, widths
    def peek(s): return s.t[s.i] if s.i < len(s.t) else None
    def eat(s, x=None):
        t = s.t[s.i]; s.i += 1
        if x is not None and t != x: raise ValueError(f'expected {x} got {t} in {s.t}')
        return t
    def expr(s):
        c = s.binop(0)
        if s.peek() == '?':
            s.eat('?'); a = s.expr(); s.eat(':'); b = s.expr()
            w = max(a[1], b[1]); return ((a[0] if c[0] else b[0]) & ((1 << w) - 1), w)
        return c
    LEV = [['||'], ['&&'], ['|'], ['^'], ['&'], ['==', '!='], ['<', '>', '<=', '>='], ['<<', '>>'], ['+', '-']]
    def binop(s, lv):
        if lv == len(s.LEV): return s.unary()
        a = s.binop(lv + 1)
        while s.peek() in s.LEV[lv]:
            op = s.eat(); b = s.binop(lv + 1)
            a = s.apply(op, a, b)
        return a
    def apply(s, op, a, b):
        (x, wa), (y, wb) = a, b; w = max(wa, wb); m = (1 << w) - 1
        if op == '+': return ((x + y) & m, w)
        if op == '-': return ((x - y) & m, w)
        if op == '^': return ((x ^ y) & m, w)
        if op == '&': return ((x & y) & m, w)
        if op == '|': return ((x | y) & m, w)
        if op == '<<': return ((x << y) & ((1 << wa) - 1), wa)
        if op == '>>': return (x >> y, wa)
        if op == '==': return (int(x == y), 1)
        if op == '!=': return (int(x != y), 1)
        if op == '<': return (int(x < y), 1)
        if op == '>': return (int(x > y), 1)
        if op == '<=': return (int(x <= y), 1)
        if op == '>=': return (int(x >= y), 1)
        if op == '&&': return (int(bool(x) and bool(y)), 1)
        if op == '||': return (int(bool(x) or bool(y)), 1)
        raise ValueError(op)
    def unary(s):
        t = s.peek()
        if t == '~': s.eat(); v, w = s.unary(); return ((~v) & ((1 << w) - 1), w)
        if t == '!': s.eat(); v, w = s.unary(); return (int(v == 0), 1)
        return s.primary()
    def primary(s):
        t = s.eat()
        if t == '(':
            v = s.expr(); s.eat(')'); return v
        if t == '{':
            first = s.expr()
            if s.peek() == '{':          # replication {n{x}}
                n = first[0]; s.eat('{'); parts = [s.expr()]
                while s.peek() == ',': s.eat(','); parts.append(s.expr())
                s.eat('}'); s.eat('}')
                v, w = s.cat(parts); out, ow = 0, 0
                for _ in range(n): out = (out << w) | v; ow += w
                return (out, ow)
            parts = [first]
            while s.peek() == ',': s.eat(','); parts.append(s.expr())
            s.eat('}'); return s.cat(parts)
        l = lit(t)
        if l: return l
        if re.match(r'\d+$', t): return (int(t), 32)
        if re.match(r'[A-Za-z_]\w*$', t):
            if t not in s.env: raise KeyError(t)
            v, w = s.env[t], s.W[t]
            if s.peek() == '[':
                s.eat('['); hi = int(s.eat())
                lo = hi
                if s.peek() == ':': s.eat(':'); lo = int(s.eat())
                s.eat(']'); return ((v >> lo) & ((1 << (hi - lo + 1)) - 1), hi - lo + 1)
            return (v, w)
        raise ValueError(t)
    def cat(s, parts):
        v, w = 0, 0
        for pv, pw in parts: v = (v << pw) | (pv & ((1 << pw) - 1)); w += pw
        return (v, w)
def veval(expr, env, widths):
    p = P(lex(expr), env, widths); r = p.expr()
    if p.i != len(p.t): raise ValueError(f'trailing tokens in {expr}')
    return r

def decl_widths(text):
    W = {}
    for m in re.finditer(r'\b(?:input|output|inout)?\s*wire\s*(\[(\d+):(\d+)\])?\s*([^;=()]+?)\s*(?:=|;|,\s*\n|\))', text):
        w = int(m.group(2)) - int(m.group(3)) + 1 if m.group(1) else 1
        for n in re.split(r'\s*,\s*', m.group(4).strip()):
            if re.match(r'[A-Za-z_]\w*$', n): W[n] = w
    return W

# ---------------------------------------------------------------- fused module -> python function
def fused_fn(modname):
    M = mods[modname]
    W = decl_widths(M)
    nin = len(re.findall(r'\binput\s+wire\s*(?:\[[^\]]*\])?\s*e\d+_data\b', M))
    defs = [(m.group(1), m.group(2)) for m in re.finditer(r'wire\s*(?:\[\d+:\d+\])?\s*(\w+)\s*=\s*([^;]+);', M)]
    assigns = re.findall(r'assign\s+(\w+)\s*=\s*([^;]+);', M)
    luts = [(int(lit(m.group(1))[0]), m.group(2), m.group(3)) for m in
            re.finditer(r"LUT1\s*#\(\.INIT\(([^)]*)\)\)\s*\w+\s*\(\s*\.I0\((\w+)\)\s*,\s*\.O\((\w+)\)\)", M)]
    # the request side: the LUT1 `uor` on `joined` is the delay's input, not datapath -- drop LUTs reading `joined`
    luts = [l for l in luts if l[1] != 'joined']
    inW = [W[f'e{k}_data'] for k in range(nin)]
    # strictness: the cell's bd_join must take exactly e0..e{n-1} (a missing input would fire without consuming it)
    jm = re.search(r'bd_join\s*#\(\.N\((\d+)\)\)\s*ujoin\s*\(\s*\.rst\(rst\),\s*\.req_in\(\{([^}]*)\}\)', M)
    if not jm or int(jm.group(1)) != nin or set(x.strip() for x in jm.group(2).split(',')) != {f'e{k}_req' for k in range(nin)}:
        bad(f'{modname}: join does not take exactly its {nin} operands')
    def f(vals):
        env = {f'e{k}_data': vals[k] & ((1 << inW[k]) - 1) for k in range(nin)}
        todo = [('d', n, e) for n, e in defs] + [('l', o, (init, i)) for init, i, o in luts] + [('a', n, e) for n, e in assigns]
        for _ in range(len(todo) + 1):
            left = []
            for kind, n, e in todo:
                try:
                    if kind == 'l': env[n] = (e[0] >> env[e[1]]) & 1
                    else: env[n] = veval(e, env, W)[0] & ((1 << W[n]) - 1)
                except KeyError: left.append((kind, n, e))
            todo = left
            if not todo: break
        assert not todo, (modname, todo)
        return env['z_data']
    return nin, inW, W['z_data'], f, defs, assigns

# ---------------------------------------------------------------- top module: instances, assigns
TW = decl_widths(top)
inst = []
for m in re.finditer(r'\b((?:bd|bdc)_\w+)\s*(#\s*\((?:[^()]|\([^()]*\))*\))?\s*(\w+)\s*\(((?:[^()]|\([^()]*\))*)\)\s*;', top):
    typ, par, name, body = m.groups()
    ports = {p: v.strip() for p, v in re.findall(r'\.(\w+)\s*\(([^()]*)\)', body)}
    params = dict(re.findall(r'\.(\w+)\s*\(([^()]*)\)', par or ''))
    inst.append((typ, name, ports, params))
A = [(l.strip(), r.strip()) for l, r in re.findall(r'\bassign\s+([^=;]+?)\s*=\s*([^;]+);', top)]
lists = lambda s: [x.strip() for x in s.strip().strip('{}').split(',')]

alias, dalias, links = {}, {}, []
for typ, name, P_, par in inst:
    if typ in ('bd_link', 'bd_pipe'):
        alias[P_['req_in']] = P_['req_out']
        if P_.get('data_out'): dalias[re.sub(r'\[.*\]$', '', P_['data_out'])] = P_['data_in']
        links.append((name, typ, par.get('W'), par.get('N', '1'), P_['req_in'], P_['req_out'], P_.get('data_in'), P_.get('data_out')))
def canon(r):
    seen = set()
    while r in alias:
        assert r not in seen; seen.add(r); r = alias[r]
    return r
def cname(r):
    r = canon(r)
    m = re.match(r'n_?(\w+?)_req$', r)
    if not m: return '@' + r
    return re.sub(r'__(\d+)', r'#\1', m.group(1))

# data drivers: follow copies (assign X_data = Y_data) and links back to a root
dcopy = {}
for l, r in A:
    if re.match(r'\w+_data(\[\d+:\d+\])?$', l) and re.match(r'[A-Za-z_]\w*$', r):
        dcopy[re.sub(r'\[.*\]$', '', l)] = r
def droot(d):
    d = re.sub(r'\[.*\]$', '', d)
    seen = set()
    while True:
        assert d not in seen; seen.add(d)
        if d in dalias: d = re.sub(r'\[.*\]$', '', dalias[d]); continue
        if d in dcopy: d = dcopy[d]; continue
        return d

units = []          # (kind, ins..., meta) over canonical req nets
prod_data = {}      # canonical req net of a channel -> root data net its producer drives (or ('via', other channel))
for typ, name, P_, par in inst:
    if typ == 'bd_fork':
        outs = list(reversed(lists(P_['req_out'])))
        units.append(['fork', P_['req'], outs, name])
        for o in outs: prod_data[canon(o)] = ('via', canon(P_['req']))
    elif typ == 'bd_steer':
        j = [t for t in inst if t[0] == 'bd_join' and t[2]['req'] == P_['req']]
        assert len(j) == 1, name
        jin = lists(j[0][2]['req_in'])
        cdat = re.sub(r'\[0\]$', '', P_['s']); creq = cdat[:-5] + '_req'
        if creq not in jin: bad(f'{name}: steer select {P_["s"]} is not a join input {jin}')
        dreq = [x for x in jin if x != creq]
        assert len(dreq) == 1
        units.append(['branch', creq, dreq[0], P_['req1'], P_['req0'], name])
        units[-1].append(cdat)
        for o in (P_['req1'], P_['req0']): prod_data[canon(o)] = ('via', canon(dreq[0]))
    elif typ == 'bd_mux':
        units.append(['mux', P_['ctl_req'], [P_['x_req'], P_['y_req']], P_['z_req'], name,
                      re.sub(r'\[0\]$', '', P_['s']), [P_['x_data'], P_['y_data']]])
        prod_data[canon(P_['z_req'])] = droot(P_['z_data'])
    elif typ == 'bd_snk':
        units.append(['sink', P_['req'], name])
    elif typ.startswith('bdc_amerge'):
        units.append(['amerge', [P_['in0_req'], P_['in1_req']], P_['z_req'], P_['index'], name, typ])
    elif typ.startswith('bdc_fused_'):
        k = 0; ins, dins = [], []
        while f'e{k}_req' in P_: ins.append(P_[f'e{k}_req']); dins.append(P_[f'e{k}_data']); k += 1
        units.append(['fcomp', ins, P_['z_req'], typ, name, dins])
        prod_data[canon(P_['z_req'])] = droot(P_['z_data'])
    elif typ in ('bd_link', 'bd_pipe', 'bd_join'):
        pass
    else:
        bad(f'unknown instance type {typ} {name}')
# assign-units: X_req = Y_req with X_data = f(Y_data) or a literal
ports_in = {'x': 'n_arg0', 'n': 'n_arg1', 'start': 'n_arg2'}
amap = dict(A)
for l, r in A:
    m1, m2 = re.match(r'(\w+)_req$', l), re.match(r'(\w+)_req$', r)
    if not (m1 and m2): continue
    X, Y = m1.group(1), m2.group(1)
    if Y in ports_in or X in ('out0', 'p_end'): continue      # port connections, checked below
    if X in [v for v in ports_in.values()]: continue
    e = amap.get(X + '_data')
    units.append(['acomp', l, r, e, f'assign {l}'])
    if e is not None: prod_data[canon(l)] = X + '_data'
# ports
for p, n_ in ports_in.items():
    if amap.get(n_ + '_req') != p + '_req': bad(f'port {p} not on {n_}')
    if n_ != 'n_arg2' and amap.get(n_ + '_data') != p + '_data': bad(f'port data {p} not on {n_}')
    prod_data[canon(n_ + '_req')] = p + '_data' if n_ != 'n_arg2' else None
OUTREQ, ENDREQ = amap.get('out0_req'), amap.get('p_end_req')
if amap.get('out0_data', '')[:-5] != OUTREQ[:-4]: bad('out0 data/req from different channels')

def expected_root(ch):
    seen = set()
    while True:
        assert ch not in seen; seen.add(ch)
        v = prod_data.get(ch)
        if isinstance(v, tuple): ch = v[1]; continue
        return droot(v) if v else v
def chkdata(where, dnet, reqnet):
    if dnet in (None, '', "1'b0"): return
    got, want = droot(dnet), expected_root(canon(reqnet))
    if want is not None and got != want:
        bad(f'DATA {where}: reads {dnet} (root {got}) but the token on {cname(reqnet)} carries root {want}')

# ---------------------------------------------------------------- Verilog units -> rules over names
VR = []
cmforks = set()
for u in units:
    if u[0] == 'amerge':
        _, ins, z, idx, name, typ = u
        body = mods[typ]
        if not re.search(r'assign\s+won\[1\]\s*=\s*g2\[1\]\s*\|\s*in1_ack\s*;', body) or \
           not re.search(r"assign\s+index\s*=\s*won\[1\]\s*\?\s*1'd1\s*:\s*\(1'd0\)\s*;", body):
            bad(f'{typ}: index encoding not the expected in0->0 / in1->1 form')
        zc = canon(z)
        f = [v for v in units if v[0] == 'fork' and canon(v[1]) == zc]
        assert len(f) == 1, (name, zc)
        cmforks.add(f[0][3])
        outs = [cname(o) for o in f[0][2]]
        res = [o for o in outs if not o.startswith('index')]; ix = [o for o in outs if o.startswith('index')]
        assert len(res) == 1 and len(ix) == 1, outs
        # the index channel's data must be the arbiter's index output
        idxroot = droot(idx)
        ixreq = [o for o in f[0][2] if cname(o) == ix[0]][0]
        consumers = [v for v in units if v[0] == 'fork' and canon(v[1]) == canon(ixreq)]
        for k, i in enumerate(ins):
            VR.append(('cm', cname(i), res[0], ix[0], k))
        for c in consumers:
            for o in c[2]:
                d = amap.get(re.sub(r'_req$', '_data', o))
                if d is not None and droot(d) != idxroot: bad(f'{name}: index data {d} not from the arbiter')
        prod_data[canon(ixreq)] = idx
for u in units:
    k = u[0]
    if k == 'fork':
        if u[3] in cmforks: continue
        VR.append(('fork', cname(u[1]), tuple(cname(o) for o in u[2])))
    elif k == 'branch':
        _, c, d, t, f, name, cdat = u
        chkdata(name + ' select', cdat, c)
        for o in (t, f):
            od = amap.get(re.sub(r'_req$', '_data', o))
            if od is not None: chkdata(name + ' out ' + o, od, d)
        VR.append(('branch', cname(c), cname(d), cname(t), cname(f)))
    elif k == 'mux':
        _, s, ds, z, name, sdat, dds = u
        chkdata(name + ' select', sdat, s)
        for dr, dd in zip(ds, dds): chkdata(name + ' input', dd, dr)
        VR.append(('mux', cname(s), tuple(cname(x) for x in ds), cname(z)))
    elif k == 'sink':
        VR.append(('sink', cname(u[1])))
    elif k == 'fcomp':
        _, ins, z, typ, name, dins = u
        for dr, dd in zip(ins, dins): chkdata(name + ' operand', dd, dr)
        nin, inW, outW, fn, defs, assigns = fused_fn(typ)
        assert nin == len(ins)
        VR.append(('comp', tuple(cname(x) for x in ins), cname(z), ('v', fn, inW, typ, defs)))
    elif k == 'acomp':
        _, l, r, e, name = u
        X = l[:-4]; Y = r[:-4]
        if e is None:
            VR.append(('comp', (cname(r),), cname(l), ('ctl',))); continue
        idents = set(re.findall(r'[A-Za-z_]\w*', re.sub(r"\d+'[hHbBdD][0-9a-fA-F_]+", ' ', e)))
        if idents and idents != {Y + '_data'}: bad(f'{name}: data {e} reads {idents}, request from {Y}')
        if idents: chkdata(name, Y + '_data', r)
        Wsrc = TW.get(Y + '_data', 0); Wdst = TW[X + '_data']
        def mk(e=e, Y=Y, Wsrc=Wsrc, Wdst=Wdst):
            return lambda vals: veval(e, {Y + '_data': vals[0] & ((1 << Wsrc) - 1) if Wsrc else 0}, {Y + '_data': Wsrc})[0] & ((1 << Wdst) - 1)
        VR.append(('comp', (cname(r),), cname(l), ('v', mk(), [max(Wsrc, 1)], name, e)))
chkdata('end port out0', amap['out0_data'], OUTREQ)

# ---------------------------------------------------------------- Lean side
names = eval(re.search(r'def chanNames : List String := (\[.*?\])\n', LF).group(1))
rtxt = re.search(r'def rules : List Rule := \[\n(.*?)\n\]', LF, re.S).group(1)
def ltok(s): return re.findall(r'\(|\)|\[|\]|,|\.[A-Za-z_]\w*|\d+', s)
def lparse(ts, i):
    if ts[i] == '(':
        e, i = lparse(ts, i + 1); assert ts[i] == ')', ts[i:]; return e, i + 1
    t = ts[i]
    if t == '.var': return ('var', int(ts[i + 1])), i + 2
    if t == '.lit': return ('lit', int(ts[i + 1])), i + 2
    if t == '.un':
        if ts[i + 1] == '(':
            assert ts[i + 2] == '.extsi'; op = ('extsi', int(ts[i + 3])); i += 5
        else: op = (ts[i + 1][1:],); i += 2
        w = int(ts[i]); a, i = lparse(ts, i + 1); return ('un', op, w, a), i
    if t == '.bin':
        if ts[i + 1] == '(':
            assert ts[i + 2] == '.cmpi'; op = ('cmpi', ts[i + 3][1:]); i += 5
        else: op = (ts[i + 1][1:],); i += 2
        w = int(ts[i]); a, i = lparse(ts, i + 1); b, i = lparse(ts, i); return ('bin', op, w, a, b), i
    raise ValueError(ts[i:i + 6])
def flip(w, a): return (a % 2 ** w + 2 ** (w - 1)) % 2 ** w
def leval(e, env):         # GcdHwLib.lean Ops, re-implemented
    k = e[0]
    if k == 'var': return env[e[1]] if e[1] < len(env) else 0
    if k == 'lit': return e[1]
    if k == 'un':
        op, w, a = e[1], e[2], leval(e[3], env)
        if op[0] == 'extui': return a % 2 ** w
        if op[0] == 'trunci': return a % 2 ** w
        if op[0] == 'extsi':
            dw = op[1]; return a % 2 ** w if a % 2 ** w < 2 ** (w - 1) else a % 2 ** w + 2 ** dw - 2 ** w
        raise ValueError(op)
    op, w, a, b = e[1], e[2], leval(e[3], env), leval(e[4], env)
    M = 2 ** w
    if op == ('addi',): return (a + b) % M
    if op == ('subi',): return (a % M + M - b % M) % M
    if op == ('xori',): return (a ^ b) % M
    if op == ('andi',): return (a & b) % M
    if op == ('ori',): return (a | b) % M
    if op == ('shli',): return (a << b) % M
    if op == ('shrui',): return (a % M) >> b
    if op[0] == 'cmpi':
        x, y, sx, sy = a % M, b % M, flip(w, a), flip(w, b)
        return int({'eq': x == y, 'ne': x != y, 'ult': x < y, 'ule': x <= y, 'ugt': y < x, 'uge': y <= x,
                    'slt': sx < sy, 'sle': sx <= sy, 'sgt': sy < sx, 'sge': sy <= sx}[op[1]])
    raise ValueError(op)
LR = []
for line in rtxt.split('\n'):
    code = line.split('--')[0].strip().rstrip(',')
    ts = ltok(code); kd = ts[0]
    if kd == '.fork':
        LR.append(('fork', names[int(ts[1])], tuple(names[int(x)] for x in ts[3:] if x.isdigit())))
    elif kd == '.branch':
        c, d, t, f = map(int, ts[1:5]); LR.append(('branch', names[c], names[d], names[t], names[f]))
    elif kd == '.mux':
        j = ts.index(']'); assert ts[j + 2] == '1', code
        LR.append(('mux', names[int(ts[1])], tuple(names[int(x)] for x in ts[3:j] if x.isdigit()), names[int(ts[j + 1])]))
    elif kd == '.sink':
        LR.append(('sink', names[int(ts[1])]))
    elif kd == '.cm':
        a, r, ix, k = map(int, ts[1:5]); LR.append(('cm', names[a], names[r], names[ix], k))
    elif kd == '.comp':
        j = ts.index(']'); ins = [int(x) for x in ts[2:j] if x.isdigit()]
        e, _ = lparse(ts, j + 2)
        LR.append(('comp', tuple(names[x] for x in ins), names[int(ts[j + 1])], e))
    else: raise SystemExit('unknown rule ' + code)
chOut = names[int(re.search(r'def chOut : Nat := (\d+)', LF).group(1))]
chEnd = names[int(re.search(r'def chEnd : Nat := (\d+)', LF).group(1))]
chX = names[int(re.search(r'def chX : Nat := (\d+)', LF).group(1))]
chN = names[int(re.search(r'def chN : Nat := (\d+)', LF).group(1))]
chS = names[int(re.search(r'def chStart : Nat := (\d+)', LF).group(1))]

# ---------------------------------------------------------------- compare
rnd = random.Random(188)
EDGE = [0, 1, 2, 3, 5, 7, 8, 0x7FFFFFFF, 0x80000000, 0x80000001, 0xFFFFFFFF, 0xFFFFFFFE, 0x3C6EF372, 0x6A09E667]
def vectors(inW):
    n = len(inW)
    if n == 0: return [[]]
    if n == 1: base = [[e] for e in EDGE]
    elif n == 2: base = [[a, b] for a in EDGE for b in EDGE]
    else: base = [[rnd.choice(EDGE) for _ in range(n)] for _ in range(400)]
    base += [[rnd.getrandbits(w) for w in inW] for _ in range(3000)]
    return [[v & ((1 << w) - 1) for v, w in zip(vec, inW)] for vec in base]
unmatched_v, Lleft = [], list(LR)
for v in VR:
    hit = None
    for l in Lleft:
        if v[0] != l[0]: continue
        if v[0] != 'comp':
            if v == l: hit = l; break
            continue
        if v[1] != l[1] or v[2] != l[2]: continue
        meta = v[3]
        if meta[0] == 'ctl':
            bad(f'control assign-unit {v[1]}->{v[2]} has no data'); continue
        fn, inW = meta[1], meta[2]
        ok = True
        for vec in vectors(inW):
            a, b = fn(vec), leval(l[3], vec)
            if a != b:
                ok = False; bad(f'EXPR {v[2]}: Verilog {a} != Lean {b} at {vec}'); break
        if ok: hit = l; break
    if hit: Lleft.remove(hit)
    else: unmatched_v.append(v)
if cname(OUTREQ) != chOut: bad(f'output port on {cname(OUTREQ)}, Lean chOut {chOut}')
if cname(ENDREQ) != chEnd: bad(f'end port on {cname(ENDREQ)}, Lean chEnd {chEnd}')
for p, c in (('n_arg0', chX), ('n_arg1', chN), ('n_arg2', chS)):
    if cname(p + '_req') != c: bad(f'input {p} -> {cname(p + "_req")}, Lean {c}')

def show(r):
    if r[0] == 'comp' and isinstance(r[3], tuple) and r[3] and r[3][0] == 'v':
        return ('comp', r[1], r[2], r[3][3])
    return r
if DUMP:
    for r in VR: print('V', show(r))
print(f'Verilog top {TOPN[0]}: {len(inst)} instances, {len(links)} bd_link/bd_pipe taken as identities, '
      f'{len(VR)} token-level units; Lean rules: {len(LR)}; matched {len(VR) - len(unmatched_v)}')
print('links/pipes (name, type, W, N):')
for l in links: print('   ', l[0], l[1], 'W=' + str(l[2]), 'N=' + str(l[3]))
print('Verilog units with no Lean rule:', [show(u) for u in unmatched_v])
print('Lean rules with no Verilog unit:', Lleft)
print('ports: x->%s n->%s start->%s out0<-%s end<-%s' % (cname('n_arg0_req'), cname('n_arg1_req'), cname('n_arg2_req'), cname(OUTREQ), cname(ENDREQ)))
print('problems:', problems if problems else 'none')
ok = not unmatched_v and not Lleft and not problems
print('RESULT:', 'MATCH 1:1' if ok else 'MISMATCH')
sys.exit(0 if ok else 1)
