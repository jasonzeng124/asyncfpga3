#!/usr/bin/env python3
"""plain_const_pass.py IN.mlir OUT.mlir [--keep DIR] [--bdc BDCDIR] -- the loop-test move against a CONSTANT bound
(`ult(i + 1, c)` -> `ult(i, c - 1)`, ring_dec_route.py's constant path), applied only when Lean proves it as an instance
of the pass `Formal.Rewrite.ConstPass` (shard A, 2026-11-29). The side condition is structural: the counter's tokens
are below 2^kw (a class whose only source is `extui kw`, kw < w), so `i + 1` never wraps; no loop invariant.
The rest of this docstring is plain_route_pass.py's, which this script follows step for step:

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
        renCheck (rs3 rulesIn cX) rulesOut P Ti = true    (decide +kernel; Formal.Rewrite.Rename)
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
    """The ConstPass certificate on IN's import R."""
    prod = {}
    for l, r in enumerate(R):
        for o in io(r)[1]: prod[o] = l
    cands = []
    for C, rc in enumerate(R):
        if rc[0] != 'comp' or len(rc[1]) != 2: continue
        e_ = rc[3]
        if not (e_[0] == 'bin' and e_[1] == ('cmpi', ('ult',)) and e_[3] == ('var', 0) and e_[4][0] == 'lit'): continue
        w, cst = e_[2], e_[4][1]
        y, kk = rc[1]; c = rc[2]
        ds = [i for i, r in enumerate(R) if r[0] == 'fork' and len(r[2]) == 2 and r[2][1] == y]
        if len(ds) != 1: continue
        d = ds[0]; s, s0 = R[d][1], R[d][2][0]
        inc = ('bin', ('addi',), w, ('var', 0), ('lit', 1))
        bs = [i for i, r in enumerate(R) if r[0] == 'comp' and r[2] == s and len(r[1]) == 1 and r[3] == inc]
        if len(bs) != 1: continue
        cands.append((C, y, kk, c, d, s, s0, bs[0], R[bs[0]][1][0], w, cst))
    # the test OUT changed: its literal is one less
    outlits = {r[3][4][1] for r in Ro if r[0] == 'comp' and r[3][0] == 'bin' and r[3][1] == ('cmpi', ('ult',))
               and r[3][4][0] == 'lit'}
    cands = [x for x in cands if (x[10] - 1) in outlits]
    C, y, kk, c, d, s, s0, b, e, w, cst = one(cands, 'the constant-bound loop test')
    # the class: backward closure from e through copies, sources extui kw
    cls, work, kw = set(), [e], None
    while work:
        ch = work.pop()
        if ch in cls: continue
        cls.add(ch)
        if ch < na: raise Refused(f'input channel {ch} would need a bound')
        r = R[prod[ch]]
        if r[0] == 'fork': work.append(r[1])
        elif r[0] == 'mux': work += list(r[2])
        elif r[0] == 'branch': work.append(r[2])
        elif r[0] == 'comp' and len(r[1]) == 1 and r[3][0] == 'un' and r[3][1] == ('extui',) and r[3][3] == ('var', 0):
            k = r[3][2]
            if kw is None or k > kw: kw = k
        else: raise Refused(f'class channel {ch} produced by {r}')
    if kw is None or kw >= w: raise Refused(f'no extui source narrower than {w} bits')
    nep, e0, e1 = None, N, N + 1
    rs2 = list(R)
    rs2[b] = ('fork', e, [e0, e1]); rs2[d] = ('comp', [e0], s0, ('bin', ('addi',), w, ('var', 0), ('lit', 1)))
    rs2p = list(rs2); rs2p[C] = ('comp', [e1, kk], c, ('bin', ('cmpi', ('ult',)), w, ('var', 0), ('lit', cst - 1)))
    # the constant's own rule: comp kins kk (lit cst), dfimport keeps it for the token
    l0 = one([l for l, r in enumerate(R) if r[0] == 'comp' and r[2] == kk and r[3] == ('lit', cst)], 'the constant rule')
    kins = R[l0][1]
    rs3 = list(rs2p); rs3[l0] = ('comp', kins, kk, ('lit', cst - 1))
    cert = dict(na=na, w=w, kw=kw, cst=cst, C=C, y=y, k=kk, c=c, lb=b, ld=d, e=e, s=s, s0=s0, e0=e0, e1=e1,
                cls=sorted(cls | {e0, e1}), l0=l0, kins=kins)
    return cert, rs3

def cert_lean(f):
    return 'def cX : Formal.Rewrite.ConstPass.Cert where\n' + ''.join(f'  {a} := {b}\n' for a, b in f.items())

def refuse(why):
    print('plain_const_pass: REFUSED --', why); return 2

def run(inp, out, tmp):
    r = subprocess.run([sys.executable, os.path.join(HERE, 'ring_dec_route.py'), inp, out], capture_output=True,
                       text=True)
    print(r.stdout.strip())
    if r.returncode == 3 or open(inp).read() == open(out).read():
        print('plain_const_pass: no match, OUT = IN'); return 3
    if r.returncode != 0: return refuse('ring_dec_route.py failed: ' + r.stderr.strip()[-300:])
    if 'constant bound' not in r.stdout:
        print('plain_const_pass: the edit is not a constant-bound move, OUT = IN'); return 3
    fi, fo = os.path.join(tmp, 'in.lean'), os.path.join(tmp, 'out.lean')
    Ri, Ni, oi, na = PP.dfimport(inp, fi, 'PlainConstIn')
    Ro, No, oo, nao = PP.dfimport(out, fo, 'PlainConstOut')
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
    lean = f'''import Formal.Rewrite.ConstPass
import Formal.Rewrite.Rename

/-! GENERATED by formal/tools-A/rewrite/plain_const_pass.py.
IN:  {os.path.abspath(inp)}\nOUT: the candidate written by ring_dec_route.py (copied to OUT on success)
`rulesIn` / `rulesOut` are dfimport's imports of IN / OUT. -/

namespace PlainConstRun
open Formal.Net.Kahn Formal.Net.GcdHw Formal.Rewrite.IncCmp Formal.Rewrite.ConstPass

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
theorem hRen : renCheck (rs3 rulesIn cX) rulesOut P Ti = true := by decide +kernel
theorem args_fixed : (List.range cX.na).all (fun ch => fp P ch == ch) = true := by decide +kernel
theorem out_maps : fp P {oi} = {oo} := by decide +kernel
/-- The result channel is outside the changed channels, so the theorems speak about the result. -/
theorem out_kept : {oi} ∉ changed cX := by decide +kernel

theorem pass_forward {{σ0 t : Store Nat Nat}} {{n : Nat}} (h0 : ∀ ch, cX.na ≤ ch → σ0 ch = [])
    (hr : Run (step (graph rulesIn)) σ0 n t) (ht : Terminal (step (graph rulesIn)) t) :
    ∃ t' m, Run (step (graph rulesOut)) (renS (fp Pi) σ0) m t' ∧
      Terminal (step (graph rulesOut)) t' ∧ ∀ ch, ch ∉ changed cX → t' (fp P ch) = t ch := by
  obtain ⟨t3, m, r3, ht3, o3⟩ := const_forward hcheck h0 hr ht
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
  obtain ⟨t, m, r, htt, o⟩ := const_backward hcheck (fun ch a => h0 ch a) r3 ht3
  exact ⟨t, m, r, htt, fun ch hc => by rw [o ch hc]; rfl⟩

end PlainConstRun

#print axioms PlainConstRun.pass_forward
#print axioms PlainConstRun.pass_backward
#print axioms PlainConstRun.out_kept
'''
    lf = os.path.join(tmp, 'PlainConstRun.lean'); open(lf, 'w').write(lean)
    json.dump(cert, open(os.path.join(tmp, 'cert.json'), 'w'))
    env = dict(os.environ); env['PATH'] = os.path.expanduser('~/.elan/bin') + ':' + env.get('PATH', '')
    b = subprocess.run(['lake', 'build', 'Formal.Rewrite.ConstPass', 'Formal.Rewrite.Rename'], cwd=LEAN, env=env,
                       capture_output=True, text=True)
    if b.returncode != 0: return refuse('lake build of ConstPass failed: ' + b.stdout[-400:])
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
    tmp = keep or tempfile.mkdtemp(prefix='plain_const_pass_'); os.makedirs(tmp, exist_ok=True)
    cand = os.path.join(tmp, 'candidate.mlir')
    try:
        rc = run(inp, cand, tmp)
    except Exception as x:  # anything unexpected is a refusal, never a half-applied rewrite
        rc = 2; print('plain_const_pass: REFUSED -- error:', repr(x)[:300])
    if rc == 0:
        shutil.copyfile(cand, out)
        print(f'plain_const_pass: PROVED -- {out} is equal to {inp} (Lean: {tmp}/PlainConstRun.lean; the pass '
              'Formal.Rewrite.ConstPass; axioms propext, Classical.choice, Quot.sound)')
    else:
        shutil.copyfile(inp, out)
        if rc == 2: print('plain_const_pass: OUT reset to IN')
    return rc

if __name__ == '__main__':
    sys.exit(main())
