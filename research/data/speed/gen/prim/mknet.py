"""mknet.py -- write small netlists in cells/gls/gen.py + gsplit.py's netlist_split.v dialect (what gen_sim.py reads and
what tb_ps.v + prims.v + fid_core.vh simulate under vvp), for the primitive differential harness.

Every netlist has the frame gen_sim.py requires: one PS7_PS7 (the stimulus source: its outputs are the channels of
stim_ps7.v / stim_bench.c), one BUFGCTRL (I0 <- ICBUF <- channel FCLKCLK0 unless the case wires it itself), the two
pseudo constants, and an empty gsplit cycle model clocked by the BUFG output.  Cells read their pins through ICBUFs,
as on a route (one ICBUF per sink pin)."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ports import PS_OUT

GS_LUT6 = """  function gs_lut6(input [63:0] t, input [5:0] a);   // {A6..A1}: FID_LUT6's mux tree
    reg [31:0] w5; reg [15:0] w4; reg [7:0] w3; reg [3:0] w2; reg [1:0] w1;
    begin w5 = a[5] ? t[63:32] : t[31:0]; w4 = a[4] ? w5[31:16] : w5[15:0]; w3 = a[3] ? w4[15:8] : w4[7:0];
          w2 = a[2] ? w3[7:4] : w3[3:0]; w1 = a[1] ? w2[3:2] : w2[1:0]; gs_lut6 = a[0] ? w1[1] : w1[0]; end
  endfunction"""


class NL:
    def __init__(self, bufg_d=43, gs_half=6000):
        self.nets = []
        self.cells = []
        self.ps = {}
        self.k = 0
        self.ngnd = self.n(); self.nvcc = self.n()
        self.cells.append('  PSEUDO_GND  c_gnd (.Y(%s));' % self.ngnd)
        self.cells.append('  PSEUDO_VCC  c_vcc (.Y(%s));' % self.nvcc)
        self.bufg_d = bufg_d
        self.bufg_in = None
        self.nclk = self.n()
        self.gs_half = gs_half

    def n(self):
        s = 'n%d' % (len(self.nets) + 2); self.nets.append(s); return s

    def w(self):
        s = 'w%d' % len(self.nets); self.nets.append(s); return s

    def name(self, p='c'):
        self.k += 1; return '%s_%06d' % (p, self.k)

    def ch(self, k):
        """the n-net driven by stimulus channel k (PS_OUT[k])"""
        p = PS_OUT[k]
        if p not in self.ps:
            self.ps[p] = self.n()
        return self.ps[p]

    def ic(self, src, D):
        w = self.w()
        self.cells.append('  ICBUF #(.D(%d)) %s (.I(%s), .O(%s));' % (D, self.name('ic'), src, w))
        return w

    def cell(self, typ, params, ports):
        ps = ', '.join('.%s(%s)' % kv for kv in params)
        pt = ', '.join('.%s(%s)' % kv for kv in ports if kv[1])
        self.cells.append('  %s %s %s (%s);' % (typ, ('#(%s)' % ps) if ps else '', self.name(), pt))

    # ---- primitives; `pins` are source nets (n-nets), each read through its own ICBUF of delay ic_d
    def lut(self, init, pins, ic_d, T=None, ouse=6, seed=1, meta=0, tloop=0, fb=0, out=None, fbic=None):
        """pins: 6 source nets or None (A1 first); T: per-pin arcs (None = the prims.v default); fb: feedback pin mask
        (bit k-1 = Ak) -- those pins read the LUT's own output through an ICBUF of fbic ps"""
        o = out or self.n()
        params = [('INIT', "64'h%016x" % init)]
        if T:
            for j, t in enumerate(T):
                if t is not None and (ouse == 6 or j < 5):
                    params.append(('TA%dO%d' % (j + 1, ouse), t))
        if meta:
            params += [('META%d' % ouse, 1), ('TLOOP%d' % ouse, tloop), ('FB%d' % ouse, fb)]
        params += [('SEED', seed), ('OUSE', ouse)]
        ports = []
        for j in range(6):
            if (fb >> j) & 1:
                ports.append(('A%d' % (j + 1), self.ic(o, fbic)))
            elif pins[j] is not None:
                d = ic_d[j] if isinstance(ic_d, (list, tuple)) else ic_d
                ports.append(('A%d' % (j + 1), self.ic(pins[j], d)))
        ports.append(('O%d' % ouse, o))
        self.cell('SLICE_LUTX', params, ports)
        return o

    def mux(self, d0, d1, s0, ic_d, T=None):
        o = self.n()
        params = list(zip(('TD0OUT', 'TD1OUT', 'TS0OUT'), T)) if T else []
        ds = ic_d if isinstance(ic_d, (list, tuple)) else [ic_d] * 3
        ports = [('D0', self.ic(d0, ds[0]) if d0 else None), ('D1', self.ic(d1, ds[1]) if d1 else None),
                 ('S0', self.ic(s0, ds[2]) if s0 else None), ('OUT', o)]
        self.cell('SELMUX2_1', params, ports)
        return o

    def carry4(self, ins, ic_d, arcs=None, outs=('O0', 'O1', 'O2', 'O3', 'CO0', 'CO1', 'CO2', 'CO3')):
        """ins: dict pin -> source net (CIN CYINIT DI0..3 S0..3); arcs: dict arc -> ps; returns dict out -> net"""
        res = {o: self.n() for o in outs}
        params = sorted((arcs or {}).items())
        ports = []
        for p in ['CIN', 'CYINIT', 'DI0', 'DI1', 'DI2', 'DI3', 'S0', 'S1', 'S2', 'S3']:
            if ins.get(p):
                d = ic_d[p] if isinstance(ic_d, dict) else ic_d
                ports.append((p, self.ic(ins[p], d)))
        ports += [(o, res[o]) for o in outs]
        self.cell('CARRY4', params, ports)
        return res

    def ff(self, ck, d, ce, sr, ic_d, init=0, srval=0, async_=0, tckq=None, tsu=None, thd=None, seed=1, out=None):
        q = out or self.n()
        params = [('INIT', "1'b%d" % init), ('SRVAL', "1'b%d" % srval), ('ASYNC', "1'b%d" % async_)]
        if tckq is not None: params.append(('TCKQ', tckq))
        params.append(('SEED', seed))
        if tsu is not None: params.append(('TSU', tsu))
        if thd is not None: params.append(('THD', thd))
        ds = ic_d if isinstance(ic_d, (list, tuple)) else [ic_d] * 4
        ports = [(p, self.ic(s, dd) if s else None) for p, s, dd in zip(('CK', 'D', 'CE', 'SR'), (ck, d, ce, sr), ds)]
        ports.append(('Q', q))
        self.cell('SLICE_FFX', params, ports)
        return q

    def lat(self, ck, d, ce, sr, ic_d, init=0, srval=0, ghigh=1, tckq=None):
        q = self.n()
        params = [('INIT', "1'b%d" % init), ('SRVAL', "1'b%d" % srval), ('GHIGH', "1'b%d" % ghigh)]
        if tckq is not None: params.append(('TCKQ', tckq))
        ds = ic_d if isinstance(ic_d, (list, tuple)) else [ic_d] * 4
        ports = [(p, self.ic(s, dd) if s else None) for p, s, dd in zip(('CK', 'D', 'CE', 'SR'), (ck, d, ce, sr), ds)]
        ports.append(('Q', q))
        self.cell('SLICE_LATX', params, ports)
        return q

    def obuf(self, src, ic_d):
        o = self.n()
        self.cell('IOB33_OUTBUF', [], [('IN', self.ic(src, ic_d)), ('OUT', o)])
        self.cells.append('  PAD  %s (.PAD(%s));' % (self.name(), self.ic(o, ic_d)))
        return o

    def raw(self, line):
        self.cells.append(line)

    def write(self, path):
        if self.bufg_in is None:
            self.bufg_in = self.ic(self.ch(0), 100)
        self.cell('BUFGCTRL', [('TI0O', self.bufg_d)], [('I0', self.bufg_in), ('O', self.nclk)])
        ps = ', '.join('.%s(%s)' % (p, n) for p, n in sorted(self.ps.items(), key=lambda x: PS_OUT.index(x[0])))
        L = ['// AUTO-GENERATED by gen_prim mknet.py (netlist_split.v dialect)', '`timescale 1ps/1ps', '`default_nettype none',
             'module top ();']
        L += ['  wire %s;' % s for s in self.nets]
        L += self.cells
        L.append('  PS7_PS7  c_ps7 (%s);' % ps)
        L.append(GS_LUT6)
        for t in ('gs_comb', 'gs_async', 'gs_ocomb'):
            L += ['  task %s; begin' % t, '  end endtask']
        L += ['  task gs_outq(input integer now); begin', '  end endtask', '  task gs_outc; begin', '  end endtask']
        L.append('  time gs_tprev = 0, gs_half = %d;' % self.gs_half)
        L.append('  initial begin #2000; gs_comb; gs_async; gs_comb; gs_outq(1); gs_outc; end')
        L += ['  always @(posedge %s) begin' % self.nclk, '    if (gs_tprev > 0) gs_half = ($time - gs_tprev) / 2;',
              '    gs_tprev = $time;', '    gs_comb;', '    gs_async;', '    gs_outq(0);', '    #(gs_half);', '    gs_ocomb;',
              '    gs_outc;', '  end']
        L += ['endmodule', '`default_nettype wire']
        os.makedirs(os.path.dirname(os.path.abspath(path)), exist_ok=True)
        open(path, 'w').write('\n'.join(L) + '\n')
