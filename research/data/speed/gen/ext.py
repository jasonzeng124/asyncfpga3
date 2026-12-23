"""ext.py -- the RAMB18E1 cells and the runt monitor (cells/gls/ps/gen_runt_mon.py's runt_mon.v) for gen_sim.py."""
import re, hashlib, os
import netparse

RAM_STRUCT = {'IS_CLKARDCLK_INVERTED': "1'b0", 'IS_ENARDEN_INVERTED': "1'b0", 'IS_RSTRAMARSTRAM_INVERTED': "1'b0",
              'INIT_A': "18'h0", 'SRVAL_A': "18'h0", 'PORTB': '0'}
RAM_DLY = [('TCLK_DO', 1000), ('TCLK_DOP', 1000), ('TSU_ADDR', 0), ('THD_ADDR', 0), ('TSU_DI', 0), ('THD_DI', 0),
           ('TSU_WE', 0), ('THD_WE', 0), ('TSU_EN', 0), ('THD_EN', 0), ('TSU_RST', 0), ('THD_RST', 0)]
# port B's parameters: no effect while PORTB = 0 (prims.v's generate block is off)
RAM_PORTB_P = {'IS_CLKBWRCLK_INVERTED', 'IS_ENBWREN_INVERTED', 'TSU_ADDRB', 'THD_ADDRB', 'TSU_DIB', 'THD_DIB', 'TSU_WEB',
               'THD_WEB', 'TSU_ENB', 'THD_ENB'}
RAM_CLS = [['CLKARDCLK'], ['ADDRARDADDR%d' % i for i in range(14)],
           ['DIADI%d' % i for i in range(16)] + ['DIPADIP0', 'DIPADIP1'], ['WEA%d' % i for i in range(4)],
           ['ENARDEN'], ['RSTRAMARSTRAM']]          # clk addr din we en rst (bit 0 first)
RAM_OUT = ['DOADO%d' % i for i in range(16)] + ['DOPADOP0', 'DOPADOP1']
# stage 5: port B (PORTB = 1, bd_mem2p's write-only port B): clkb addrb dinb web enb (bit 0 first), and its 8 windows
RAM_CLS_B = [['CLKBWRCLK'], ['ADDRBWRADDR%d' % i for i in range(14)], ['DIBDI%d' % i for i in range(16)] + ['DIPBDIP0', 'DIPBDIP1'],
             ['WEBWE%d' % i for i in range(4)], ['ENBWREN']]
RAM_DLY_B = [('TSU_ADDRB', 0), ('THD_ADDRB', 0), ('TSU_DIB', 0), ('THD_DIB', 0), ('TSU_WEB', 0), ('THD_WEB', 0), ('TSU_ENB', 0),
             ('THD_ENB', 0)]
RAM_PORTB = {'CLKBWRCLK', 'ENBWREN'} | {'WEBWE%d' % i for i in range(4)} | {'ADDRBWRADDR%d' % i for i in range(14)} | \
    {'DIBDI%d' % i for i in range(16)} | {'DIPBDIP0', 'DIPBDIP1'}


def ram_cells(cells):
    """-> list of (name, struct dict, delays list, class pin nets, out nets); refuses what prims.v's model does not do"""
    out = []
    known_pins = set(sum(RAM_CLS, [])) | set(RAM_OUT) | RAM_PORTB
    for typ, name, pd, pt, ln in cells:
        if typ != 'RAMB18E1_RAMB18E1':
            continue
        bad = set(pd) - set(RAM_STRUCT) - set(k for k, _ in RAM_DLY) - RAM_PORTB_P
        if bad or set(pt) - known_pins:
            raise SystemExit('RAMB18 %s: parameters / ports not covered %s %s' % (name, sorted(bad), sorted(set(pt) - known_pins)))
        st = {k: netparse.pval(pd.get(k, v)) for k, v in RAM_STRUCT.items()}
        dl = [netparse.pval(pd.get(k, str(v))) for k, v in RAM_DLY]
        cls = [[pt.get(p) for p in c] for c in RAM_CLS]
        outs = [pt.get(p) for p in RAM_OUT]
        pb = None
        if st['PORTB']:
            # stage 5: the model equals vvp on the primitive harness (prim/cases_s5.py ramb18b) and on our fill x2 s1;
            # stage 6: on two more routes (mul_example s1 and iir s1 x2, META 0-2), so it is the default (no switch)
            pb = (netparse.pval(pd.get('IS_CLKBWRCLK_INVERTED', "1'b0")), netparse.pval(pd.get('IS_ENBWREN_INVERTED', "1'b0")),
                  [netparse.pval(pd.get(k, str(v))) for k, v in RAM_DLY_B], [[pt.get(p) for p in c] for c in RAM_CLS_B])
        elif set(pt) & RAM_PORTB:
            raise SystemExit('RAMB18 %s: PORTB = 0 with port B pins connected' % name)
        out.append((name, st, dl, cls, outs, pb))
    return out


# ---- runt_mon.v: the table lines vary per route, everything else is gen_runt_mon.py's fixed template
RM_TABLE = [re.compile(r) for r in (
    r'^    localparam integer NN = \d+;$', r'^    localparam integer TLMAX = -?\d+;$', r'^    // s\d+ = tb_ps\.dut\.\S+ .*$',
    r'^    wire bench_busy = tb_ps\.dut\.\w+;.*$', r'^    localparam integer NC = \d+;$', r'^        ck\[\d+\] = \d+;$',
    r'^        cn\[\d+\] = ".*";$', r'^        nm\[\d+\] = ".*";$', r'^    reg armed\d+ = 1\'b0; time ts\d+;$',
    r'^    always @\(tb_ps\.dut\.\w+\) if \(!armed\d+\) begin .*$',
    r'^    integer ck \[0:NN-1\];.*$', r'^    reg \[8\*\d+-1:0\] nm \[0:NN-1\];.*$', r'^    reg \[8\*\d+-1:0\] cn \[0:NC-1\];.*$')]
# sha256 of the template lines of the runt_mon.v this port was written against (gen_runt_mon.py at repo 2d878395ca);
# a different template is refused rather than simulated with this file's reading of it
RM_SKELETON = 'bb0b28e039c794efe0f81d970a6c249a82b5760dc94151e095e724c0becd27c5'


def rmon_parse(path):
    L = open(path).read().split('\n')
    skel = '\n'.join(l for l in L if not any(r.match(l) for r in RM_TABLE))
    sh = hashlib.sha256(skel.encode()).hexdigest()
    if RM_SKELETON and sh != RM_SKELETON:
        raise SystemExit('runt_mon.v: template differs from the one ported (skeleton %s)' % sh[:16])
    txt = '\n'.join(L)
    g = lambda r: re.search(r, txt, re.M).group(1)
    nn, tlmax, nc = int(g(r'localparam integer NN = (\d+);')), int(g(r'localparam integer TLMAX = (-?\d+);')), int(g(r'localparam integer NC = (\d+);'))
    busy = g(r'wire bench_busy = tb_ps\.dut\.(\w+);')
    ck = {int(a): int(b) for a, b in re.findall(r'^        ck\[(\d+)\] = (\d+);$', txt, re.M)}
    cn = {int(a): b for a, b in re.findall(r'^        cn\[(\d+)\] = "(.*)";$', txt, re.M)}
    nm = {int(a): b for a, b in re.findall(r'^        nm\[(\d+)\] = "(.*)";$', txt, re.M)}
    smp = {}
    for m in re.finditer(r'^    always @\(tb_ps\.dut\.(\w+)\) if \(!armed(\d+)\) begin armed\2 = 1\'b1; ts\2 = \$time; #1; '
                         r'armed\2 = 1\'b0; edge_\((\d+), enc\(tb_ps\.dut\.(\w+)\), ts\2\); end$', txt, re.M):
        if m.group(1) != m.group(4) or m.group(2) != m.group(3):
            raise SystemExit('runt_mon.v: sampler %s not of the template form' % m.group(0)[:80])
        smp[int(m.group(2))] = m.group(1)
    if sorted(smp) != list(range(nn)) or sorted(ck) != list(range(nn)) or sorted(nm) != list(range(nn)) or sorted(cn) != list(range(nc)):
        raise SystemExit('runt_mon.v: tables incomplete (NN %d: %d samplers, %d ck, %d nm; NC %d: %d cn)' % (nn, len(smp), len(ck), len(nm), nc, len(cn)))
    for s in list(nm.values()) + list(cn.values()):
        if '\\' in s or '%' in s:
            raise SystemExit('runt_mon.v: an escape in a name string: not covered')
    wn, wc = int(g(r'reg \[8\*(\d+)-1:0\] nm \[0:NN-1\];')), int(g(r'reg \[8\*(\d+)-1:0\] cn \[0:NC-1\];'))
    nm = {k: v[-wn:] for k, v in nm.items()}; cn = {c: v[-wc:] for c, v in cn.items()}   # a longer literal keeps its right end
    return dict(nn=nn, tlmax=tlmax, nc=nc, busy=busy, ck=[ck[k] for k in range(nn)], cn=[cn[c] for c in range(nc)],
                nm=[nm[k] for k in range(nn)], nets=[smp[k] for k in range(nn)], skel=sh)


def monitors_beside(netlist):
    d = os.path.dirname(os.path.abspath(netlist))
    other = [f for f in ('mon_gen.v', 'bundle_mon.v') if os.path.exists(os.path.join(d, f))]
    if other:
        raise SystemExit('monitors not covered: %s (PS_MON_GEN / PS_BUNDLE)' % other)
    p = os.path.join(d, 'runt_mon.v')
    return rmon_parse(p) if os.path.exists(p) else None


# ---- kwin_mon.v (cells/gls/ps/gen_kwin_mon.py): the kernel window per call and its tail.  The file is the generator's
# fixed template with the three net names; any other text is refused (the C port prints the same KWIN / KWTAIL lines as
# the template's $display).


def _kw_skel(txt, req, done, ack):
    for n, k in ((req, 'N0'), (done, 'N1'), (ack, 'N2')):
        txt = txt.replace('tb_ps.dut.%s)' % n, 'tb_ps.dut.%s)' % k).replace('tb_ps.dut.%s ' % n, 'tb_ps.dut.%s ' % k)
    return txt.replace('(start %s rise -> done %s rise) and its tail (ack %s rise -> done fall)' % (req, done, ack),
                       '(start N0 rise -> done N1 rise) and its tail (ack N2 rise -> done fall)')


KW_SKELETON = 'fc8495bbc126ebfc'   # first 16 hex of sha256 of gen_kwin_mon.py's template with the names as N0 / N1 / N2


def kwin_beside(netlist):
    p = os.path.join(os.path.dirname(os.path.abspath(netlist)), 'kwin_mon.v')
    if not os.path.exists(p):
        return None
    txt = open(p).read()
    m = re.search(r'^    always @\(tb_ps\.dut\.(n\d+)\) if \(tb_ps\.dut\.\1 === 1\'b1\) begin kw_t0 = \$time; kw_armed = 1\'b1; end$', txt, re.M)
    m2 = re.search(r'^    always @\(tb_ps\.dut\.(n\d+)\) if \(tb_ps\.dut\.\1 === 1\'b1\) begin$', txt, re.M)
    m3 = re.search(r'^    always @\(tb_ps\.dut\.(n\d+)\) if \(tb_ps\.dut\.\1 === 1\'b1 && kw_up && !kw_acked\) begin kw_ta = \$time; kw_acked = 1\'b1; end$', txt, re.M)
    if not m or not m2 or not m3:
        raise SystemExit('kwin_mon.v: not of the template form (cells/gls/ps/gen_kwin_mon.py)')
    req, done, ack = m.group(1), m2.group(1), m3.group(1)
    sh = hashlib.sha256(_kw_skel(txt, req, done, ack).encode()).hexdigest()
    if sh[:16] != KW_SKELETON:
        raise SystemExit('kwin_mon.v: template differs from the one ported (skeleton %s)' % sh[:16])
    return dict(req=req, done=done, ack=ack, skel=sh)


# ---- DSP48E1 (prims.v DSP48E1_DSP48E1): only the configuration a checked route uses is ported (registered cells: below,
# stage 5 and stage 7's MREG = 1) -- the combinational
# multiply P = Z + A*B (every register 0, X = Y = M, ALUMODE 0), Z in {0, PCIN, PCIN>>>17},
# A from A or ACIN, B from B or BCIN (BCASC, stage 6), and the pre-adder (DPORT = 1, stage 7: prims.v's g_dport,
# USE_DPORT = TRUE with INMODE = 00100: the multiplier's A operand is AD = D[24:0] + A[24:0], 25 bits, wrapping;
# combinational cells only, as prims.v / dsp_model.py have it).  Anything else dsp_model.py accepts is refused here
# until a route that uses it has been checked.
DSP_IN = [('A', 30), ('ACIN', 30), ('B', 18), ('C', 48), ('PCIN', 48), ('OPMODE', 7), ('ALUMODE', 4), ('CARRYINSEL', 3),
          ('CARRYIN', 1), ('CLK', 1), ('D', 25), ('BCIN', 18)]
DSP_OUT = [('P', 48), ('PCOUT', 48), ('ACOUT', 30), ('BCOUT', 18)]
DSP_SINGLE = {'CARRYIN', 'CLK', 'CEA1', 'CEA2', 'CEB1', 'CEB2', 'CEC', 'CEM', 'CEP', 'RSTA', 'RSTB', 'RSTC', 'RSTM', 'RSTP'}
DSP_STRUCT_OK = {'ZMUX': {0, 1, 5}, 'ACASC': {0, 1}, 'XMUX': {1}, 'YMUX': {1}, 'ALUMODE': {0}, 'AGATE': {0}, 'CIN': {0},
                 'MUNK': {0}, 'AREG': {0, 1}, 'ACASCREG': {0, 1}, 'BREG': {0, 1}, 'BCASCREG': {0, 1}, 'CREG': {0}, 'MREG': {0, 1},
                 'PREG': {0, 1}, 'ASEL1': {0}, 'BSEL1': {0}, 'CLKINV': {0}, 'DPORT': {0, 1}, 'BCASC': {0, 1}}
# Stage 5: prims.v's g_reg branch, only the configurations Dynamatic's mul_4_stage maps to (a checked route uses each):
# AREG = ACASCREG = BREG = BCASCREG = 1, CREG = MREG = 0, A direct, and (ZMUX, PREG) = (0, 0), (5, 0), (1, 1) or (5, 1)
# (the last is the two-cell multiplier of gather / memsum).
DSP_REG_OK = {(0, 0), (5, 0), (1, 1), (5, 1)}
# Stage 7: MREG = 1 (the multiplier register), only as Dynamatic's edn_fir maps it (gendyn_v, its 2 cells): AREG = ACASCREG
# = BREG = BCASCREG = 1, A direct, (ZMUX, PREG) = (0, 1); mv = the var mr, which the edge loads from rm (CEM, RSTM).
DSP_REG_OK_M = {(0, 1)}
DSP_CTRL = ['CEA1', 'CEA2', 'CEB1', 'CEB2', 'CEC', 'CEM', 'CEP', 'RSTA', 'RSTB', 'RSTC', 'RSTM', 'RSTP']
DSP_DEF = {'ZMUX': 0, 'ACASC': 0, 'XMUX': 1, 'YMUX': 1}
DSP_DLY = ['T%s_%s' % (g, o) for g, _ in DSP_IN for o, _ in DSP_OUT]     # group-major, prims.v's specify names
DSP_PIN_GROUP = [g for g, w in DSP_IN for i in range(w)] + ['CTRL'] * 12    # flat input pin index -> group (233.. = DSP_CTRL)


def dsp_cells(cells):
    pins_in = [('%s%d' % (g, i) if w > 1 or g not in DSP_SINGLE else g) for g, w in DSP_IN for i in range(w)]
    pins_out = ['%s%d' % (o, i) for o, w in DSP_OUT for i in range(w)]
    ctrl = {'CEA1', 'CEA2', 'CEB1', 'CEB2', 'CEC', 'CEM', 'CEP', 'RSTA', 'RSTB', 'RSTC', 'RSTM', 'RSTP'}
    out = []
    for typ, name, pd, pt, ln in cells:
        if typ != 'DSP48E1_DSP48E1':
            continue
        bad = set(pd) - set(DSP_STRUCT_OK) - set(DSP_DLY)
        badp = set(pt) - set(pins_in) - set(pins_out) - ctrl
        if bad or badp:
            raise SystemExit('DSP48E1 %s: parameters / ports not covered %s %s' % (name, sorted(bad), sorted(badp)))
        st = {k: netparse.pval(pd.get(k, str(DSP_DEF.get(k, 0)))) for k in DSP_STRUCT_OK}
        for k, ok in DSP_STRUCT_OK.items():
            if st[k] not in ok:
                raise SystemExit('DSP48E1 %s: %s=%d is a configuration no checked route uses: refused' % (name, k, st[k]))
        regs = (st['AREG'], st['ACASCREG'], st['BREG'], st['BCASCREG'], st['PREG'])
        reg = any(regs)
        # stage 7: MREG = 1 is prims.v's g_reg too; only on edn_fir's configuration (DSP_REG_OK_M)
        if st['MREG'] and (regs[:4] != (1, 1, 1, 1) or st['ACASC'] or (st['ZMUX'], st['PREG']) not in DSP_REG_OK_M):
            raise SystemExit('DSP48E1 %s: MREG=1 with %s ZMUX=%d ACASC=%d is a configuration no checked route uses: refused'
                             % (name, dict(zip(('AREG', 'ACASCREG', 'BREG', 'BCASCREG', 'PREG'), regs)), st['ZMUX'], st['ACASC']))
        # stage 5b: B unregistered (BREG = BCASCREG = 0: share_test_2's cells) with the same A and P configurations
        if reg and (regs[:4] not in ((1, 1, 1, 1), (1, 1, 0, 0)) or st['ACASC'] or
                    (st['ZMUX'], st['PREG']) not in (DSP_REG_OK_M if st['MREG'] else DSP_REG_OK)):
            raise SystemExit('DSP48E1 %s: registered configuration %s ZMUX=%d ACASC=%d is one no checked route uses: refused'
                             % (name, dict(zip(('AREG', 'ACASCREG', 'BREG', 'BCASCREG', 'PREG'), regs)), st['ZMUX'], st['ACASC']))
        # BCASC = 1 (B_INPUT = CASCADE): b_used = BCIN.  Stage 5b: registered cells; stage 6: combinational ones too
        # (vvp's graph of g_bcasc is g_bdirect's with the bcin concat in the b_in concat's place, stage6/bc_t1.v)
        if not reg and set(pt) & ctrl:
            raise SystemExit('DSP48E1 %s: a combinational cell with register controls connected %s' % (name, sorted(set(pt) & ctrl)))
        # stage 7: the pre-adder (DPORT = 1) is prims.v's g_dport, which feeds only g_comb's multiplier (g_reg reads
        # amux, never D): a registered cell with DPORT = 1 is not a configuration any route or check has (dsp_model.py
        # refuses it too)
        if reg and st['DPORT']:
            raise SystemExit('DSP48E1 %s: DPORT=1 on a registered cell is a configuration no checked route uses: refused' % name)
        dl = [netparse.pval(pd.get(k, '1000')) for k in DSP_DLY]
        cp = [pt.get(p) for p in DSP_CTRL] if reg else []
        out.append((name, st['ZMUX'], st['ACASC'], [pt.get(p) for p in pins_in] + cp, [pt.get(p) for p in pins_out], dl,
                    (st['PREG'] | (2 if regs[2] == 0 else 0) | (4 if st['BCASC'] else 0) | (8 if st['MREG'] else 0)) if reg else -1,   # bit 0 PREG, 1 BREG = 0, 2 BCASC, 3 MREG (stage 7)
                    st['BCASC'] | st['DPORT'] << 1))     # bit 0 BCASC, bit 1 DPORT (stage 7; combinational cells only)
    return out


# ---- dyn38_mem.v (research/tools/dyn38/memmap38.py): the memory backdoor of Dynamatic's host.  fill(j) $readmemh's
# call j's slices into the RAMB18 cells' `mem` arrays, dump(j) $writememh's them back; host38.py calls both with the
# kernel in reset (S_IDLE).  The per-route table lines (one $sformat + $readmemh / $writememh line per slice) vary;
# everything else must be the template the pinned EMPTY file is (its sha256 is the skeleton's), or it is refused.
DM_FILL = re.compile(r'^      \$sformat\(fn, "%0s/in_%0d_(\w+?)_(\d+)\.hex", dir, j\); \$readmemh\(fn, `DYN38_TOP\.(\w+)\.mem\);$')
DM_DUMP = re.compile(r'^      \$sformat\(fn, "%0s/out_%0d_(\w+?)_(\d+)\.hex", dout, j\); \$writememh\(fn, `DYN38_TOP\.(\w+)\.mem\);$')


def dynmem_parse(path, skel_sha, ram_names):
    """-> (skeleton sha, [(memref, k, ram index, fill line, dump line)]) in the file's order; refuses anything else"""
    L = open(path).read().split('\n')
    fills = [(i + 1, DM_FILL.match(l)) for i, l in enumerate(L) if DM_FILL.match(l)]
    dumps = [(i + 1, DM_DUMP.match(l)) for i, l in enumerate(L) if DM_DUMP.match(l)]
    skel = '\n'.join(l for l in L if not (DM_FILL.match(l) or DM_DUMP.match(l)))
    sh = hashlib.sha256(skel.encode()).hexdigest()
    if sh != skel_sha:
        raise SystemExit('dyn38_mem.v %s: template differs from the one ported (skeleton %s)' % (path, sh[:16]))
    # the table lines must sit inside fill's / dump's begin..end, in that order, the same slices in the same order
    i_fill, i_dump = L.index('  task fill(input integer j);'), L.index('  task dump(input integer j);')
    if [ln for ln, _ in fills] != list(range(i_fill + 3, i_fill + 3 + len(fills))) or \
            [ln for ln, _ in dumps] != list(range(i_dump + 3, i_dump + 3 + len(dumps))):
        raise SystemExit('dyn38_mem.v: table lines out of place')
    if [m.groups() for _, m in fills] != [m.groups() for _, m in dumps]:
        raise SystemExit('dyn38_mem.v: fill and dump name different slices')
    ri = {n: r for r, n in enumerate(ram_names)}
    out, seen = [], set()
    for (lf, mf), (ld, md) in zip(fills, dumps):
        n, k, c = mf.groups()
        if c not in ri:
            raise SystemExit('dyn38_mem.v: %s is not a RAMB18E1 cell of this netlist' % c)
        if c in seen:
            raise SystemExit('dyn38_mem.v: %s filled twice' % c)
        seen.add(c)
        out.append((n, int(k), ri[c], lf, ld))
    return sh, out
