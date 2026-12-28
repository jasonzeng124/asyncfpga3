#!/usr/bin/env python3
"""plain_route_pass.py IN.mlir OUT.mlir [--keep DIR] [--bdc BDCDIR] -- the ROUTED plain loop-test rewrite, applied
only when Lean proves it as an instance of the pass `Formal.Rewrite.PlainRoutePass` (shard A, 2026-11-29).

The routed move is `ring_dec_route.py`'s edit: the loop test `slt(i + 1, n)` where `n` reaches the test through
routing (the loop guard's cond_br, the header's mux, if / else branches, forks) becomes `slt(i, n - 1)`, with `n - 1`
made once, between the guard's fork and the guard. Until now it was proved per kernel against the C (tv_gate.sh,
`plain_route_tv`); this script proves it from the graphs alone, by the general theorem:
  1. `ring_dec_route.py IN OUT` (one test per run). No match: OUT = IN, exit 3.
  2. dfimport (formal/tools/dfimport/mlir2lean.py, bdc's own parser and fusion plan) of IN and OUT.
  3. Untrusted search (Python): the guard branch (named as in OUT's import), the bound's routing class K (forward
     closure from the guard's outputs), the counter and test, both ChanInv pairs, the NotMax classes; then the
     renumbering between `rs2p` and OUT's import (rules_iso.py).
  4. One Lean file stating, about the two imports:
        check rulesIn cX = true                            (decide +kernel; Formal.Rewrite.PlainRoutePass)
        renCheck (rs2p rulesIn cX) rulesOut P Ti = true    (decide +kernel; Formal.Rewrite.Rename)
        pass_forward / pass_backward: every complete run of IN's graph from tokens on the arguments only is matched by
        a complete run of OUT's graph (channels renamed by fp P) with the same tokens outside the changed channels,
        and vice versa; `out_kept`: the result channel is not a changed one.
     compiled with `lake env lean`; `#print axioms` must show only propext, Classical.choice, Quot.sound.
Exit 0: OUT is written AND proved equal to IN (token level, Kahn semantics of dfimport's graph). Exit 2: refused
(no certificate, or Lean rejected it): OUT is reset to a copy of IN. Exit 3: nothing matched (OUT = IN).
--bdc BDCDIR: dfimport reads bdc's parser and fusion plan from BDCDIR. The environment (BDC_AUTO, BDC_RING_FUSE, ...)
is passed through: run it with the knobs the import should follow (research's flow: BDC_AUTO=1 BDC_RING_FUSE=0).
NOT covered: dfimport itself (MLIR -> rules) is trusted Python; nothing below the token level.
"""
import json, os, re, shutil, subprocess, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.abspath(os.path.join(HERE, '..', '..', '..'))
LEAN = os.path.join(ROOT, 'formal', 'lean')
sys.path.insert(0, HERE)
import plain_pass as PP  # noqa: E402  (ser, ser_rules, dfimport, the E constants)

SLT, INC, DEC, SLTINC, XOR = PP.SLT, PP.INC, PP.DEC, PP.SLTINC, PP.XOR
SGT = ('bin', ('cmpi', ('sgt',)), 32, ('var', 0), ('var', 1))
EXTUI = ('un', ('extui',), 1, ('var', 0))

class Refused(Exception):
    pass

def io(r):
    k = r[0]
    if k == 'comp': return list(r[1]), [r[2]]
    if k == 'fork': return [r[1]], list(r[2])
    if k == 'branch': return [r[1], r[2]], [r[3], r[4]]
    if k == 'mux': return [r[1]] + list(r[2]), [r[3]]
    if k == 'cm': return [r[1]], [r[2], r[3]]
    if k == 'sink': return [r[1]], []
    raise Refused(f'unknown rule {r}')

def names(path):
    s = open(path).read()
    return json.loads(re.search(r'^def chanNames : List String := (\[.*\])$', s, re.M).group(1))

def one(xs, what):
    if len(xs) != 1: raise Refused(f'{len(xs)} candidates for {what}')
    return xs[0]

def analyse(R, N, na, nmIn, Ro, nmOut):
    """The certificate on IN's import R (N channels): returns (cert dict, rs2p)."""
    prod, readers = {}, {}
    for l, r in enumerate(R):
        ins, outs = io(r)
        for o in outs: prod[o] = l
        for i in ins: readers.setdefault(i, []).append(l)
    # the test: comp [y, kk] c SLT, y the second output of fork s [s0, y], s = inc(e)
    cands = []
    for C, rc in enumerate(R):
        if rc[0] != 'comp' or len(rc[1]) != 2 or rc[3] != SLT: continue
        y, kk = rc[1]; c = rc[2]
        ds = [i for i, r in enumerate(R) if r[0] == 'fork' and len(r[2]) == 2 and r[2][1] == y]
        if len(ds) != 1: continue
        d = ds[0]; s, s0 = R[d][1], R[d][2][0]
        bs = [i for i, r in enumerate(R) if r[0] == 'comp' and r[2] == s and len(r[1]) == 1 and r[3] == INC]
        if len(bs) != 1: continue
        cands.append((C, y, kk, c, d, s, s0, bs[0], R[bs[0]][1][0]))
    # the guard, by name: OUT's conversion comp [x] ne'' DEC feeds a branch; IN's guard is the branch with the same
    # condition channel name
    convs = [r for r in Ro if r[0] == 'comp' and r[3] == DEC and len(r[1]) == 1]
    conv = one(convs, 'the conversion n - 1 in OUT')
    bo = one([r for r in Ro if r[0] == 'branch' and r[2] == conv[2]], 'the guard branch in OUT')
    cbname = nmOut[bo[1]]
    El = one([l for l, r in enumerate(R) if r[0] == 'branch' and nmIn[r[1]] == cbname], 'the guard branch in IN')
    _, cb, ne, t, f = R[El]
    if nmIn[ne] != nmOut[conv[1][0]]: raise Refused('the guard reads another value than OUT converts')
    # the bound's class: forward closure from the guard's outputs through routing
    K, work, tests = set(), [t, f], []
    while work:
        ch = work.pop()
        if ch in K: continue
        K.add(ch)
        for l in readers.get(ch, []):
            r = R[l]
            if r[0] == 'fork': work += r[2]
            elif r[0] == 'branch':
                if r[1] == ch: raise Refused(f'class channel {ch} is a condition (rule {l})')
                work += [r[3], r[4]]
            elif r[0] == 'mux':
                if r[1] == ch: raise Refused(f'class channel {ch} is a select (rule {l})')
                work.append(r[3])
            elif r[0] == 'cm': work.append(r[2])
            elif r[0] == 'sink': pass
            elif r[0] == 'comp':
                if r[3] == SLT and len(r[1]) == 2 and r[1][1] == ch: tests.append(l)
                else: raise Refused(f'class channel {ch} is computed on (rule {l} {r[3]})')
    tc = [x for x in cands if x[0] in tests]
    C, y, kk, c, d, s, s0, b, e = one(tc, 'the loop test on the class')
    if kk not in K: raise Refused('the test does not read the class')
    # the guard pair: fork gF: ge -> [ne, gx]; compare gC: [gx, gk] -> gc (sgt); fork gK: gc -> gos (cb in gos)
    gF = one([l for l, r in enumerate(R) if r[0] == 'fork' and len(r[2]) == 2 and r[2][0] == ne], 'the guard fork')
    ge, gx = R[gF][1], R[gF][2][1]
    gK = one([l for l, r in enumerate(R) if r[0] == 'fork' and cb in r[2]], 'the guard condition fork')
    gc, gos = R[gK][1], R[gK][2]
    gC = prod[gc]; rc = R[gC]
    if rc[0] != 'comp' or len(rc[1]) != 2 or rc[1][0] != gx: raise Refused(f'guard compare {rc}')
    gk = rc[1][1]; gcmp = None
    if rc[3] != SGT:
        if not (rc[3][:4] == SGT[:4] and rc[3][4][0] == 'lit'): raise Refused(f'guard compare is not sgt: {rc[3]}')
        gcmp = rc[3][4][1]
    # the rewrite, as the Lean defines it
    nep, e0, e1 = N, N + 1, N + 2
    rs1 = list(R)
    rs1[El] = ('branch', cb, nep, t, f); rs1[C] = ('comp', [y, kk], c, SLTINC); rs1.append(('comp', [ne], nep, DEC))
    rs2 = list(rs1)
    rs2[b] = ('fork', e, [e0, e1]); rs2[d] = ('comp', [e0], s0, INC); rs2[C] = ('comp', [e1, kk], c, XOR)
    rs2p = list(rs2); rs2p[C] = ('comp', [e1, kk], c, SLT)
    # the test pair, on rs2
    prod2 = {}
    for l, r in enumerate(rs2):
        for o in io(r)[1]: prod2[o] = l
    tK = one([l for l, r in enumerate(rs2) if r[0] == 'fork' and r[1] == c], 'the test result fork')
    tB = one([l for l, r in enumerate(rs2) if r[0] == 'branch' and r[2] == s0], 'the back-edge branch')
    tcb, tt, tf, tos = rs2[tB][1], rs2[tB][3], rs2[tB][4], rs2[tK][2]
    # NotMax classes: backward closure from e1 and kk
    cls, work = {}, [(e1, 1), (kk, 1)]
    while work:
        ch, cl = work.pop()
        if ch in cls:
            if cls[ch] != cl: raise Refused(f'class conflict on {ch}')
            continue
        cls[ch] = cl
        if ch < na: raise Refused(f'input channel {ch} needs class {cl}')
        l = prod2[ch]; r = rs2[l]
        if l == tB:
            if ch != tt: raise Refused(f'test branch output {ch} needs class {cl}')
            continue
        if l == El:
            if ch != t: raise Refused(f'guard branch output {ch} needs class {cl}')
            continue
        if r[0] == 'fork': work.append((r[1], cl))
        elif r[0] == 'mux': work += [(x, cl) for x in r[2]]
        elif r[0] == 'branch': work.append((r[2], cl))
        elif r[0] == 'comp' and cl == 1 and r[3] == EXTUI and len(r[1]) == 1: pass
        else: raise Refused(f'channel {ch} class {cl}: producer {l} {r} not allowed')
    c1 = sorted(x for x, v in cls.items() if v == 1)
    cert = dict(na=na, K=sorted(K), El=El, cb=cb, ne=ne, **{"ne'": nep}, t=t, f=f, C=C, y=y, k=kk, c=c, lb=b, ld=d,
                e=e, s=s, s0=s0, e0=e0, e1=e1, gF=gF, gC=gC, gK=gK, ge=ge, gx=gx, gc=gc, gk=gk, gos=gos, tK=tK,
                tB=tB, tcb=tcb, tt=tt, tf=tf, tos=tos, c1=c1, c2=[])
    if gcmp is not None: cert['gcmp'] = f'some {gcmp}'
    return cert, rs2p

def cert_lean(f):
    return 'def cX : Formal.Rewrite.PlainRoutePass.Cert where\n' + ''.join(f'  {a} := {b}\n' for a, b in f.items())

def refuse(why):
    print('plain_route_pass: REFUSED --', why); return 2

def run(inp, out, tmp):
    r = subprocess.run([sys.executable, os.path.join(HERE, 'ring_dec_route.py'), inp, out], capture_output=True,
                       text=True)
    print(r.stdout.strip())
    if r.returncode == 3 or open(inp).read() == open(out).read():
        print('plain_route_pass: no match, OUT = IN'); return 3
    if r.returncode != 0: return refuse('ring_dec_route.py failed: ' + r.stderr.strip()[-300:])
    fi, fo = os.path.join(tmp, 'in.lean'), os.path.join(tmp, 'out.lean')
    Ri, Ni, oi, na = PP.dfimport(inp, fi, 'PlainRouteIn')
    Ro, No, oo, nao = PP.dfimport(out, fo, 'PlainRouteOut')
    if nao != na: return refuse(f'IN has {na} input channels, OUT {nao}')
    try:
        cert, rs2p = analyse(Ri, Ni, na, names(fi), Ro, names(fo))
    except (Refused, KeyError, IndexError) as x:
        return refuse(f'no certificate: {x}')
    fa = os.path.join(tmp, 'rs2p.txt'); open(fa, 'w').write(PP.ser_rules(rs2p))
    mp = os.path.join(tmp, 'maps.json')
    ri = subprocess.run([sys.executable, os.path.join(HERE, 'rules_iso.py'), fa, fo, mp], capture_output=True, text=True)
    if ri.returncode != 0: return refuse('OUT\'s import is not rs2p up to renaming: ' + ri.stdout[-300:])
    mj = json.load(open(mp))
    ch = {int(a): b for a, b in mj['chan'].items()}; ru = {int(a): b for a, b in mj['rule'].items()}
    KK = max(list(ch) + list(ch.values())) + 1
    freeA = [x for x in range(KK) if x not in ch]; freeB = [x for x in range(KK) if x not in set(ch.values())]
    for a, b in zip(freeA, freeB): ch[a] = b
    P = [ch[x] for x in range(KK)]; Pi = [0] * KK
    for a, b in ch.items(): Pi[b] = a
    T = [ru[l] for l in range(len(ru))]; Ti = [0] * len(ru)
    for a, b in ru.items(): Ti[b] = a
    if oi is None or oo is None: return refuse('no data output channel (chOut) in the import')
    lean = f'''import Formal.Rewrite.PlainRoutePass
import Formal.Rewrite.Rename

/-! GENERATED by formal/tools-A/rewrite/plain_route_pass.py.
IN:  {os.path.abspath(inp)}\nOUT: the candidate written by ring_dec_route.py (copied to OUT on success)
`rulesIn` / `rulesOut` are dfimport's imports of IN / OUT. -/

namespace PlainRouteRun
open Formal.Net.Kahn Formal.Net.GcdHw Formal.Rewrite.IncCmp Formal.Rewrite.PlainRoutePass

def rulesIn : List Rule := {PP.ser_rules(Ri)}

def rulesOut : List Rule := {PP.ser_rules(Ro)}

{cert_lean(cert)}
def P : List Nat := {P}
def Pi : List Nat := {Pi}
def T : List Nat := {T}
def Ti : List Nat := {Ti}

theorem hcheck : check rulesIn cX = true := by decide +kernel
theorem hP : fpCheck P Pi = true := by decide +kernel
theorem hPi : fpCheck Pi P = true := by decide +kernel
theorem hT : fpCheck T Ti = true := by decide +kernel
theorem hTi : fpCheck Ti T = true := by decide +kernel
theorem hRen : renCheck (rs2p rulesIn cX) rulesOut P Ti = true := by decide +kernel
theorem args_fixed : (List.range cX.na).all (fun ch => fp P ch == ch) = true := by decide +kernel
theorem out_maps : fp P {oi} = {oo} := by decide +kernel
/-- The result channel is outside the changed channels, so the theorems speak about the result. -/
theorem out_kept : {oi} ∉ changed cX := by decide +kernel

theorem pass_forward {{σ0 t : Store Nat Nat}} {{n : Nat}} (h0 : ∀ ch, cX.na ≤ ch → σ0 ch = [])
    (hr : Run (step (graph rulesIn)) σ0 n t) (ht : Terminal (step (graph rulesIn)) t) :
    ∃ t' m, Run (step (graph rulesOut)) (renS (fp Pi) σ0) m t' ∧
      Terminal (step (graph rulesOut)) t' ∧ ∀ ch, ch ∉ changed cX → t' (fp P ch) = t ch := by
  obtain ⟨t3, m, r3, ht3, o3⟩ := route_forward hcheck h0 hr ht
  refine ⟨renS (fp Pi) t3, m, run_ren (fp P) (fp Pi) (fp_inv P Pi hP) (fp_inv Pi P hPi) (fp T) (fp Ti)
    (fp_inv T Ti hT) (renCheck_ok hRen) r3,
    terminal_ren (fp P) (fp Pi) (fp_inv P Pi hP) (fp_inv Pi P hPi) (fp T) (fp Ti) (fp_inv Ti T hTi)
      (renCheck_ok hRen) ht3, ?_⟩
  intro ch hc; simp only [renS, fp_inv P Pi hP]; exact o3 ch hc

theorem pass_backward {{σ0' t' : Store Nat Nat}} {{n : Nat}} (h0 : ∀ ch, cX.na ≤ ch → σ0' (fp P ch) = [])
    (hr : Run (step (graph rulesOut)) σ0' n t') (ht : Terminal (step (graph rulesOut)) t') :
    ∃ t m, Run (step (graph rulesIn)) (renS (fp P) σ0') m t ∧ Terminal (step (graph rulesIn)) t ∧
      ∀ ch, ch ∉ changed cX → t ch = t' (fp P ch) := by
  have r3 := run_ren_back (fp P) (fp Pi) (fp_inv P Pi hP) (fp_inv Pi P hPi) (fp Ti) (renCheck_ok hRen) hr
  have ht3 := terminal_ren_back (fp P) (fp Pi) (fp_inv P Pi hP) (fp_inv Pi P hPi) (fp T) (fp Ti)
    (fp_inv T Ti hT) (renCheck_ok hRen) ht
  obtain ⟨t, m, r, htt, o⟩ := route_backward hcheck (fun ch a => h0 ch a) r3 ht3
  exact ⟨t, m, r, htt, fun ch hc => by rw [o ch hc]; rfl⟩

end PlainRouteRun

#print axioms PlainRouteRun.pass_forward
#print axioms PlainRouteRun.pass_backward
#print axioms PlainRouteRun.out_kept
'''
    lf = os.path.join(tmp, 'PlainRouteRun.lean'); open(lf, 'w').write(lean)
    json.dump(cert, open(os.path.join(tmp, 'cert.json'), 'w'))
    env = dict(os.environ); env['PATH'] = os.path.expanduser('~/.elan/bin') + ':' + env.get('PATH', '')
    b = subprocess.run(['lake', 'build', 'Formal.Rewrite.PlainRoutePass', 'Formal.Rewrite.Rename'], cwd=LEAN, env=env,
                       capture_output=True, text=True)
    if b.returncode != 0: return refuse('lake build of PlainRoutePass failed: ' + b.stdout[-400:])
    c = subprocess.run(['lake', 'env', 'lean', lf], cwd=LEAN, env=env, capture_output=True, text=True)
    txt = c.stdout + c.stderr
    open(os.path.join(tmp, 'lean.log'), 'w').write(txt)
    ax = re.findall(r"depends on axioms: \[([^\]]*)\]", txt)
    ok = (c.returncode == 0 and 'error' not in txt and 'sorry' not in txt and len(ax) == 3 and
          all(sorted(a.replace(' ', '').split(',')) == ['Classical.choice', 'Quot.sound', 'propext'] for a in ax[:2]) and
          all(set(a.replace(' ', '').split(',')) <= {'Classical.choice', 'Quot.sound', 'propext'} for a in ax))
    if not ok: return refuse(f'Lean rejected (rc {c.returncode}); see {tmp}/lean.log')
    return 0

def main():
    args = sys.argv[1:]; keep = None
    if '--keep' in args:
        i = args.index('--keep'); keep = args[i + 1]; del args[i:i + 2]
    if '--bdc' in args:
        i = args.index('--bdc'); PP.BDCDIR = args[i + 1]; del args[i:i + 2]
    inp, out = args
    tmp = keep or tempfile.mkdtemp(prefix='plain_route_pass_'); os.makedirs(tmp, exist_ok=True)
    cand = os.path.join(tmp, 'candidate.mlir')
    try:
        rc = run(inp, cand, tmp)
    except Exception as x:  # anything unexpected is a refusal, never a half-applied rewrite
        rc = 2; print('plain_route_pass: REFUSED -- error:', repr(x)[:300])
    if rc == 0:
        shutil.copyfile(cand, out)
        print(f'plain_route_pass: PROVED -- {out} is equal to {inp} (Lean: {tmp}/PlainRouteRun.lean; the pass '
              'Formal.Rewrite.PlainRoutePass; axioms propext, Classical.choice, Quot.sound)')
    else:
        shutil.copyfile(inp, out)
        if rc == 2: print('plain_route_pass: OUT reset to IN')
    return rc

if __name__ == '__main__':
    sys.exit(main())
