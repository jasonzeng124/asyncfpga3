#!/usr/bin/env python3
"""census2.py ROUTE_DIR... -- auditor helper c3 (T274). Every live (non-constant, routed) INPUT pin of every cell: does
the SDF give it an outgoing IOPATH (a walk can leave it), a TIMINGCHECK only (an endpoint by design), or nothing (a walk
dead-ends there)? Counted per (cell type, pin class, X_ORIG_TYPE), separately for nextpnr's SDF and xray.sdf. Also the
SLICE_FFX / SLICE_LUTX modes (latch, async SR, LUTRAM / SRL) and the RAMB18 / DSP48 register configuration."""
import json, re, sys, glob, os, collections
RE_CT = re.compile(r'\(CELLTYPE "([^"]*)"\)')
RE_IO = re.compile(r'\(IOPATH\s+(?:\((?:posedge|negedge)\s+)?(\S+?)\)?\s+(\S+)\s')
RE_INST = re.compile(r'\(INSTANCE\s+(\S*?)\)')
RE_CHK = re.compile(r'\((SETUPHOLD|SETUP|HOLD|RECREM|RECOVERY|REMOVAL|WIDTH|PERIOD)\s+(?:\((?:posedge|negedge)\s+)?(\S+?)\)?\s')
def unesc(s): return re.sub(r'\\(.)', r'\1', s)
def pc(p): return re.sub(r'\d+$', '', re.sub(r'\[\d+\]', '', p))
def sdfpins(path):
    io = collections.defaultdict(set); ck = collections.defaultdict(set); inst = None
    for line in open(path):
        m = RE_INST.search(line)
        if m: inst = unesc(m.group(1)); continue
        m = RE_IO.search(line)
        if m and inst is not None: io[inst].add(m.group(1)); continue
        m = RE_CHK.search(line)
        if m and inst is not None: ck[inst].add(m.group(2))
    return io, ck
tot = collections.Counter(); modes = collections.Counter()
for R in sys.argv[1:]:
    rj = glob.glob(R + '/hw/*_routed.json')[0]; sd = glob.glob(R + '/hw/*.sdf')[0]; xs = R + '/r/xray.sdf'
    top = json.load(open(rj))['modules']['top']
    b2n = {}
    for n, v in top['netnames'].items():
        if v['bits'] and isinstance(v['bits'][0], int): b2n.setdefault(v['bits'][0], n)
    ion, ckn = sdfpins(sd); iox, ckx = sdfpins(xs)
    for cn, c in top['cells'].items():
        t = c['type']; ot = c['attributes'].get('X_ORIG_TYPE', '')
        ker = 'K' if cn.startswith('bridge_i.udut.') else 'H'
        P = c.get('parameters', {})
        if t == 'SLICE_FFX':
            modes[('SLICE_FFX', ot, ker)] += 1
        if t == 'SLICE_LUTX' and any(p.startswith('WA') or p in ('CLK', 'WE', 'DI1', 'DI2') for p in c['connections']):
            modes[('SLICE_LUTX-RAM/SRL', ot, ker)] += 1
        if t in ('DSP48E1_DSP48E1', 'RAMB18E1_RAMB18E1'):
            key = tuple(sorted((k, v) for k, v in P.items() if re.search(r'REG$|^DO._REG|^[AB]REG|^MREG|^PREG|^CREG|^DREG|^ADREG|^OPMODEREG|^ALUMODEREG|^CARRYINREG|^INMODEREG|^READ_WIDTH|^WRITE_WIDTH', k)))
            modes[(t, ot, ker) + key] += 1
        for p, d in c.get('port_directions', {}).items():
            if d != 'input': continue
            b = c['connections'].get(p, [])
            if not b or not isinstance(b[0], int): continue
            n = b2n.get(b[0], '')
            if n.startswith('$PACKER_') or 'GND' in n and n.startswith('$') or 'VCC' in n and n.startswith('$'): continue
            r = top['netnames'].get(n, {}).get('attributes', {}).get('ROUTING')
            if not r: continue
            for tag, io, ck in (('nextpnr', ion, ckn), ('xray', iox, ckx)):
                st = 'iopath' if p in io.get(cn, ()) else ('check-only' if p in ck.get(cn, ()) else 'NONE')
                if st == 'NONE' and t == 'SLICE_LUTX':
                    st = 'NONE(pin not in X_ORIG_PORT: LUT does not read it)' if ('X_ORIG_PORT_' + p) not in c['attributes'] else 'NONE(LUT READS IT)'
                tot[(tag, t, pc(p), ot, st)] += 1
        if t == 'RAMB18E1_RAMB18E1':
            for p, b in c['connections'].items():
                if p.startswith('DOBDO') or p.startswith('DOPBDOP'):
                    if b and isinstance(b[0], int) and top['netnames'].get(b2n.get(b[0], ''), {}).get('attributes', {}).get('ROUTING'):
                        modes[('RAMB18 port-B read output routed', ker)] += 1
        if t == 'SLICE_FFX' and ot in ('LDCE', 'LDPE'):
            modes[('LDCE xray IOPATHs', tuple(sorted(iox.get(cn, ()))), 'live ins', tuple(sorted(p for p, d in c['port_directions'].items() if d == 'input' and c['connections'].get(p))))] += 1
for k, v in sorted(tot.items()):
    print('%-8s %-20s %-14s %-10s %-10s %8d' % (k + (v,)))
print('## modes')
for k, v in sorted(modes.items(), key=str):
    print(v, k)
