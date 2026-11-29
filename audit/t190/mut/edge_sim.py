#!/usr/bin/env python3
"""T190 6(b): run (auditor's simulator, nonvac/sim.py) the two edge-case graphs that the WEAKENED checks accept, and
their rewrites rs2p (built from the Lean definition), from x = 5 and the edge input; bounded at MAXF firings.
  E1 guard n != 0 (formal's Controls.rulesGuardNe), n = INT_MIN
  E2 counter starts at INT_MAX (MutCheck.rulesInitMax), n = 1"""
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, '/tmp/bot/repo/audit/t190/nonvac')
import sim
B = '/tmp/bot/wt-f190/formal/lean/Formal/Rewrite/PlainRoutePassInst/Brhash.lean'
R = sim.parse_block(open(B).read(), 'rulesIn')
SLT = ('bin', ('cmpi', ('slt',)), 32, ('var', 0), ('var', 1))
SLTINC = ('bin', ('cmpi', ('slt',)), 32, ('var', 0), ('bin', ('addi',), 32, ('var', 1), ('lit', 1)))
INC = ('bin', ('addi',), 32, ('var', 0), ('lit', 1)); DEC = ('bin', ('addi',), 32, ('var', 0), ('lit', 4294967295))
X = dict(El=10, cb=13, ne=7, nep=92, t=21, f=22, C=48, y=79, k=72, c=80, lb=46, ld=47, e=74, s=77, s0=78, e0=93, e1=94)
def rs2p(rules):
    rs = list(rules); rs[X['El']] = ('branch', X['cb'], X['nep'], X['t'], X['f']); rs = rs + [('comp', [X['ne']], X['nep'], DEC)]
    rs[X['lb']] = ('fork', X['e'], [X['e0'], X['e1']]); rs[X['ld']] = ('comp', [X['e0']], X['s0'], INC)
    rs[X['C']] = ('comp', [X['e1'], X['k']], X['c'], SLT); return rs
assert R[3] == ('comp', [8, 9], 10, ('bin', ('cmpi', ('sgt',)), 32, ('var', 0), ('lit', 0)))
assert R[8] == ('comp', [16], 18, ('un', ('extui',), 1, ('var', 0)))
assert R[48] == ('comp', [79, 72], 80, SLT)
RNE = list(R); RNE[3] = ('comp', [8, 9], 10, ('bin', ('cmpi', ('ne',)), 32, ('var', 0), ('lit', 0)))
RIM = list(R); RIM[8] = ('comp', [16], 18, ('lit', 2147483647))
MAXF = int(sys.argv[1]) if len(sys.argv) > 1 else 200000
def go(tag, rules, st0):
    st = dict(st0); trips = 0; n = 0
    while n < MAXF:
        for l, r in enumerate(rules):
            fr = sim.fire(r, st)
            if fr is not None:
                st = sim.apply(st, fr); n += 1; trips += (l == X['C']); break
        else:
            print(f'{tag}: TERMINAL after {n} firings, {trips} loop tests; result ch90 = {st.get(90)}'); return
    print(f'{tag}: still running after {n} firings ({trips} loop tests so far); ch90 = {st.get(90)}')
st0 = {0: [5], 1: [2147483648], 2: [0]}
go('E1 orig  guard n!=0, n=INT_MIN', RNE, st0)
go('E1 rs2p  guard n!=0, n=INT_MIN', rs2p(RNE), st0)
st1 = {0: [5], 1: [1], 2: [0]}
go('E2 orig  i0=INT_MAX, n=1     ', RIM, st1)
go('E2 rs2p  i0=INT_MAX, n=1     ', rs2p(RIM), st1)
go('ctl orig brhash n=1          ', R, st1)
go('ctl rs2p brhash n=1          ', rs2p(R), st1)
