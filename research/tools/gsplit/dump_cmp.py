#!/usr/bin/env python3
"""dump_cmp.py FULL_DIR SPLIT_DIR -- the event-graph dump on gsplit's netlist against the dump of the whole netlist
(research/data/gsplit/README.md section 7; research/tools/gsplit/dump_split_ab.sh makes both dirs).

Compares every net's value-change list (times and values) in FULL_DIR/dump.vcd and SPLIT_DIR/dump.vcd, and attributes
each net to the gsplit class of the cell that drives it (through ICBUFs: a routed wire counts for the cell at its
source; SPLIT_DIR/netlist_baked.v and SPLIT_DIR/netlist_split.v.class.tsv).
  by name:   kernel = a nets.map name under bridge_i.udut. (what eventgraph.py, hold_trace.py, hold_bits.py,
             select_arrival.py, mux_settle.py read); mem_busy = bridge_i.mem_busy (eventgraph.py's host windows);
  by driver: kernel, bflop, launch, latch, loop, ps7, clock, other: the cells the split keeps at gate level;
             interior: the cycle-level harness (differs by design: driven at the edge, or not at all);
             capture: the capture cone's combinational cells, which read interior nets the split drives half a bench
             period after the edge -- their transients move, the capture flops' Q (bflop) must not.
EXACT when: every kernel-named net is identical; bridge_i.mem_busy is identical from 2 ns on (gsplit drives its
interior nets from its #2000 settle; before that the net is x where the gate's async clear made it 0 at time 0); every
net driven by a gate-level cell other than the capture cone is identical.  Prints the counts and DUMP-SPLIT-EXACT or
DUMP-SPLIT-DIFFERENT.  Negative control (2026-12-05): one value change of one kernel net (xorshift s1 n7372, the 10th of
its 22) dropped from the split dump -> DIFFERENT."""
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '../../../cells/gls/ps'))
from gsplit_lib import parse_netlist

GATE = ('kernel', 'bflop', 'launch', 'latch', 'loop', 'ps7', 'clock', 'other', 'timing')


def load(path, keepnets=()):
    """net -> (hash of its (time, value) changes, number of changes); and the change lists of keepnets"""
    code2net, h, n, ev, kc = {}, {}, {}, {}, set()
    t = 0
    with open(path) as f:
        for l in f:
            if l.startswith('$var'):
                p = l.split()
                code2net.setdefault(p[3], []).append(p[4])
                continue
            if l.startswith('$enddefinitions'):
                kc = {c for c, ns in code2net.items() if any(x in keepnets for x in ns)}
            if not l or l[0] == '$':
                continue
            c = l[0]
            if c == '#':
                t = int(l[1:]); continue
            if c in '01xzXZ':
                v, code = c, l[1:].strip()
            elif c in 'bBrR':
                v, code = l.split()
            else:
                continue
            h[code] = hash((h.get(code, 0), t, v)); n[code] = n.get(code, 0) + 1
            if code in kc: ev.setdefault(code, []).append((t, v))
    out = {net: (h.get(code, 0), n.get(code, 0)) for code, nets in code2net.items() for net in nets}
    return out, {net: ev.get(code, []) for code, nets in code2net.items() for net in nets if net in keepnets}


def settled(e, t0=2000):
    """the value at t0, then every change after it"""
    v0 = [v for t, v in e if t <= t0]
    return (v0[-1] if v0 else None, [(t, v) for t, v in e if t > t0])


def names(d):
    m = {}
    for l in open(d + '/nets.map'):
        if l.startswith('#'): continue
        p = l.split()
        if len(p) >= 2: m.setdefault(p[0], []).append(p[1])
    return m


def drvcls(S):
    _, _, insts, _ = parse_netlist(S + '/netlist_baked.v')
    drv = {}
    for i in insts:
        for p, n in i.outs().items(): drv[n] = i
    c = dict(l.split('\t')[:2] for l in open(S + '/netlist_split.v.class.tsv'))

    def src(n):
        while n in drv and drv[n].typ == 'ICBUF': n = drv[n].ports['I']
        return n
    return {n: (c.get(drv[src(n)].name, '?') if src(n) in drv else 'undriven') for n in drv}


def cls(nm):
    if any(x.startswith('bridge_i.udut.') for x in nm): return 'kernel'
    if 'bridge_i.mem_busy' in nm: return 'mem_busy'
    return 'harness'


F, S = sys.argv[1], sys.argv[2]
m = names(F)
mbn = {n for n, nm in m.items() if 'bridge_i.mem_busy' in nm}
dc = drvcls(S)
# gsplit's 'timing' cells (interior flops that fail the static hold / setup check, kept at gate level with their pins' comb
# cones; cells/gls/ps/gsplit.py): gate level, but their inputs from the model start at its 2 ns settle, so they settle
# later than the whole netlist's after time 0 -- compared from TSET on (value at TSET, then every change)
TSET = 5000
tmn = {n for n, k in dc.items() if k == 'timing'}
(a, ea), (b, eb) = load(F + '/dump.vcd', mbn | tmn), load(S + '/dump.vcd', mbn | tmn)
st, bad, bydrv = {}, [], {}
for net in sorted(set(a) | set(b)):
    k = cls(m.get(net, []))
    r = st.setdefault(k, {'both': 0, 'same': 0, 'diff': 0, 'only_full': 0, 'only_split': 0})
    if net in a and net in b:
        r['both'] += 1
        q = bydrv.setdefault(dc.get(net, 'notdriven'), [0, 0, []]); q[0] += 1
        if a[net] == b[net]:
            r['same'] += 1
            continue
        q[1] += 1; q[2].append(net)
        r['diff'] += 1
        if k == 'mem_busy' and settled(ea[net]) == settled(eb[net]):
            r['same_from_2ns'] = r.get('same_from_2ns', 0) + 1
            continue
        if net in tmn and settled(ea[net], TSET) == settled(eb[net], TSET):
            q[1] -= 1; q[2].remove(net); r['diff'] -= 1; r['same'] += 1
            r['timing_same_from_settle'] = r.get('timing_same_from_settle', 0) + 1
            continue
        if k != 'harness': bad.append((net, a[net][1], b[net][1], m.get(net, ['?'])[0]))
    elif net in a: r['only_full'] += 1
    else: r['only_split'] += 1
for k in ('kernel', 'mem_busy', 'harness'):
    if k in st: print('by name   %-9s' % k, ' '.join(f'{x}={y}' for x, y in st[k].items()))
for x in bad[:10]: print('DIFF', *x)
gbad = 0
for k, (n_, d_, l_) in sorted(bydrv.items()):
    print('by driver %-9s nets %6d different %5d %s' % (k, n_, d_, ' '.join(l_[:6])))
    if k in GATE and k != 'kernel': gbad += d_       # a kernel-driven net that differs is in bad unless named otherwise
    if k == 'kernel': gbad += sum(1 for x in l_ if x not in mbn)
exact = not bad and st.get('kernel', {}).get('only_full', 0) == 0 and gbad == 0
print('DUMP-SPLIT-EXACT' if exact else 'DUMP-SPLIT-DIFFERENT')
