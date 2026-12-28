#!/usr/bin/env python3
"""prim_cvc.py RES_DIR OUT [CLASS...] -- OSS CVC as a third arm of gen_prim's primitive differential harness
($SHARED/helpers/gen_prim/keep/: harness.py, cases.py, stim_ps7.v, cmp.py). RES_DIR = one of its result dirs (results.jsonl
plus <cls>/<case>/netlist_split.v and r_<tag>/stim.txt, read only). Per case: vvp (iverilog with HEAD's cells/gls, the
harness's own command) and CVC (cvc_prep.py + cvc64) built from the SAME netlist_split.v; per stimulus both run with the
harness's plusargs (+STIM +TEND +VCD and the entry's extras); the two VCDs compared with gen_prim's cmp.py rules (every
1-bit wire of tb_ps.dut, value at the END of each time step, repeats dropped, t < TEND) and the printed output compared
without simulator banners. One row per stimulus to OUT/rows.tsv: cls case tag gen_vs_vvp(harness's status) cvc_vs_vvp
nets changes_vvp changes_cvc differing out_same first_diff."""
import json, os, subprocess, sys, shutil, re
RES, OUT = sys.argv[1], os.path.abspath(sys.argv[2]); ONLY = set(sys.argv[3:])
GP = os.environ.get('GP_KEEP', os.path.join(os.environ['SHARED'], 'helpers/gen_prim/keep'))
sys.path.insert(0, GP)
import cmp as cmpmod
R = os.environ.get('R', '/tmp/bot/repo'); GLS = os.path.join(R, 'cells/gls'); TB = os.path.join(GLS, 'ps/tb_ps.v')
CVC = os.environ['CVC']; S = os.path.dirname(os.path.abspath(__file__))
STIM = os.path.join(GP, 'stim_ps7.v')

def sh(cmd, cwd, out=None, timeout=1800):
    r = subprocess.run(cmd, cwd=cwd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=timeout)
    return r.returncode, r.stdout.decode(errors='replace')

def clean(s):
    keep = []
    lines = s.split('\n'); i = 0
    if lines and lines[0].startswith('OSS_CVC_'):
        while i < len(lines) and not lines[i].startswith('Today is '): i += 1
        i += 1
    while i < len(lines):
        l = lines[i]; i += 1
        if l == 'Highest level modules:':
            while i < len(lines) and lines[i] != '': i += 1
            continue
        if not l.strip() or l.startswith('VCD info:') or re.match(r'\s+There were 0 error\(s\), 0 warning\(s\)', l): continue
        m = re.match(r'\S+:\d+: \$finish called at (\d+) \(1ps\)$', l) or \
            re.match(r'Halted at location \*\*\S+\(\d+\) time (\d+) from call to \$finish\.$', l)
        if m: keep.append('FINISH ' + m.group(1)); continue
        keep.append(l)
    return '\n'.join(keep)

def build(cdir, bdir):
    os.makedirs(bdir, exist_ok=True)
    shutil.copy(os.path.join(cdir, 'netlist_split.v'), bdir)
    if not os.path.exists(os.path.join(bdir, 'run.vvp')):
        rc, o = sh(['iverilog', '-gspecify', '-DGLS_TRANSPORT_IC', '-DGLS_FID', '-I' + GLS, '-I.', '-o', 'run.vvp', TB,
                    'netlist_split.v', os.path.join(GLS, 'prims.v'), STIM], bdir)
        if rc: return 'iverilog: ' + o[-300:]
    c = os.path.join(bdir, 'c')
    if not os.path.exists(os.path.join(c, 'cvcsim')):
        os.makedirs(c, exist_ok=True)
        rc, o = sh(['python3', '-I', os.path.join(S, 'cvc_prep.py'), GLS, os.path.join(bdir, 'netlist_split.v'), c], bdir)
        if rc: return 'cvc_prep: ' + o[-300:]
        if os.environ.get('PRIM_CVC_NC'):   # negative control: the first ICBUF with D > 0 gets +1 ps in CVC's copy only
            nl = open(os.path.join(c, 'netlist_split.v')).read()
            m = re.search(r'ICBUF #\(\.D\((\d+)\)\)', nl[nl.index('ICBUF #(.D('):]) and \
                next(mm for mm in re.finditer(r'ICBUF #\(\.D\((\d+)\)\)', nl) if int(mm.group(1)) > 0)
            nl = nl[:m.start(1)] + str(int(m.group(1)) + 1) + nl[m.end(1):]
            open(os.path.join(c, 'netlist_split.v'), 'w').write(nl)
        rc, o = sh([CVC, '+large', '+suppress_warns+531+', '+define+GLS_TRANSPORT_IC', '+define+GLS_FID', '+define+CVC_NO_SDF',
                    '+incdir+' + c + '+', '-o', 'cvcsim', 'tb_ps.v', 'netlist_split.v', 'prims.v', STIM], c)
        open(os.path.join(c, 'compile.log'), 'w').write(o)
        if 'ERROR' in o or not os.path.exists(os.path.join(c, 'cvcsim')): return 'cvc compile: ' + o[-300:]
    return ''

rows = []
os.makedirs(OUT, exist_ok=True)
built = {}
for line in open(os.path.join(RES, 'results.jsonl')):
    e = json.loads(line)
    cls, case, tag, st = e.get('cls'), e.get('case'), e.get('tag'), e.get('status')
    if ONLY and cls not in ONLY: continue
    cdir = os.path.join(RES, cls, case); stim = os.path.join(cdir, 'r_' + str(tag), 'stim.txt')
    if st in (None, 'REFUSED') or not os.path.exists(stim) or not os.path.exists(os.path.join(cdir, 'netlist_split.v')):
        continue
    bdir = os.path.join(OUT, cls, case)
    if bdir not in built: built[bdir] = build(cdir, bdir)
    if built[bdir]:
        rows.append([cls, case, tag, st, 'BUILD-FAILED', built[bdir].replace('\n', ' ')[:200]]); continue
    rd = os.path.join(bdir, 'r_' + str(tag)); os.makedirs(rd, exist_ok=True)
    tend_ns = e['tend']; tend = tend_ns * 1000
    pa = ['+STIM=' + stim, '+TEND=%d' % tend_ns] + list(e.get('plus') or [])
    rc1, vo = sh(['vvp', '-n', os.path.join(bdir, 'run.vvp'), '+VCD=' + os.path.join(rd, 'vvp.vcd')] + pa, rd)
    rc2, co = sh([os.path.join(bdir, 'c', 'cvcsim'), '+VCD=' + os.path.join(rd, 'cvc.vcd')] + pa, os.path.join(bdir, 'c'))  # CVC re-opens its sources at run time
    a, _ = cmpmod.read_vcd(os.path.join(rd, 'vvp.vcd'), tend)
    b, _ = cmpmod.read_vcd(os.path.join(rd, 'cvc.vcd'), tend)
    names = sorted((set(a) | set(b)) - {'1b0', '1b1'})
    nd = 0; na = nb = 0; first = None
    for n in names:
        la, lb = cmpmod.norm(a.get(n, [])), cmpmod.norm(b.get(n, []))
        na += len(la); nb += len(lb)
        if la != lb:
            nd += 1; k = 0
            while k < min(len(la), len(lb)) and la[k] == lb[k]: k += 1
            ta = la[k] if k < len(la) else None; tb = lb[k] if k < len(lb) else None
            t = min(x[0] for x in (ta, tb) if x)
            if first is None or t < first[0]: first = (t, n, ta, tb)
    osame = clean(vo) == clean(co)
    cv = 'SAME' if nd == 0 and osame and len(names) > 0 else 'DIFF'
    rows.append([cls, case, tag, st, cv, 'nets %d changes vvp %d cvc %d differing %d out_same %s %s' %
                 (len(names), na, nb, nd, osame, ('first t=%d %s vvp=%s cvc=%s' % first) if first else '')])
    for f in ('vvp.vcd', 'cvc.vcd'):
        if os.path.exists(os.path.join(rd, f)) and cv == 'SAME': os.remove(os.path.join(rd, f))
    if not osame: open(os.path.join(rd, 'out_vvp.txt'), 'w').write(clean(vo)); open(os.path.join(rd, 'out_cvc.txt'), 'w').write(clean(co))
    print('\t'.join(str(x) for x in rows[-1]), flush=True)
with open(os.path.join(OUT, 'rows.tsv'), 'a') as f:
    for r in rows: f.write('\t'.join(str(x) for x in r) + '\n')
