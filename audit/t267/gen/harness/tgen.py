#!/usr/bin/env python3
"""tgen.py -- T267 audit harness: write a small baked netlist (netlist_split.v format: cells/gls/gen.py + gsplit.py
output that research/data/speed/gen/netparse.py accepts), build it both ways and run it.

  vvp side:  iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID tb_ps.v netlist_split.v prims.v ps7_bench.v  (build_ps.sh)
             vvp -m nettrace (VPI: every value change of every tb_ps.dut net, in vvp's order)
  gen side:  gen_sim.py code -> net_gen.c + delays.bin; gcc -O2 rt_ft.c (= rt.c + one fprintf per set_sig change)

The harness around the design under test: PS7_PS7 (ps7_bench.v) FCLKCLK0 -> ICBUF -> BUFGCTRL -> clk -> ICBUF ->
MAXIGP0ACLK, so the bench runs (it ends with 'OP0 readback FAILED' unless a test wires the AXI responses); the gsplit
cycle model is a minimal one clocked by clk (optionally with a flop / outq to exercise it).
"""
import os, sys, subprocess, shutil, random, json

HERE = os.path.dirname(os.path.abspath(__file__))
SCR = os.environ.get('T267_SCR', '/tmp/bot/t267/gen')
SRC = os.path.join(SCR, 'src')          # copy of research/data/speed/gen at 29c8542ff9
GLS = os.path.join(SCR, 'gls')          # copy of cells/gls prims.v fid_core.vh, ps/tb_ps.v ps/ps7_bench.v
VPI = SCR                               # nettrace.vpi

PS_OUT = ['FCLKCLK0'] + ['MAXIGP0ARADDR%d' % i for i in range(32)] + ['MAXIGP0ARESETN', 'MAXIGP0ARVALID'] + \
    ['MAXIGP0AWADDR%d' % i for i in range(32)] + ['MAXIGP0AWVALID', 'MAXIGP0BREADY', 'MAXIGP0RREADY'] + \
    ['MAXIGP0WDATA%d' % i for i in range(32)] + ['MAXIGP0WVALID']


class NL:
    def __init__(self, clk_ic=300, bufg=200, aclk_ic=150):
        self.nets = []
        self.cells = []
        self.k = 0
        self.ps = {}
        self.consts = {}
        self.model = None
        F = self.net('fclk')
        self.ps['FCLKCLK0'] = F
        self.fclk = F
        w = self.ic(F, clk_ic)
        self.clk = self.net()
        self.cells.append(('BUFGCTRL', {'TI0O': bufg}, {'I0': w, 'O': self.clk}, 'bufg'))
        self.ps['MAXIGP0ACLK'] = self.ic(self.clk, aclk_ic)

    def net(self, tag=None):
        self.k += 1
        n = 'n%d' % self.k
        self.nets.append(n)
        return n

    def name(self, pfx):
        self.k += 1
        return '%s_%d' % (pfx, self.k)

    def ps_out(self, port):
        if port not in self.ps:
            self.ps[port] = self.net()
        return self.ps[port]

    def ps_in(self, port, src, D=100):
        self.ps[port] = self.ic(src, D) if D is not None else src

    def const(self, v):
        if v not in self.consts:
            n = self.net()
            self.cells.append(('PSEUDO_VCC' if v else 'PSEUDO_GND', {}, {'Y': n}, 'c%d' % v))
            self.consts[v] = n
        return self.consts[v]

    def ic(self, src, D):
        o = self.net()
        self.cells.append(('ICBUF', {'D': D}, {'I': src, 'O': o}, self.name('ic')))
        return o

    def pin(self, src, D):
        """a sink pin's net: through its own ICBUF (D not None), or the driver net itself (D None)"""
        if src is None:
            return None
        if isinstance(src, str) and src.startswith("1'b"):
            return src
        return self.ic(src, D) if D is not None else src

    def lut(self, init, ins, T=None, ouse=6, seed=None, meta=0, tloop=0, fb=0, D=None, out=None, extra=None):
        """ins: list of up to 6 (src, D) or src (pin Ak = ins[k-1]); T: per-pin arcs (TAkO6 / TAkO5)"""
        o = out or self.net()
        pd = {'INIT': "64'h%016x" % init if ouse == 6 else "64'h%016x" % init, 'OUSE': ouse}
        pd['SEED'] = seed if seed is not None else self.k
        pt = {}
        for j, x in enumerate(ins):
            if x is None:
                continue
            s, d = (x if isinstance(x, tuple) else (x, D))
            pt['A%d' % (j + 1)] = self.pin(s, d)
        if T:
            for j, t in enumerate(T):
                if t is not None:
                    pd['TA%dO%d' % (j + 1, ouse)] = t
        if meta:
            pd['META%d' % ouse] = 1
            pd['TLOOP%d' % ouse] = tloop
            pd['FB%d' % ouse] = ("6'b{:06b}" if ouse == 6 else "5'b{:05b}").format(fb)
        if extra:
            pd.update(extra)
        pt['O%d' % ouse] = o
        self.cells.append(('SLICE_LUTX', pd, pt, self.name('lut')))
        return o

    def mux(self, d0, d1, s0, T=(104, 104, 273), D=None):
        o = self.net()
        pd = {'TD0OUT': T[0], 'TD1OUT': T[1], 'TS0OUT': T[2]}
        u = lambda x: self.pin(*(x if isinstance(x, tuple) else (x, D)))
        pt = {'D0': u(d0), 'D1': u(d1), 'S0': u(s0), 'OUT': o}
        self.cells.append(('SELMUX2_1', pd, {k: v for k, v in pt.items() if v}, self.name('mux')))
        return o

    def carry4(self, ins, arcs=None, outs=('O0', 'O1', 'O2', 'O3', 'CO0', 'CO1', 'CO2', 'CO3'), D=None):
        """ins: dict pin -> src (or (src, D)); returns dict out -> net"""
        pt = {}
        for p, x in ins.items():
            s, d = (x if isinstance(x, tuple) else (x, D))
            pt[p] = self.pin(s, d)
        res = {}
        for o in outs:
            res[o] = self.net()
            pt[o] = res[o]
        self.cells.append(('CARRY4', dict(arcs or {}), pt, self.name('c4')))
        return res

    def ff(self, ck, d, ce=None, sr=None, init=0, srval=0, asyn=0, tckq=120, tsu=None, thd=None, seed=None, D=None):
        q = self.net()
        pd = {'INIT': "1'b%d" % init, 'SRVAL': "1'b%d" % srval, 'ASYNC': "1'b%d" % asyn, 'TCKQ': tckq,
              'SEED': seed if seed is not None else self.k}
        if tsu is not None:
            pd['TSU'] = tsu
        if thd is not None:
            pd['THD'] = thd
        pt = {'CK': self.pin(*(ck if isinstance(ck, tuple) else (ck, D))), 'D': self.pin(*(d if isinstance(d, tuple) else (d, D))),
              'CE': self.pin(*(ce if isinstance(ce, tuple) else (ce, D))) if ce is not None else self.const(1),
              'SR': self.pin(*(sr if isinstance(sr, tuple) else (sr, D))) if sr is not None else self.const(0), 'Q': q}
        self.cells.append(('SLICE_FFX', pd, pt, self.name('ff')))
        return q

    def lat(self, ck, d, ce=None, sr=None, init=0, srval=0, ghigh=1, tckq=100, D=None):
        q = self.net()
        pd = {'INIT': "1'b%d" % init, 'SRVAL': "1'b%d" % srval, 'GHIGH': "1'b%d" % ghigh, 'TCKQ': tckq}
        pt = {'CK': self.pin(*(ck if isinstance(ck, tuple) else (ck, D))), 'D': self.pin(*(d if isinstance(d, tuple) else (d, D))),
              'CE': self.pin(*(ce if isinstance(ce, tuple) else (ce, D))) if ce is not None else self.const(1),
              'SR': self.pin(*(sr if isinstance(sr, tuple) else (sr, D))) if sr is not None else self.const(0), 'Q': q}
        self.cells.append(('SLICE_LATX', pd, pt, self.name('lat')))
        return q

    def raw(self, typ, pd, pt, name=None):
        self.cells.append((typ, pd, pt, name or self.name(typ.lower()[:6])))

    def collapsed(self):
        """ICBUF outputs the generator's default mode never writes after t=0 (gen_sim.py write_code: ic_coll)"""
        rd = {}
        for typ, pd, pt, name in self.cells:
            if typ == 'ICBUF':
                continue
            for p, s in pt.items():
                rd.setdefault(s, []).append(typ)
        out = []
        for typ, pd, pt, name in self.cells:
            if typ == 'ICBUF':
                r = rd.get(pt['O'], [])
                if len(r) == 1 and r[0] in ('SLICE_LUTX', 'SELMUX2_1', 'CARRY4', 'SLICE_LATX'):
                    out.append(pt['O'])
        return out

    def text(self):
        L = ['`timescale 1ps/1ps', 'module top ();']
        for n in self.nets:
            L.append('  wire %s;' % n)
        for typ, pd, pt, name in self.cells:
            ps = ', '.join('.%s(%s)' % (k, v) for k, v in pd.items())
            po = ', '.join('.%s(%s)' % (k, v) for k, v in pt.items() if v is not None)
            L.append('  %s %s%s (%s);' % (typ, '#(%s) ' % ps if ps else '', name, po))
        po = ', '.join('.%s(%s)' % (k, v) for k, v in self.ps.items())
        L.append('  PS7_PS7 ps7 (%s);' % po)
        L += model_text(self.clk, self.model)
        L.append('endmodule')
        return '\n'.join(L) + '\n'


def model_text(clk, model=None):
    """the gsplit block in the shape netparse.parse_model accepts; model=None: empty tasks"""
    B = ['  // ---- gsplit: minimal model for the T267 harness ----', '  reg c4_;',
         '  function gs_lut6(input [63:0] t, input [5:0] a);   // {A6..A1}: FID_LUT6\'s mux tree',
         '    reg [31:0] w5; reg [15:0] w4; reg [7:0] w3; reg [3:0] w2; reg [1:0] w1;',
         '    begin w5 = a[5] ? t[63:32] : t[31:0]; w4 = a[4] ? w5[31:16] : w5[15:0]; w3 = a[3] ? w4[15:8] : w4[7:0];',
         '          w2 = a[2] ? w3[7:4] : w3[3:0]; w1 = a[1] ? w2[3:2] : w2[1:0]; gs_lut6 = a[0] ? w1[1] : w1[0]; end',
         '  endfunction']
    m = model or {}
    B += m.get('decl', [])
    for t in ('gs_comb', 'gs_async', 'gs_ocomb'):
        B.append('  task %s; begin' % t)
        B += ['    ' + x for x in m.get(t, [])]
        B.append('  end endtask')
    B.append('  task gs_outq(input integer now); begin')
    B += ['    ' + x for x in m.get('gs_outq', [])]
    B.append('  end endtask')
    B.append('  task gs_outc; begin')
    B += ['    ' + x for x in m.get('gs_outc', [])]
    B.append('  end endtask')
    B.append('  time gs_tprev = 0, gs_half = %d;' % m.get('half', 5000))
    B.append('  initial begin #%d; gs_comb; gs_async; gs_comb; gs_outq(1); gs_outc; end' % m.get('init', 2000))
    B.append('  always @(posedge %s) begin' % clk)
    B.append('    if (gs_tprev > 0) gs_half = ($time - gs_tprev) / 2;')
    B.append('    gs_tprev = $time;')
    B.append('    gs_comb;')
    B += ['    ' + x for x in m.get('nexts', [])]
    B += ['    ' + x for x in m.get('copies', [])]
    B += ['    gs_async;', '    gs_outq(0);', '    #(gs_half);', '    gs_ocomb;', '    gs_outc;', '  end']
    return B


def sh(cmd, cwd=None, env=None, log=None, timeout=3600):
    r = subprocess.run(cmd, shell=True, cwd=cwd, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=timeout)
    out = r.stdout.decode(errors='replace')
    if log:
        open(log, 'w').write(out)
    return r.returncode, out


def build_gen(d, defines='', rt='rt_ft.c', tag='gensim'):
    """-> (ok, message); d holds netlist_split.v"""
    rc, out = sh('python3 -I %s/gen_sim.py code netlist_split.v gbuild' % SRC, cwd=d, log=os.path.join(d, 'gen_code.log'))
    if rc:
        return False, out.strip().split('\n')[-1]
    for f in ('rt_ext.c', 'bench.c', 'bench_dyn.c'):
        shutil.copy(os.path.join(SRC, f), os.path.join(d, 'gbuild', f))
    shutil.copy(os.path.join(SRC, rt), os.path.join(d, 'gbuild', 'rt_x.c'))
    rc, out = sh('gcc -O2 -w %s -o %s rt_x.c -lm' % (defines, tag), cwd=os.path.join(d, 'gbuild'))
    if rc:
        return False, 'gcc: ' + out[-500:]
    return True, ''


def build_vvp(d, extra_v=''):
    rc, out = sh('iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I%s -I. -o run.vvp %s/tb_ps.v netlist_split.v %s/prims.v '
                 '%s/ps7_bench.v %s 2>&1 | grep -v "procedural continuous"' % (GLS, GLS, GLS, GLS, extra_v), cwd=d,
                 log=os.path.join(d, 'iverilog.log'))
    return os.path.exists(os.path.join(d, 'run.vvp')), out


def run_vvp(d, plus, tag='v'):
    rc, out = sh('vvp -M %s -m nettrace run.vvp %s +NETTRACE=%s.tr' % (VPI, plus, tag), cwd=d, log=os.path.join(d, tag + '.log'))
    return out


def run_gen(d, plus, tag='g', bin='gensim', dly='gbuild/delays.bin'):
    env = dict(os.environ)
    env['GENSIM_BENCH_SRC'] = os.path.join(GLS, 'ps7_bench.v')
    env['GENSIM_TB_SRC'] = os.path.join(GLS, 'tb_ps.v')
    rc, out = sh('gbuild/%s -d %s %s -ftrace %s.tr' % (bin, dly, plus, tag), cwd=d, env=env, log=os.path.join(d, tag + '.log'))
    return out


def bench_lines(txt):
    """run.log lines both sides print (vvp's own banner lines dropped; gensim's stderr stats dropped)"""
    out = []
    for l in txt.split('\n'):
        if l.startswith('gensim:') or l.startswith('nettrace:') or l.startswith('  ') or not l.strip():
            continue
        if l.startswith('VCD info') or l.startswith('note: +META_VERBOSE'):
            continue
        out.append(l)
    return out


def case(name, nl, plus='+FCLK_PS=2000 +TEND=40', base=None, gen_defines='', extra_v='', keep=True, rmon=None):
    """build + run both sides; returns dict with the comparison"""
    import cmp as C
    base = base or os.path.join(SCR, 'cases')
    d = os.path.join(base, name)
    if os.path.exists(d):
        shutil.rmtree(d)
    os.makedirs(d)
    open(os.path.join(d, 'netlist_split.v'), 'w').write(nl.text() if isinstance(nl, NL) else nl)
    if rmon:
        make_rmon(d, rmon[0], rmon[1])
        extra_v += ' runt_mon.v'
    ok, msg = build_gen(d, gen_defines)
    res = dict(name=name, plus=plus)
    if not ok:
        res['gen'] = 'REFUSED/FAILED: ' + msg
        return res
    okv, msgv = build_vvp(d, extra_v)
    if not okv:
        res['vvp'] = 'BUILD FAILED: ' + msgv[-300:]
        return res
    vo = run_vvp(d, plus)
    go = run_gen(d, plus)
    fo = run_gen(d, plus + ' -faithful', tag='gf')
    bl_v, bl_g, bl_f = bench_lines(vo), bench_lines(go), bench_lines(fo)
    res['log_same'] = bl_v == bl_g
    res['log_same_faithful'] = bl_v == bl_f
    if bl_v != bl_g:
        k = next((i for i in range(min(len(bl_v), len(bl_g))) if bl_v[i] != bl_g[i]), min(len(bl_v), len(bl_g)))
        res['log_v'] = bl_v[k:k + 4]
        res['log_g'] = bl_g[k:k + 4]
    res['log_tail'] = bl_v[-2:]
    excl = nl.collapsed() if isinstance(nl, NL) else []
    res['default'] = C.compare(os.path.join(d, 'v.tr'), os.path.join(d, 'g.tr'), exclude=excl)
    res['faithful'] = C.compare(os.path.join(d, 'v.tr'), os.path.join(d, 'gf.tr'))
    res['verdict'] = 'default:%s faithful:%s log:%s' % (res['default']['verdict'], res['faithful']['verdict'],
                                                        'same' if res['log_same'] else 'DIFF')
    json.dump(res, open(os.path.join(d, 'result.json'), 'w'), indent=1)
    return res


if __name__ == '__main__':
    nl = NL()
    a = nl.ps_out('MAXIGP0AWVALID')
    x = nl.lut(0x6, [(nl.fclk, 100), (nl.fclk, 130)], T=[124, 124])
    r = case('smoke', nl)
    print(json.dumps(r, indent=1))


def make_rmon(d, nets, busy, cls='state'):
    """runt_mon.v for nets (top-level names) built with gen_runt_mon.py's own template code (exec'd from the research
    tree), so the generator's pinned skeleton hash accepts it"""
    src = open('/tmp/bot/w/research/cells/gls/ps/gen_runt_mon.py').read()
    a = src.index('    NN = len(rows)')
    b = src.index('    tsv = os.path.join(')
    body = '\n'.join(l[4:] for l in src[a:b].split('\n'))
    rows = [(cls, 'i%d' % k, 'r', n, 'p%d' % k, n, 'A', None, []) for k, n in enumerate(nets)]
    g = dict(rows=rows, by_pin={'bb': busy}, bbpin='bb', out=os.path.join(d, 'runt_mon.v'), os=os, collections=__import__('collections'))
    exec(body, g)
