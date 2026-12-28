#!/usr/bin/env python3
"""coverage.py [GEN_DIR] -- the stage 7 census's static half: every parameter of every cells/gls/prims.v module (both the
GLS_FID and the plain variant) against what the generator in GEN_DIR (default: this checkout's research/data/speed/gen)
accepts, derived from its own tables: gen_sim.py's cell-type set and per-type parameter sets (LKNOWN, netparse.MUX_DEF /
CARRY_DEF / FF_KNOWN / LAT_KNOWN, ICBUF {D}, BUFG {TI0O}), ext.py's RAM_STRUCT / RAM_DLY / RAM_PORTB_P and DSP_STRUCT_OK /
DSP_DLY.  One line per (module, parameter): prims.v's default, then
  any          the generator takes every value (a delay, an INIT, an inversion it models);
  {..}         only these values (DSP_STRUCT_OK) -- the parameters a route can be refused on, which the per-route census
               (census_s7.py) checks with ext.dsp_cells itself;
  NOT-ACCEPTED a parameter prims.v has that the generator refuses whenever gen.py writes it;
and a line per module the generator refuses as a cell type.  The value restrictions beyond single parameters (DSP_REG_OK,
the registered patterns, DPORT only on a combinational cell, control pins only on a registered cell, LUT OUSE 5 / 6 with
no resolver on the unused half) are listed at the end; census_s7.py applies them through ext.dsp_cells, not this list."""
import os, re, sys
HERE = os.path.dirname(os.path.abspath(__file__))
R = os.path.normpath(os.path.join(HERE, '..', '..', '..', '..', '..', '..'))
G = os.path.abspath(sys.argv[1]) if len(sys.argv) > 1 else os.path.join(R, 'research/data/speed/gen')
sys.path.insert(0, G)
import ext, netparse                                       # noqa: E402
gs = open(os.path.join(G, 'gen_sim.py')).read()
types = set(re.findall(r"'(\w+)'", re.search(r"unknown = set\(by\) - \{(.*?)\}", gs, re.S).group(1)))
lk = re.search(r"LKNOWN = (\{.*?\}) \| \\\s*(\{.*?\})\n", gs, re.S)
LKNOWN = eval(lk.group(1)) | eval(lk.group(2))
ACC = {
    'ICBUF': {'D': 'any'},
    'SLICE_LUTX': {k: 'any' for k in LKNOWN},
    'SELMUX2_1': {k: 'any' for k in netparse.MUX_DEF},
    'CARRY4': {k: 'any' for k in netparse.CARRY_DEF},
    'SLICE_FFX': {k: 'any' for k in netparse.FF_KNOWN},
    'SLICE_LATX': {k: 'any' for k in netparse.LAT_KNOWN},
    'BUFGCTRL': {'TI0O': 'any'},
    'RAMB18E1_RAMB18E1': dict({k: 'any' for k in ext.RAM_STRUCT}, **{k: 'any' for k, _ in ext.RAM_DLY},
                              **{k: 'any' for k in ext.RAM_PORTB_P}),
    'DSP48E1_DSP48E1': dict({k: '{%s}' % ','.join(str(x) for x in sorted(v)) for k, v in ext.DSP_STRUCT_OK.items()},
                            **{k: 'any' for k in ext.DSP_DLY}),
    'IOB33_OUTBUF': {}, 'PAD': {}, 'PSEUDO_VCC': {}, 'PSEUDO_GND': {}, 'PS7_PS7': {},
}
P = open(os.path.join(R, 'cells/gls/prims.v')).read()
mods = {}
for m in re.finditer(r'^module (\w+)\b(.*?)^endmodule', P, re.S | re.M):
    name, body = m.group(1), m.group(2)
    for pm in re.finditer(r'\bparameter\b([^;]*);', body):
        txt = re.sub(r'\b(integer|real|signed|\[[^\]]*\])\b', ' ', pm.group(1))
        for item in txt.split(','):
            kv = item.strip().split('=', 1)
            k = kv[0].split()[-1] if kv[0].split() else None
            if k and re.match(r'^[A-Za-z_]\w*$', k):
                mods.setdefault(name, {}).setdefault(k, kv[1].strip() if len(kv) > 1 else '')
    mods.setdefault(name, {})
# can a netlist the generator reads carry the parameter at all: its name as a token in the writers (cells/gls/*.py: gen.py,
# dsp_model.py, the gsplit / probe generators)
W = ''.join(open(os.path.join(R, 'cells/gls', f)).read() for f in sorted(os.listdir(os.path.join(R, 'cells/gls'))) if f.endswith('.py'))


def written(k):
    return 'yes' if re.search(r'(?<![A-Za-z0-9_])%s(?![A-Za-z0-9_])' % re.escape(k), W) else 'no'


print('# module\tparameter\tprims.v default\tgenerator (%s) accepts\tnamed in cells/gls/*.py' % os.path.relpath(G, R))
restricted = []
for name in sorted(mods):
    if name not in types:
        print('%s\t-\t-\tCELL TYPE NOT ACCEPTED (gen_sim.py refuses the type)' % name)
        continue
    acc = ACC.get(name, {})
    for k in sorted(mods[name]):
        a = acc.get(k, 'NOT-ACCEPTED')
        print('%s\t%s\t%s\t%s\t%s' % (name, k, mods[name][k], a, written(k)))
        if a != 'any':
            restricted.append((name, k, a, written(k)))
    for k in sorted(set(acc) - set(mods[name])):
        print('%s\t%s\t(not a prims.v parameter)\t%s' % (name, k, acc[k]))
print('# value-restricted or not accepted: %d' % len(restricted))
for r in restricted:
    print('#   %s %s %s (named in cells/gls/*.py: %s)' % r)
print('# combination rules (ext.dsp_cells / gen_sim.py, applied per route by census_s7.py): registered = any of AREG ACASCREG '
      'BREG BCASCREG PREG; registered needs (AREG, ACASCREG, BREG, BCASCREG) in {(1,1,1,1), (1,1,0,0)}, ACASC = 0, '
      '(ZMUX, PREG) in %s; %s; DPORT = 1 only on a combinational cell; CE / RST pins only on a registered cell; a used '
      'operand pin open or tied to a constant net is refused (gen_sim.py); LUT: OUSE 5 or 6 (or absent with one output), '
      'no resolver on the unused half.  (SLICE_FFX TDI is named in cells/gls/gen.py only as a BSCAN pin, not as the '
      'GLS_FID parameter.)' % (sorted(ext.DSP_REG_OK),
                               'MREG = 1 only with (AREG, ACASCREG, BREG, BCASCREG) = (1,1,1,1), ACASC = 0 and (ZMUX, PREG) in %s'
                               % sorted(ext.DSP_REG_OK_M) if hasattr(ext, 'DSP_REG_OK_M') else 'MREG = 0 only'))
