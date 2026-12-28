#!/usr/bin/env python3
"""census_s7.py CENSUS_IN CENSUS_OUT SYNTH_DIR FARM_TSV GEN_HEAD_DIR [GEN_NEW_DIR] -- census.tsv with stage 7's columns:
with_gen_head / with_gen_s7 (what HEAD's generator and stage 7's accept), evidence_s7, farm_gen.

Why stage 6's census said share_test_2 x2 was OK (its DSP48E1 cells have the pre-adder, DPORT = 1, which no stage
modelled): its artefact was not the route.  gen_cover's emit_all.sh emitted the kernel WITHOUT BDC_AUTO=1 and with only
the BDC_* / FE_* keys of the spec's ENV; board_rebuild.sh (the flow) passes BDC_AUTO=1 BDC_AUTO_REWRITES=0 and the whole
ENV, and BDC_AUTO's emit folds a constant into the multiply whose add yosys then packs into the pre-adder (share_test_2
s2: 24 DSP48E1, none with USE_DPORT, against the route's 22 with 2 USE_DPORT = TRUE).  Its check (dspcfg.py) then
compared only DSP_STRUCT_OK's per-parameter sets, recorded only ZMUX / ACASC / regs in the evidence (no DPORT, no BCASC),
and census_s5 / s6 only rewrote earlier verdict strings by keyword.

This census, per route:
  1. the artefact is the flow's: ours = stage7_dport/scripts/emit_flow.sh (BDC_AUTO=1 + the whole ENV, as board_rebuild.sh)
     + synth_k.sh; Dynamatic = synth_dyn.sh (build38.sh's wrapper top dynsil_top, not the export alone);
  2. every DSP48E1 cell is decoded by cells/gls/gen.py's OWN dsp_config (its parameters -> prims.v's ZMUX / ACASC / XMUX
     ... / DPORT / BCASC / the register parameters), its instance pins as gen.py writes them (PORT_ORDER always,
     D / BCIN / BCOUT where connected, CLK / CE / RST on a registered cell), and judged by the generator's OWN acceptance,
     ext.dsp_cells (every parameter of DSP_STRUCT_OK and every combination rule), of HEAD's generator and of stage 7's;
     the operand-pin rules of gen_sim.py are applied where synthesis decides them (an operand pin left open), and a used
     operand bit tied to a constant in synthesis is reported (the route decides: through a routed GND / VCC net it is
     accepted, as horner's are);
  3. RAMB18E1 / LUT / FF / CARRY4 / F7F8 / latch / BUFG: the generator accepts every value of every parameter gen.py
     writes for them (coverage.py's table: DSP48E1 is the only prims.v module with value-restricted parameters); per
     route, every leaf cell type of the synthesis is checked against the ones gen.py maps to a type the generator takes
     (LEAF_OK; another type -> CHECK); the census counts the RAM cells;
  4. farm_gen: the generator's own verdict on the route's ROUTED netlists wherever a farm task ran it (gensuite_* /
     gendyn_*: results/<req>/<task>/result.txt on origin/claude/cluster), with its gen_md5 -- exact, unlike 1-2; a
     disagreement between the two is listed (prediction_vs_farm)."""
import sys, os, re, json, collections, importlib.util, io, contextlib
src, dst, SY, FARM, GEN_HEAD = sys.argv[1:6]
GEN_NEW = sys.argv[6] if len(sys.argv) > 6 else None
HERE = os.path.dirname(os.path.abspath(__file__))
R = os.path.normpath(os.path.join(HERE, '..', '..', '..', '..', '..', '..'))
sys.path.insert(0, os.path.join(R, 'cells', 'gls'))
import gen, dsp_model                                    # noqa: E402  (gen.py's main() is not run)


def load_ext(d, tag):
    sys.path.insert(0, d)
    spec = importlib.util.spec_from_file_location('ext_' + tag, os.path.join(d, 'ext.py'))
    m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
    sys.path.pop(0)
    return m


EXT = {'head': load_ext(GEN_HEAD, 'head')}
if GEN_NEW:
    EXT['s7'] = load_ext(GEN_NEW, 's7')
CONST = {'0': '$PACKER_GND_NET', '1': '$PACKER_VCC_NET'}


def per_pin(c):
    """synthesis JSON (one bit list per port) -> the routed JSON's per-pin form gen.py reads"""
    conns, dirs = {}, {}
    for g, bits in c['connections'].items():
        d = c.get('port_directions', {}).get(g, 'input')
        if len(bits) == 1 and g in ('CARRYIN', 'CLK', 'CEA1', 'CEA2', 'CEB1', 'CEB2', 'CEC', 'CEM', 'CEP', 'CEAD', 'CED',
                                    'CECTRL', 'CEALUMODE', 'CECARRYIN', 'CEINMODE', 'RSTA', 'RSTB', 'RSTC', 'RSTM',
                                    'RSTP', 'RSTD', 'RSTCTRL', 'RSTALLCARRYIN', 'RSTALUMODE', 'RSTINMODE'):
            names = [g]
        else:
            names = ['%s%d' % (g, i) for i in range(len(bits))]
        for n, b in zip(names, bits):
            dirs[n] = d
            if b != 'x':
                conns[n] = [b]
    return conns, dirs


def dsp_judge(cname, c):
    """-> (prims.v parameters dict or None, gen.py refusal or None, {tag: generator refusal or 'OK'}, notes)"""
    conns, dirs = per_pin(c)
    # a register control pin synthesis leaves unconnected is tied by nextpnr's packer as a tile constant (DSP_VCC_PINS /
    # DSP_GND_PINS, patches/nextpnr-xilinx-dsp-constpins.patch); gen.py then connects it as 1'b1 / 1'b0.  Which constant
    # does not change the generator's verdict (ext.dsp_cells reads only that the pin is connected): CE as VCC, RST as GND.
    ctl = [p for p, _ in gen.DSP_REG_IN if p != 'CLK' and p not in conns]
    attrs = {'DSP_VCC_PINS': ' '.join(p for p in ctl if p.startswith('CE')),
             'DSP_GND_PINS': ' '.join(p for p in ctl if p.startswith('RST'))}
    cc = {'parameters': c.get('parameters', {}), 'attributes': attrs, 'connections': conns, 'port_directions': dirs}
    try:
        with contextlib.redirect_stderr(io.StringIO()):
            zmux, acasc, extra = gen.dsp_config('c', cc, CONST)
    except SystemExit as e:
        return None, str(e), {}, []
    pd = {'ZMUX': str(zmux), 'ACASC': str(acasc)}
    pd.update({k: v for k, v in re.findall(r'\.(\w+)\((-?\d+)\)', extra)})
    # the instance pins as gen.py writes them: PORT_ORDER always (an unconnected one as 1'b0), the S8 pins where the cell
    # connects them, CLK / CE / RST on a registered cell
    pins = list(gen.PORT_ORDER[gen.DSP_T]) + gen.dsp_ext_conn(cc) + [p for p, _ in gen.dsp_reg_conn(cc)]
    pt = {}
    for p in pins:
        b = conns.get(p)
        pt[p] = ("1'b%s" % b[0]) if b and b[0] in ('0', '1') else ('n_live' if b else "1'b0")
    verdict = {}
    for tag, ext in EXT.items():
        try:
            out = ext.dsp_cells([('DSP48E1_DSP48E1', 'c', pd, pt, 0)])
            name, zm, ac, dpins, douts, dl, preg, bcx = out[0]
            bc = bcx & 1 if tag != 'head' else bcx
            dp = bcx >> 1 & 1 if tag != 'head' else 0
            used = {'ACIN' if ac else 'A', 'BCIN' if bc else 'B'} | ({'PCIN'} if zm else set()) | ({'D'} if dp else set())
            grp = ext.DSP_PIN_GROUP
            pins_in = [('%s%d' % (g, i) if w > 1 or g not in ext.DSP_SINGLE else g) for g, w in ext.DSP_IN for i in range(w)]
            openp = [p for i, p in enumerate(pins_in) if grp[i] in used and not conns.get(p)]
            verdict[tag] = ('REFUSED: operand pin %s open (gen.py writes 1\'b0: gen_sim.py refuses a tied operand)' % openp[0]) \
                if openp else 'OK'
        except SystemExit as e:
            verdict[tag] = 'REFUSED: ' + str(e).replace('DSP48E1 c: ', '')
    # used operand bits tied to a constant in synthesis: the route decides (a routed GND / VCC net through an ICBUF is
    # accepted, horner's; a pin gen.py writes as 1'b0 / 1'b1 is refused by gen_sim.py)
    ac, bc, zm, dp = int(pd['ACASC']), int(pd.get('BCASC', 0)), int(pd['ZMUX']), int(pd.get('DPORT', 0))
    used = {'ACIN' if ac else 'A', 'BCIN' if bc else 'B'} | ({'PCIN'} if zm else set()) | ({'D'} if dp else set())
    tied = sorted(set(p.rstrip('0123456789') for p in pt if pt[p].startswith("1'b") and conns.get(p)) & used)
    return pd, None, verdict, tied


# the leaf cell types a flow synthesis may hold at -run begin:map_luts and the prims.v cell gen.py makes of each after
# nextpnr (generic $_*_ gates and the design's own modules are not leaves; LUTs / INV / MUXF* become SLICE_LUTX /
# SELMUX2_1, FD* SLICE_FFX, LD* SLICE_LATX, IBUF ICBUF-fed pads, OBUF IOB33_OUTBUF, BUFG BUFGCTRL, PS7 PS7_PS7): any
# other leaf type is reported (a type gen_sim.py refuses, e.g. BSCAN, IOB33_INBUF_EN, would come from one)
LEAF_OK = re.compile(r'^(LUT[1-6]|LUT6_2|INV|MUXF[78]|CARRY4|FD[CPRS]E|LD[CP]E|IBUF|OBUF|BUFG|PS7|RAMB18E1|DSP48E1)$')


def scan(js):
    j = json.load(open(js))
    cells = []
    mods = set(j['modules'])
    for mn, m in j['modules'].items():
        for cn, c in m.get('cells', {}).items():
            if c['type'] == 'DSP48E1':
                cells.append(('dsp', cn, c))
            elif c['type'] in ('RAMB18E1', 'RAMB36E1'):
                cells.append(('ram', cn, c))
            if not c['type'].startswith('$') and c['type'] not in mods and not LEAF_OK.match(c['type']):
                cells.append(('other', cn, c))
    return cells


KEYS = ['ZMUX', 'ACASC', 'XMUX', 'YMUX', 'ALUMODE', 'AGATE', 'CIN', 'MUNK', 'DPORT', 'BCASC', 'AREG', 'ACASCREG', 'BREG',
        'BCASCREG', 'CREG', 'MREG', 'PREG', 'ASEL1', 'BSEL1', 'CLKINV']
DEF = {'XMUX': '1', 'YMUX': '1'}


def route_eval(js):
    """-> (verdict per tag, evidence string)"""
    if not js or not os.path.exists(js):
        return None, 'no flow synthesis'
    cells = scan(js)
    cfg = collections.Counter()
    vt = {t: [] for t in EXT}
    gref = []
    nram = sum(1 for k, _, _ in cells if k == 'ram')
    for k, cn, c in cells:
        if k != 'dsp':
            continue
        pd, gr, v, tied = dsp_judge(cn, c)
        if gr:
            gref.append(gr); continue
        key = ' '.join('%s=%s' % (x, pd.get(x, DEF.get(x, '0'))) for x in KEYS if pd.get(x, DEF.get(x, '0')) != DEF.get(x, '0')) or 'default'
        if tied:
            key += ' tied:' + ','.join(tied)
        cfg[key] += 1
        for t in EXT:
            if v[t] != 'OK':
                vt[t].append(v[t])
    ev = 'RAMB18E1 %d; DSP48E1 %d: %s' % (nram, sum(cfg.values()) + len(gref),
                                          ' | '.join('%dx %s' % (n, k) for k, n in sorted(cfg.items())) or '-')
    if gref:
        ev += ' | gen.py refuses %d: %s' % (len(gref), gref[0][:160])
    oth = collections.Counter(c['type'] for k, _, c in cells if k == 'other')
    if oth:
        ev += ' | other leaf cell types: %s' % ', '.join('%dx %s' % (n, t) for t, n in sorted(oth.items()))
    out = {}
    for t in EXT:
        ws = collections.Counter(w[len('REFUSED: '):] for w in vt[t])
        out[t] = 'OK' if not vt[t] and not gref else 'REFUSED: ' + '; '.join(
            ['%d DSP48E1: %s' % (n, x) for x, n in sorted(ws.items())] + (['gen.py refuses %d DSP48E1' % len(gref)] if gref else []))
        if oth:
            out[t] = ('CHECK: leaf cell types %s' % sorted(oth)) if out[t] == 'OK' else out[t] + '; CHECK: leaf cell types %s' % sorted(oth)
    return out, ev


def farm_index(path):
    ev = collections.defaultdict(list)
    for l in open(path):
        q, t, tk, r = (l.rstrip('\n').split('\t') + ['', '', '', ''])[:4]
        st = re.search(r'status=(\S+)', r); md = re.search(r'gen_md5=(\S+)', r); rs = re.search(r'reason=(\S+)', r)
        st = st.group(1) if st else 'no-result'; md = md.group(1) if md else '-'
        why = ''
        if rs and 'GENSIM-REFUSED' in rs.group(1):
            why = re.search(r'GENSIM-REFUSED[^;]*', rs.group(1)).group(0).replace('_', ' ')[:140]
        if q.startswith('gensuite'):
            m = re.search(r'(research/data/\S+\.spec)', tk)
            fm = re.search(r' s\d+ (\S+) research', tk)
            if not m or not fm:
                continue
            key = ('ours', {'u8': 'x8'}.get(fm.group(1), fm.group(1)), m.group(1))
        else:
            m = re.search(r'task \d+: (\S+) s(\d+) (\S+) ', tk)
            if not m:
                continue
            key = ('dynamatic', {'u8': 'x8'}.get(m.group(3), m.group(3)), m.group(1), m.group(2))
        ev[key].append('%s/%s %s [%s]%s' % (q, t, st, md, (' ' + why) if why else ''))
    return ev


def jpath(side, form, k, seed, source):
    if side == 'ours':
        return os.path.join(SY, 'ours', source[:-5].replace('/', '_'), 'bdc_%s.json' % k)
    return os.path.join(SY, 'dyn', source.replace('/', '_'), 'dynsil_top.json')


if __name__ == '__main__':
    L = open(src).read().rstrip('\n').split('\n')
    hdr = L[0].split('\t')
    farm = farm_index(FARM)
    cols = ['with_gen_head'] + (['with_gen_s7'] if GEN_NEW else []) + ['evidence_s7', 'farm_gen', 'prediction_vs_farm']
    out = ['\t'.join(hdr + cols)]
    cnt = collections.Counter(); disagree = []
    cache = {}
    for l in L[1:]:
        f = l.split('\t')
        side, form, k, seed, source = f[:5]
        js = jpath(side, form, k, seed, source)
        if js not in cache:
            cache[js] = route_eval(js)
        v, ev = cache[js]
        fkey = (side, form, source) if side == 'ours' else (side, form, k, seed)
        fe = farm.get(fkey, [])
        fs = '; '.join(fe) or '-'
        row = []
        for t in ['head'] + (['s7'] if GEN_NEW else []):
            row.append(v[t] if v else 'NO-ARTEFACT')
            cnt[(side, t, (v[t] if v else 'NO-ARTEFACT').split(':')[0])] += 1
        # the farm ran HEAD's generator (gen_md5 195dfdd5) or an older one (184db0e5 / 48771fde): its generate-time
        # verdict on the routed netlist against this prediction for HEAD
        pvf = '-'
        if fe and v:
            fref = any('GENSIM-REFUSED' in x for x in fe)
            pref = v['head'] != 'OK'
            pvf = 'agree' if fref == pref else ('DISAGREE: farm %s, prediction %s' % ('refused' if fref else 'accepted',
                                                                                     'refused' if pref else 'accepted'))
            if fref != pref:
                disagree.append((side, form, k, seed, pvf, fs[:200]))
        out.append('\t'.join(f + row + [ev, fs, pvf]))
    open(dst, 'w').write('\n'.join(out) + '\n')
    # the Dynamatic validation routes (suite/dyn/routes_dyn.tsv part v, gendyn_v), not in census.tsv's list: the same
    # columns, written beside the census (DST with _val before .tsv)
    RD = os.path.join(R, 'research/data/speed/gen/suite/dyn/routes_dyn.tsv')
    vout = ['\t'.join(['side', 'form', 'kernel', 'seed', 'source'] + cols)]
    for l in open(RD):
        if l.startswith('#') or not l.strip():
            continue
        f = l.rstrip('\n').split('\t')
        if f[1] != 'v':
            continue
        k, seed, form, fr = f[2], f[3], {'u8': 'x8', 'u4': 'x4'}.get(f[4], f[4]), f[5]
        js = os.path.join(SY, 'dyn', '%s_%s' % (fr, k), 'dynsil_top.json')
        if js not in cache:
            cache[js] = route_eval(js)
        v, ev = cache[js]
        fe = farm.get(('dynamatic', form, k, seed), [])
        fs = '; '.join(fe) or '-'
        row = [v[t] if v else 'NO-ARTEFACT' for t in ['head'] + (['s7'] if GEN_NEW else [])]
        for t, x in zip(['head'] + (['s7'] if GEN_NEW else []), row):
            cnt[('dyn-val', t, x.split(':')[0])] += 1
        pvf = '-'
        if fe and v:
            fref = any('GENSIM-REFUSED' in x for x in fe); pref = v['head'] != 'OK'
            pvf = 'agree' if fref == pref else 'DISAGREE: farm %s, prediction %s' % ('refused' if fref else 'accepted', 'refused' if pref else 'accepted')
            if fref != pref:
                disagree.append(('dyn-val', form, k, seed, pvf, fs[:200]))
        vout.append('\t'.join(['dynamatic', form, k, seed, '%s/%s' % (fr, k)] + row + [ev, fs, pvf]))
    open(dst[:-4] + '_val.tsv', 'w').write('\n'.join(vout) + '\n')
    for key in sorted(cnt):
        print(*key, cnt[key])
    print('prediction vs farm disagreements: %d' % len(disagree))
    for d in disagree:
        print('  ', *d)
