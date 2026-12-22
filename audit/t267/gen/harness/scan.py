#!/usr/bin/env python3
"""scan.py NETLIST... -- structural census of a real cells/gls netlist (netlist_split.v / netlist_baked.v) for the
structures the T267 divergences need.  Parses with research's own netparse.py (the generator's parser)."""
import sys, collections
sys.path.insert(0, '/tmp/bot/t267/gen/src')
import netparse

def scan(path):
    ir = netparse.parse(path)
    cells = ir['cells']
    drv = {}
    rd = collections.defaultdict(list)
    OUTS = {'ICBUF': ['O'], 'SLICE_LUTX': ['O5', 'O6'], 'SELMUX2_1': ['OUT'], 'CARRY4': netparse.CARRY_OUTS,
            'SLICE_FFX': ['Q'], 'SLICE_LATX': ['Q'], 'BUFGCTRL': ['O'], 'IOB33_OUTBUF': ['OUT'], 'PSEUDO_VCC': ['Y'],
            'PSEUDO_GND': ['Y']}
    import re
    for typ, name, pd, pt, ln in cells:
        outs = OUTS.get(typ)
        if typ == 'PS7_PS7':
            outs = [p for p in pt if not p.startswith('MAXIGP0ACLK') and not re.match(r'MAXIGP0(ARREADY|AWREADY|BID|BVALID|RDATA|RID|RVALID|WREADY)', p)]
        elif typ == 'RAMB18E1_RAMB18E1':
            outs = [p for p in pt if p.startswith('DO')]
        elif typ == 'DSP48E1_DSP48E1':
            outs = [p for p in pt if re.match(r'(P|PCOUT|ACOUT|BCOUT)\d', p)]
        outs = outs or []
        for p, s in pt.items():
            if not s:
                continue
            if p in outs:
                drv[s] = (typ, name, p)
            else:
                rd[s].append((typ, name, p))
    for a, b in ir['assigns']:
        drv[a] = ('assign', b, '')
    c = collections.Counter(x[0] for x in cells)
    r = collections.OrderedDict()
    r['cells'] = dict(c)
    # unconnected data pins
    unc = collections.Counter()
    for typ, name, pd, pt, ln in cells:
        if typ == 'SELMUX2_1':
            for p in ('D0', 'D1', 'S0'):
                if not pt.get(p): unc['MUX.' + p] += 1
        elif typ == 'CARRY4':
            used = [o for o in netparse.CARRY_OUTS if pt.get(o)]
            need = set(sum((netparse.CARRY_DEPS[o] for o in used), []))
            for p in need:
                if not pt.get(p): unc['C4.' + p] += 1
        elif typ in ('SLICE_FFX', 'SLICE_LATX'):
            for p in ('CK', 'D', 'CE', 'SR'):
                if not pt.get(p): unc[typ[6:9] + '.' + p] += 1
    r['unconnected_data_pins'] = dict(unc)
    # nets read but never driven
    und = [s for s in rd if s not in drv and not s.startswith("1'b")]
    r['undriven_read_nets'] = len(und)
    r['undriven_readers'] = dict(collections.Counter(t + '.' + p for s in und for t, n, p in rd[s]).most_common(12))
    # cell pins on a net that is not an ICBUF output (no wire cell in between)
    icout = set(pt['O'] for typ, name, pd, pt, ln in cells if typ == 'ICBUF')
    direct = collections.Counter()
    for s, lst in rd.items():
        if s in icout or s.startswith("1'b"):
            continue
        for t, n, p in lst:
            if t not in ('ICBUF',):
                direct['%s.%s<-%s' % (t, re.sub(r'\d+$', '', p), drv.get(s, ('?',))[0])] += 1
    r['pins_not_behind_icbuf'] = dict(direct.most_common(15))
    # nets with several ICBUF readers (vvp wakes their threads in reverse order)
    nic = collections.Counter(sum(1 for t, n, p in lst if t == 'ICBUF') for s, lst in rd.items())
    r['nets_by_icbuf_fanout'] = {k: v for k, v in sorted(nic.items()) if k > 1}
    # delay census
    D = [netparse.pval(pd['D']) for typ, name, pd, pt, ln in cells if typ == 'ICBUF']
    r['icbuf_D_min_max'] = (min(D), max(D)) if D else None
    r['icbuf_D_zero'] = sum(1 for d in D if d == 0)
    r['icbuf_D_ge_65536'] = sum(1 for d in D if d >= 65536)
    lt = [netparse.pval(v) for typ, name, pd, pt, ln in cells if typ == 'SLICE_LUTX' for k, v in pd.items() if k.startswith('TA')]
    r['lut_arc_min_max'] = (min(lt), max(lt)) if lt else None
    r['lut_arc_le1'] = sum(1 for d in lt if d <= 1)
    r['lut_meta'] = sum(1 for typ, name, pd, pt, ln in cells if typ == 'SLICE_LUTX' and (pd.get('META6') or pd.get('META5')))
    # RAM pins
    rams = [(name, pt) for typ, name, pd, pt, ln in cells if typ == 'RAMB18E1_RAMB18E1']
    r['rams'] = len(rams)
    r['ram_clk_drivers'] = dict(collections.Counter(drv.get(pt.get('CLKARDCLK'), ('none',))[0] for n, pt in rams))
    return r

if __name__ == '__main__':
    import json
    for p in sys.argv[1:]:
        print('==', p)
        print(json.dumps(scan(p), indent=1))
